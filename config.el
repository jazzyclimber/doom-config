;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
(setq doom-font (font-spec :family "Menlo" :size 16))

(setq-default line-spacing 0.3)

;; Open GUI frames at 150 columns x 50 lines
(add-to-list 'default-frame-alist '(width . 150))
(add-to-list 'default-frame-alist '(height . 50))

(defun +my/center-frame (&optional frame)
  "Shrink FRAME to fit the display work area if needed, then center it."
  (when (display-graphic-p frame)
    (let* ((frame (or frame (selected-frame)))
           (wa (frame-monitor-workarea frame))
           (wx (nth 0 wa)) (wy (nth 1 wa))
           (ww (nth 2 wa)) (wh (nth 3 wa))
           (cw (frame-char-width frame))
           (ch (frame-char-height frame)))
      (set-frame-size frame
                      (min (frame-width frame) (max 40 (floor (* 0.95 ww) cw)))
                      (min (frame-height frame) (max 10 (floor (* 0.90 wh) ch))))
      (let ((fw (frame-outer-width frame))
            (fh (frame-outer-height frame)))
        (set-frame-position frame
                            (+ wx (max 0 (/ (- ww fw) 2)))
                            (+ wy (max 0 (/ (- wh fh) 2))))))))

(add-hook 'window-setup-hook #'+my/center-frame)
(add-hook 'after-make-frame-functions #'+my/center-frame)
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-one)
;; Specify both a dark and light theme, like so and Doom will choose which one
;; to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; Doom's `SPC b' buffer menu only exists in its evil bindings, so recreate it
;; for Meow (evil-only commands swapped for their Emacs equivalents).
(map! :leader
      (:prefix-map ("b" . "buffer")
       :desc "Toggle narrowing"            "-"   #'doom/toggle-narrow-buffer
       :desc "Previous buffer"             "["   #'previous-buffer
       :desc "Next buffer"                 "]"   #'next-buffer
       (:when (modulep! :ui workspaces)
        :desc "Switch workspace buffer" "b" #'persp-switch-to-buffer
        :desc "Switch buffer"           "B" #'switch-to-buffer
        :desc "ibuffer workspace"       "I" #'+ibuffer/open-for-current-workspace)
       (:unless (modulep! :ui workspaces)
        :desc "Switch buffer"           "b" #'switch-to-buffer)
       :desc "Clone buffer"                "c"   #'clone-indirect-buffer
       :desc "Clone buffer other window"   "C"   #'clone-indirect-buffer-other-window
       :desc "Kill buffer"                 "d"   #'kill-current-buffer
       :desc "ibuffer"                     "i"   #'ibuffer
       :desc "Kill buffer"                 "k"   #'kill-current-buffer
       :desc "Kill all buffers"            "K"   #'doom/kill-all-buffers
       :desc "Switch to last buffer"       "l"   #'mode-line-other-buffer
       :desc "Set bookmark"                "m"   #'bookmark-set
       :desc "Delete bookmark"             "M"   #'bookmark-delete
       :desc "Next buffer"                 "n"   #'next-buffer
       :desc "New empty buffer"            "N"   #'+default/new-buffer
       :desc "Kill other buffers"          "O"   #'doom/kill-other-buffers
       :desc "Previous buffer"             "p"   #'previous-buffer
       :desc "Revert buffer"               "r"   #'revert-buffer
       :desc "Rename buffer"               "R"   #'rename-buffer
       :desc "Save buffer"                 "s"   #'basic-save-buffer
       :desc "Save all buffers"            "S"   #'save-some-buffers
       :desc "Save buffer as root"         "u"   #'doom/sudo-save-buffer
       :desc "Pop up scratch buffer"       "x"   #'doom/open-scratch-buffer
       :desc "Switch to scratch buffer"    "X"   #'doom/switch-to-scratch-buffer
       :desc "Yank buffer"                 "y"   #'+default/yank-buffer-contents
       :desc "Bury buffer"                 "z"   #'bury-buffer
       :desc "Kill buried buffers"         "Z"   #'doom/kill-buried-buffers))

;; Put the code, git and workspace menus back where Doom's evil bindings have
;; them. Meow's keypad normally turns `SPC c' into C-c and `SPC g' into C-M-,
;; so free those keys first (C-M- moves to `SPC G').
(after! meow
  (setq meow-keypad-start-keys (assq-delete-all ?x (assq-delete-all ?c (copy-alist meow-keypad-start-keys)))
        meow-keypad-ctrl-meta-prefix ?G))

;; doom-meow moved code to `SPC k' and hung the localleader off C-c c. Put the
;; code map back on `c' and the localleader back on its usual C-c l (`SPC l').
(setq doom-localleader-alt-key "C-c l")
(define-key doom-leader-map "l" nil)
(define-key doom-leader-map "c" (cons "code" doom-leader-code-map))
(define-key doom-leader-map "g" (cons "git" doom-leader-versioning-map))

(map! :leader
      :desc "Jump to bookmark" "RET" #'bookmark-jump
      (:when (modulep! :ui workspaces)
       (:prefix-map ("TAB" . "workspace")
        :desc "Display tab bar"           "TAB" #'+workspace/display
        :desc "Switch workspace"          "."   #'+workspace/switch-to
        :desc "Switch to last workspace"  "`"   #'+workspace/other
        :desc "New workspace"             "n"   #'+workspace/new
        :desc "New named workspace"       "N"   #'+workspace/new-named
        :desc "Load workspace from file"  "l"   #'+workspace/load
        :desc "Save workspace to file"    "s"   #'+workspace/save
        :desc "Kill session"              "x"   #'+workspace/kill-session
        :desc "Kill this workspace"       "d"   #'+workspace/kill
        :desc "Delete saved workspace"    "D"   #'+workspace/delete
        :desc "Rename workspace"          "r"   #'+workspace/rename
        :desc "Restore last session"      "R"   #'+workspace/restore-last-session
        :desc "Next workspace"            "]"   #'+workspace/switch-right
        :desc "Previous workspace"        "["   #'+workspace/switch-left
        :desc "Switch to 1st workspace"   "1"   #'+workspace/switch-to-0
        :desc "Switch to 2nd workspace"   "2"   #'+workspace/switch-to-1
        :desc "Switch to 3rd workspace"   "3"   #'+workspace/switch-to-2
        :desc "Switch to 4th workspace"   "4"   #'+workspace/switch-to-3
        :desc "Switch to 5th workspace"   "5"   #'+workspace/switch-to-4
        :desc "Switch to 6th workspace"   "6"   #'+workspace/switch-to-5
        :desc "Switch to 7th workspace"   "7"   #'+workspace/switch-to-6
        :desc "Switch to 8th workspace"   "8"   #'+workspace/switch-to-7
        :desc "Switch to 9th workspace"   "9"   #'+workspace/switch-to-8
        :desc "Switch to final workspace" "0"   #'+workspace/switch-to-final)))

(defun +my/select-window-right ()
  "Select the window to the right, splitting one off if needed."
  (select-window (or (window-in-direction 'right) (split-window-right))))

(defun +my/bookmark-jump-right ()
  "Jump to a bookmark in the window to the right."
  (interactive)
  (let ((bookmark (bookmark-completing-read "Jump to bookmark (right)")))
    (+my/select-window-right)
    (bookmark-jump bookmark)))

(defun +my/dired-find-file-right ()
  "Open the file at point in the window to the right."
  (interactive)
  (let ((file (dired-get-file-for-visit)))
    (+my/select-window-right)
    (find-file file)))

(map! :leader :desc "Jump to bookmark (right)" "b o" #'+my/bookmark-jump-right)
(map! :after dired :map dired-mode-map "o" #'+my/dired-find-file-right)
(map! :leader :desc "Find file in project" "SPC" #'projectile-find-file)

;; Swap Meow's j/k: j goes up, k goes down.
(after! meow
  (meow-normal-define-key
   '("j" . meow-prev)
   '("J" . meow-prev-expand)
   '("k" . meow-next)
   '("K" . meow-next-expand))
  (meow-motion-overwrite-define-key
   '("j" . previous-line)
   '("k" . next-line)))

;; `p' pastes in normal state.
(after! meow
  (meow-normal-define-key '("p" . meow-yank)))

;; `y' copies the selection, or just the character under the cursor when
;; nothing is selected (Meow's fallback, `kill-ring-save', copies from the old
;; mark to point instead).
(defun +my/meow-save-dwim ()
  (interactive)
  (if (use-region-p)
      (meow-save)
    (let ((select-enable-clipboard meow-use-clipboard))
      (kill-ring-save (point) (min (1+ (point)) (point-max))))))

(after! meow
  (meow-normal-define-key '("y" . +my/meow-save-dwim)))

;; Option+Left/Right (your keyboard's arrow-layer keys) only move the cursor one
;; word. Org rebinds them to promote/demote and move items, so override it in
;; Org buffers too.
(after! meow
  (meow-normal-define-key
   '("M-<left>"  . backward-word)
   '("M-<right>" . forward-word)))

(map! :after org :map org-mode-map
      "M-<left>"  #'backward-word
      "M-<right>" #'forward-word)

;; Use a block cursor outside insert state (doom-meow defaults to a thin bar
;; everywhere); insert state keeps the blinking bar so the two are easy to tell
;; apart.
(after! meow
  (setq meow-cursor-type-normal 'box
        meow-cursor-type-motion 'box
        meow-cursor-type-beacon 'box
        meow-cursor-type-region-cursor 'box))

;; Bright orange cursor (Meow's per-state cursor faces all inherit `cursor').
(custom-set-faces! '(cursor :background "#ff8c00"))

;; `SPC s /' runs a plain isearch (like C-s). When any isearch ends, its string
;; is handed to Meow's search ring, so `n' / `N' then jump to the next/previous
;; match (in dired too).
(defun +my/isearch-to-meow-h ()
  "Push the finished isearch string onto `regexp-search-ring' for `meow-search'."
  (unless (or isearch-mode-end-hook-quit (string-empty-p isearch-string))
    (add-to-history
     'regexp-search-ring
     (if isearch-regexp
         isearch-string
       ;; `meow-search' is case-sensitive, so spell out isearch's case folding.
       (let ((re (regexp-quote isearch-string)))
         (if isearch-case-fold-search
             (replace-regexp-in-string
              "[[:alpha:]]"
              (lambda (c) (format "[%s%s]" (downcase c) (upcase c)))
              re t t)
           re)))
     regexp-search-ring-max)))
(add-hook 'isearch-mode-end-hook #'+my/isearch-to-meow-h)

(defun +my/meow-search-backward ()
  "Select the previous match of the last search."
  (interactive)
  (when (region-active-p)
    (goto-char (region-beginning))
    (deactivate-mark))
  (meow-search -1))

(defun +my/dired-search-next (&optional backward)
  "Move to the next entry matching the last search (previous if BACKWARD)."
  (interactive)
  (let ((re (car regexp-search-ring))
        (start (point))
        (case-fold-search nil))
    (unless re (user-error "No previous search"))
    (if backward (beginning-of-line) (end-of-line))
    (unless (if backward (re-search-backward re nil t) (re-search-forward re nil t))
      (goto-char start)
      (message "No more matches"))))

(defun +my/dired-search-previous ()
  "Move to the previous entry matching the last search."
  (interactive)
  (+my/dired-search-next t))

(map! :leader :desc "Search buffer (isearch)" "s /" #'isearch-forward)
(after! meow
  (meow-normal-define-key '("N" . +my/meow-search-backward)))
(map! :after dired :map dired-mode-map
      "n" #'+my/dired-search-next
      "N" #'+my/dired-search-previous)

(defun +my/window-maximize-90 ()
  "Grow the selected window to ~90% of the frame, leaving the others visible.
If it's already that big, balance all windows instead."
  (interactive)
  (let ((win (selected-window))
        grew)
    (dolist (horizontal '(t nil))
      (let* ((target (floor (* 0.9 (window-total-size (frame-root-window) horizontal))))
             (delta (window-resizable win (- target (window-total-size win horizontal))
                                      horizontal)))
        (when (> delta 0)
          (window-resize win delta horizontal)
          (setq grew t))))
    (unless grew
      (balance-windows))))

;; Doom's emacs bindings put workspaces + sessions on `SPC w'. Workspaces now
;; live on `SPC TAB', so make `SPC w' the window menu evil users get, with j/k
;; swapped to match the Meow swap above (j = up, k = down).
(map! :leader
      (:prefix-map ("w" . "window")
       :desc "Window left"              "h" #'windmove-left
       :desc "Window up"                "j" #'windmove-up
       :desc "Window down"              "k" #'windmove-down
       :desc "Window right"             "l" #'windmove-right
       :desc "Swap window left"         "H" #'windmove-swap-states-left
       :desc "Swap window up"           "J" #'windmove-swap-states-up
       :desc "Swap window down"         "K" #'windmove-swap-states-down
       :desc "Swap window right"        "L" #'windmove-swap-states-right
       :desc "Next window"              "w" #'other-window
       :desc "Previous window"          "W" (cmd! (other-window -1))
       :desc "Split right"              "v" #'split-window-right
       :desc "Split below"              "s" #'split-window-below
       :desc "Split right and follow"   "V" (cmd! (select-window (split-window-right)))
       :desc "Split below and follow"   "S" (cmd! (select-window (split-window-below)))
       :desc "Close window"             "d" #'delete-window
       :desc "Close window"             "c" #'delete-window
       :desc "Close other windows"      "O" #'delete-other-windows
       :desc "Enlarge window"           "o" #'doom/window-enlargen
       :desc "Balance windows"          "=" #'balance-windows
       :desc "Taller"                   "+" #'enlarge-window
       :desc "Shorter"                  "-" #'shrink-window
       :desc "Wider"                    ">" #'enlarge-window-horizontally
       :desc "Narrower"                 "<" #'shrink-window-horizontally
       :desc "Maximize (90%) / balance" "m" #'+my/window-maximize-90
       :desc "Undo window layout"       "u" #'winner-undo
       :desc "Redo window layout"       "U" #'winner-redo
       :desc "Tear off into new frame"  "T" #'tear-off-window))

;; Half-page scrolling in Meow's normal state, following the j/k swap:
;; C-j scrolls up, C-k scrolls down.
(defun +my/scroll-half-page-up ()
  "Scroll up half a window."
  (interactive)
  (scroll-down-command (max 1 (/ (window-body-height) 2))))

(defun +my/scroll-half-page-down ()
  "Scroll down half a window."
  (interactive)
  (scroll-up-command (max 1 (/ (window-body-height) 2))))

(after! meow
  (meow-normal-define-key
   '("C-j" . +my/scroll-half-page-up)
   '("C-k" . +my/scroll-half-page-down)))
(map! :leader
      :desc "Jump to references" "c r" #'+lookup/references
      :desc "Rename symbol"      "c R" #'eglot-rename)

;; `o' in normal state opens what's at point (an org link) or else a file by
;; name, in the window to the right, like `o' in dired. Meow's block selection
;; moves from `o' to `O' (replacing `meow-to-block').
(defun +my/find-file-right (file)
  "Open FILE in the window to the right."
  (interactive (list (read-file-name "Find file (right): ")))
  (+my/select-window-right)
  (find-file file))

(defun +my/org-open-link-right ()
  "Open the org link at point in the window to the right.
Web and mail links just open normally."
  (let ((type (org-element-property :type (org-element-context)))
        (buf (current-buffer))
        (pos (point)))
    (if (member type '("http" "https" "mailto"))
        (org-open-at-point)
      ;; Show this buffer on the right and follow the link from there, so file
      ;; links and links to headings both land in the right window.
      (+my/select-window-right)
      (switch-to-buffer buf)
      (goto-char pos)
      (let ((org-link-frame-setup (cons '(file . find-file) org-link-frame-setup)))
        (org-open-at-point)))))

(defun +my/open-right ()
  "Open what's at point on the right: an org link, or else a file by name."
  (interactive)
  (if (and (derived-mode-p 'org-mode)
           (eq (org-element-type (org-element-context)) 'link))
      (+my/org-open-link-right)
    (call-interactively #'+my/find-file-right)))

(after! meow
  (meow-normal-define-key
   '("o" . +my/open-right)
   '("O" . meow-block)))

;; In Magit, RET on a changed file or hunk opens it in the window to the right
;; (keeping the status buffer visible) instead of replacing the Magit window.
(defun +my/magit-diff-visit-file-right ()
  "Like `magit-diff-visit-file', but display the file in the window to the right."
  (interactive)
  (magit-diff-visit-file--internal
   (and magit-diff-visit-prefer-worktree
        (memq (magit-diff--dwim) '(staged unstaged)))
   (lambda (buf)
     (+my/select-window-right)
     (switch-to-buffer buf))))

(map! :after magit :map magit-diff-section-map
      [remap magit-visit-thing] #'+my/magit-diff-visit-file-right)

;; `SPC a' / `SPC d' run whatever C-c C-c (accept/confirm) and C-c C-k
;; (kill/cancel) do in the current buffer, e.g. finishing or aborting a commit
;; message. `SPC k' was doom-meow's duplicate of the code menu, now on `SPC c'.
(defun +my/run-key-here (keys)
  "Run the command bound to KEYS in the current buffer."
  (let ((cmd (key-binding (kbd keys))))
    (if (commandp cmd)
        (call-interactively cmd)
      (user-error "%s does nothing here" keys))))

(defun +my/confirm ()
  "Confirm/finish, like C-c C-c."
  (interactive)
  (+my/run-key-here "C-c C-c"))

(defun +my/cancel ()
  "Cancel/abort, like C-c C-k."
  (interactive)
  (+my/run-key-here "C-c C-k"))

(map! :leader
      :desc "Confirm (C-c C-c)" "a" #'+my/confirm
      :desc "Cancel (C-c C-k)"  "d" #'+my/cancel)

;; Ctrl+Backspace deletes the word before point (default); Alt+Backspace now
;; deletes the word after it.
(map! "M-DEL"         #'kill-word
      [M-backspace]   #'kill-word)

;; Per-repo notes: `SPC x' captures into ~/org/projects/<repo>.org under "Notes".
(defvar +my/org-capture-project nil
  "Project name chosen for the capture in progress.")

(defun +my/org-project-file ()
  "File for the project chosen by `+my/org-capture-project'."
  (let ((dir (expand-file-name "projects/" org-directory)))
    (make-directory dir t)
    (expand-file-name (concat +my/org-capture-project ".org") dir)))

(defun +my/org-project-goto-heading (name)
  "Move to the top-level heading NAME in the project file, creating it if needed."
  (goto-char (point-min))
  (unless (re-search-forward (format "^\\* %s\\b" (regexp-quote name)) nil t)
    (when (= (buffer-size) 0)
      (insert "#+title: " +my/org-capture-project "\n\n"))
    (goto-char (point-max))
    (unless (bolp) (insert "\n"))
    (insert "* " name "\n")
    (forward-line -1))
  (beginning-of-line))

(defun +my/org-project-notes-heading ()
  "Move to the \"Notes\" heading of the project file."
  (+my/org-project-goto-heading "Notes"))

(defun +my/org-project-tasks-heading ()
  "Move to the \"Tasks\" heading of the project file."
  (+my/org-project-goto-heading "Tasks"))

(defun +my/org-capture-project (&optional key)
  "Capture into the current project's Org file; KEY picks the template.
Outside a project, ask which project file to use."
  (interactive)
  (setq +my/org-capture-project
        (or (and (fboundp 'projectile-project-p) (projectile-project-p)
                 (projectile-project-name))
            (completing-read
             "Project: "
             (mapcar #'file-name-base
                     (directory-files (expand-file-name "projects/" org-directory)
                                      nil "\\.org\\'")))))
  (org-capture nil (or key "p")))

(defun +my/org-capture-project-todo ()
  "Capture a TODO into the current project's Org file, under \"Tasks\"."
  (interactive)
  (+my/org-capture-project "P"))

(defun +my/org-capture-source-link ()
  "Like %a, but the link text is just \"Source\" instead of the raw target."
  (let ((ann (org-capture-get :annotation)))
    (cond ((or (null ann) (string-empty-p ann)) "")
          ((string-match "\\`\\[\\[\\(.*?\\)\\]\\(?:\\[.*\\]\\)?\\]\\'" ann)
           (org-link-make-string (match-string 1 ann) "Source"))
          (t ann))))

(after! org-capture
  (add-to-list 'org-capture-templates
               '("p" "Project note" entry
                 (file+function +my/org-project-file +my/org-project-notes-heading)
                 "* %?\n  %U\n  %(+my/org-capture-source-link)\n")))

(after! org-capture
  (add-to-list 'org-capture-templates
               '("P" "Project TODO" entry
                 (file+function +my/org-project-file +my/org-project-tasks-heading)
                 "* TODO %?\n  %U\n  %(+my/org-capture-source-link)\n")))

(defun +my/org-mark-done ()
  "Mark the heading at point as DONE, whatever state it is in."
  (interactive)
  (org-todo 'done))

;; Capture into any Org file under `org-directory', under a heading you pick.
(defvar +my/org-capture-file nil "File chosen for the capture in progress.")
(defvar +my/org-capture-line nil
  "Line of the heading to file under, or nil to append at the top level.")

(defun +my/org-capture-target-file () +my/org-capture-file)

(defun +my/org-capture-target-heading ()
  "Move point to the chosen heading, or to the end of the file."
  (widen)
  (if +my/org-capture-line
      (progn (goto-char (point-min))
             (forward-line (1- +my/org-capture-line)))
    (goto-char (point-max))
    (unless (or (bobp) (bolp)) (insert "\n"))))

(defun +my/org-file-headings (file)
  "Return an alist of (LABEL . LINE) for the headings in FILE."
  (when (file-exists-p file)
    (with-current-buffer (find-file-noselect file)
      (save-excursion
        (save-restriction
          (widen)
          (goto-char (point-min))
          (let (res)
            (while (re-search-forward "^\\(\\*+\\) \\(.*\\)$" nil t)
              (push (cons (concat (make-string (* 2 (1- (length (match-string 1)))) ?\s)
                                  (match-string 1) " " (match-string 2))
                          (line-number-at-pos (match-beginning 0)))
                    res))
            (nreverse res)))))))

(defun +my/org-capture-in-file (&optional key)
  "Capture into an Org file you pick, under a heading you pick.
KEY is the capture template to use; the default is a plain note."
  (interactive)
  (let* ((dir (file-name-as-directory (expand-file-name org-directory)))
         (rels (mapcar (lambda (f) (file-relative-name f dir))
                       (directory-files-recursively dir "\\.org\\'")))
         (rel (completing-read "Org file (new name to create): " rels))
         (file (expand-file-name (if (string-suffix-p ".org" rel) rel (concat rel ".org")) dir))
         (headings (+my/org-file-headings file))
         (top "(top level, end of file)")
         (choice (completing-read
                  "File under: "
                  (lambda (str pred action)
                    (if (eq action 'metadata)
                        '(metadata (display-sort-function . identity))
                      (complete-with-action action (cons top (mapcar #'car headings)) str pred)))
                  nil t)))
    (make-directory (file-name-directory file) t)
    (setq +my/org-capture-file file
          +my/org-capture-line (cdr (assoc choice headings)))
    (org-capture nil (or key "f"))))

(defun +my/org-capture-todo-in-file ()
  "Capture a TODO into an Org file you pick, under a heading you pick."
  (interactive)
  (+my/org-capture-in-file "F"))

(after! org-capture
  (add-to-list 'org-capture-templates
               '("f" "Note in chosen file" entry
                 (file+function +my/org-capture-target-file +my/org-capture-target-heading)
                 "* %?\n  %U\n  %(+my/org-capture-source-link)\n")))

(after! org-capture
  (add-to-list 'org-capture-templates
               '("F" "TODO in chosen file" entry
                 (file+function +my/org-capture-target-file +my/org-capture-target-heading)
                 "* TODO %?\n  %U\n  %(+my/org-capture-source-link)\n")))

(map! :leader
      :desc "Project note"  "X" #'+my/org-capture-project
      (:prefix-map ("x" . "capture")
       :desc "Mark DONE"            "d" #'+my/org-mark-done
       :desc "Change TODO state"    "s" #'org-todo
       :desc "Archive subtree"      "a" #'org-archive-subtree
       :desc "Refile heading"       "r" #'org-refile
       :desc "Refile (copy)"        "R" #'org-refile-copy
       :desc "Project TODO"         "p" #'+my/org-capture-project-todo
       :desc "Note in chosen file"  "n" #'+my/org-capture-in-file
       :desc "TODO in chosen file"  "t" #'+my/org-capture-todo-in-file
       :desc "Org capture menu"     "x" #'org-capture))

;; Run/build menu on `SPC r': package.json scripts and arbitrary build commands
;; run in an async shell buffer at the project (or package) root.
;; `bend yarn' only on machines that have bend (work); `npm run' everywhere else.
(defvar +my/js-script-prefix (if (executable-find "bend") "bend yarn" "npm run")
  "Command prefix used to run package.json scripts.")

(defvar +my/run-history nil "History of commands run from `SPC r c'.")
(defvar +my/run-last nil "Last run as (COMMAND DIRECTORY BUFFER-NAME).")

(defun +my/run-in (command dir)
  "Run COMMAND in DIR in an async shell buffer and remember it."
  (let ((buf (format "*run: %s*" command))
        (default-directory dir)
        (display-buffer-overriding-action
         '(display-buffer-no-window (allow-no-window . t))))
    (setq +my/run-last (list command dir buf))
    (async-shell-command command buf)
    (message "Running: %s  (SPC r b to view output)" command)))

(defun +my/project-root ()
  (or (and (fboundp 'projectile-project-root) (projectile-project-root))
      default-directory))

(defun +my/package-json-files ()
  "Return package.json files from here up to the project root, nearest first."
  (let* ((stop (and (fboundp 'projectile-project-root)
                    (projectile-project-root)))
         (stop (and stop (file-truename stop)))
         (dir (file-truename default-directory))
         (home (file-truename "~/"))
         files)
    (while dir
      (let ((file (expand-file-name "package.json" dir)))
        (when (file-exists-p file) (push file files)))
      (setq dir (and (not (equal dir stop))
                     (not (equal dir home))
                     (let ((parent (file-name-directory (directory-file-name dir))))
                       (and (not (equal parent dir)) parent)))))
    (nreverse files)))

(defun +my/package-json-read (file)
  "Return (LABEL . SCRIPTS-ALIST) for package.json FILE."
  (with-temp-buffer
    (insert-file-contents file)
    (let* ((json (json-parse-buffer))
           (scripts (gethash "scripts" json))
           (rel (abbreviate-file-name (file-name-directory file)))
           (label (format "%s  (%s)" (or (gethash "name" json) "unnamed") rel)))
      (cons label
            (and scripts
                 (mapcar (lambda (k) (cons k (gethash k scripts)))
                         (sort (hash-table-keys scripts) #'string<)))))))

(defun +my/run-package-script (&optional ask-prefix)
  "Pick a script from every package.json up to the project root and run it.
Scripts are grouped by package.json, nearest first.  With a prefix
argument, ask for the command prefix first."
  (interactive "P")
  (let ((files (or (+my/package-json-files) (user-error "No package.json found")))
        (table (make-hash-table :test 'equal))
        cands)
    (dolist (file files)
      (let ((read (+my/package-json-read file)))
        (dolist (s (cdr read))
          (let ((cand (propertize (format "%s  [%s]" (car s) (car read))
                                  'my-label (car read) 'my-cmd (cdr s))))
            (puthash cand (cons (car s) (file-name-directory file)) table)
            (push cand cands)))))
    (unless cands (user-error "No scripts in any package.json"))
    (setq cands (nreverse cands))
    (let* ((choice
            (completing-read
             "Script: "
             (lambda (str pred action)
               (if (eq action 'metadata)
                   `(metadata
                     (display-sort-function . identity)
                     (cycle-sort-function . identity)
                     (group-function
                      . ,(lambda (c transform)
                           (let ((label (get-text-property 0 'my-label c)))
                             (if transform
                                 (substring c 0 (- (length c) (length label) 4))
                               label))))
                     (annotation-function
                      . ,(lambda (c)
                           (let ((cmd (get-text-property 0 'my-cmd c)))
                             (and cmd (concat "  " (truncate-string-to-width cmd 60 nil nil "…")))))))
                 (complete-with-action action cands str pred)))
             nil t))
           (hit (gethash choice table)))
      (when ask-prefix (+my/set-script-prefix))
      (+my/run-in (concat +my/js-script-prefix " " (car hit)) (cdr hit)))))

(defun +my/set-script-prefix ()
  "Change the command prefix used for package.json scripts."
  (interactive)
  (setq +my/js-script-prefix
        (read-string "Script prefix: " +my/js-script-prefix))
  (message "Script prefix: %s" +my/js-script-prefix))

(defun +my/run-build-command (&optional here)
  "Run any build command in the project root, with history.
With a prefix argument, run it in the current directory instead."
  (interactive "P")
  (let ((root (if here default-directory (+my/project-root))))
    (+my/run-in (read-shell-command (format "Run in %s: " (abbreviate-file-name root))
                                    (car +my/run-history) '+my/run-history)
                root)))

(defun +my/run-again ()
  "Run the last command again."
  (interactive)
  (unless +my/run-last (user-error "Nothing has been run yet"))
  (+my/run-in (nth 0 +my/run-last) (nth 1 +my/run-last)))

(defun +my/run-last-buffer ()
  "Show the buffer of the last run."
  (interactive)
  (let ((buf (and +my/run-last (get-buffer (nth 2 +my/run-last)))))
    (if buf (pop-to-buffer buf) (user-error "No run buffer"))))

(defun +my/run-kill ()
  "Stop the last run's process."
  (interactive)
  (let* ((buf (and +my/run-last (get-buffer (nth 2 +my/run-last))))
         (proc (and buf (get-buffer-process buf))))
    (if (process-live-p proc)
        (progn (interrupt-process proc) (message "Stopped: %s" (nth 0 +my/run-last)))
      (message "Nothing running"))))

(map! :leader
      (:prefix-map ("r" . "run/build")
       :desc "Package.json script"   "s" #'+my/run-package-script
       :desc "Run build command"     "c" #'+my/run-build-command
       :desc "Run last again"        "r" #'+my/run-again
       :desc "Last run buffer"       "b" #'+my/run-last-buffer
       :desc "Stop running process"  "k" #'+my/run-kill
       :desc "Set script prefix"     "p" #'+my/set-script-prefix))

;; Save and return to a cursor position without making a bookmark.
;; `SPC j m' remembers the position, `SPC j j' jumps back to it.
;; With C-u, either key asks for a register letter so you can keep several.
(defun +my/pin-register (arg)
  (if arg (read-char "Register: ") ?p))

(defun +my/pin-set (arg)
  "Remember the cursor position (in register p, or one you choose with C-u)."
  (interactive "P")
  (let ((reg (+my/pin-register arg)))
    (point-to-register reg)
    (message "Position saved in register %c" reg)))

(defun +my/pin-jump (arg)
  "Jump back to the remembered cursor position."
  (interactive "P")
  (let ((reg (+my/pin-register arg)))
    (unless (get-register reg) (user-error "Nothing saved in register %c" reg))
    (push-mark nil t)
    (jump-to-register reg)))

(map! :leader
      (:prefix-map ("j" . "jump")
       :desc "Save position"       "m" #'+my/pin-set
       :desc "Jump back to saved"  "j" #'+my/pin-jump
       :desc "Jump back (xref)"    "b" #'xref-go-back))

;; JSX/TSX outline: `SPC c o' lists components and JSX tags as an indented
;; tree (names only, no props); picking one jumps to it, with live preview.
(defun +my/jsx-parser ()
  "Return a tree-sitter parser that understands JSX for this buffer."
  (or (cl-find-if (lambda (p) (memq (treesit-parser-language p) '(tsx javascript jsx)))
                  (treesit-parser-list))
      (cl-some (lambda (lang)
                 (and (treesit-language-available-p lang)
                      (treesit-parser-create lang)))
               '(tsx javascript))
      (user-error "No tree-sitter grammar for JSX/TSX is available")))

(defun +my/jsx-outline-candidates ()
  "Return outline entries as a list of (LABEL . POSITION) in buffer order."
  (let* ((root (treesit-parser-root-node (+my/jsx-parser)))
         (fn-types '("arrow_function" "function_expression" "function"))
         res)
    (cl-labels
        ((text (n) (and n (treesit-node-text n t)))
         (add (depth label node)
           (push (cons (propertize (format "%s%s  L%d"
                                           (make-string (* 2 depth) ?\s) label
                                           (line-number-at-pos (treesit-node-start node)))
                                   'my-end (treesit-node-end node))
                       (treesit-node-start node))
                 res))
         (component-p (node)
           (let ((name (text (treesit-node-child-by-field-name node "name")))
                 (val (treesit-node-child-by-field-name node "value")))
             (and name val
                  (or (member (treesit-node-type val) fn-types)
                      (and (equal (treesit-node-type val) "call_expression")
                           (let ((case-fold-search nil)) (string-match-p "\\`[A-Z]" name)))))))
         (walk (node depth)
           (let ((type (treesit-node-type node)) (d depth))
             (cond
              ((member type '("function_declaration" "class_declaration"
                              "generator_function_declaration"))
               (when-let* ((name (text (treesit-node-child-by-field-name node "name"))))
                 (add depth (concat (if (equal type "class_declaration") "class " "ƒ ") name) node)
                 (setq d (1+ depth))))
              ((and (equal type "variable_declarator") (component-p node))
               (add depth (concat "ƒ " (text (treesit-node-child-by-field-name node "name"))) node)
               (setq d (1+ depth)))
              ((equal type "jsx_self_closing_element")
               (add depth (format "<%s>" (or (text (treesit-node-child-by-field-name node "name")) "")) node))
              ((equal type "jsx_element")
               (let* ((open (treesit-node-child-by-field-name node "open_tag"))
                      (name (text (and open (treesit-node-child-by-field-name open "name")))))
                 (add depth (format "<%s>" (or name "")) node)
                 (setq d (1+ depth)))))
             (dolist (c (treesit-node-children node t))
               (walk c d)))))
      (walk root 0))
    (nreverse res)))

(defun +my/css--scan ()
  "Scan the current buffer for CSS rules; see `+my/css-outline-candidates'."
  (save-excursion
    (save-restriction
      (widen)
      (goto-char (point-min))
      (let ((stack nil) (start (point-min)) res)
        (while (re-search-forward "[{};]" nil t)
          (let ((pos (match-beginning 0)) (ch (char-before)))
            (unless (nth 8 (save-excursion (syntax-ppss pos)))
              (cond
               ((eq ch ?{)
                (if (and (> pos (point-min)) (eq (char-before pos) ?#))
                    (push 'interp stack)
                  (let* ((from (save-excursion (goto-char start)
                                               (forward-comment (buffer-size))
                                               (point)))
                         (raw (and (< from pos)
                                   (buffer-substring-no-properties from pos)))
                         (label (and raw
                                     (string-trim
                                      (replace-regexp-in-string
                                       "[ \t\n\r]+" " "
                                       (replace-regexp-in-string "/\\*[^z-a]*?\\*/" "" raw))))))
                    (if (and label (not (string-empty-p label)))
                        (let ((entry (list (format "%s%s  L%d"
                                                   (make-string (* 2 (cl-count-if #'consp stack)) ?\s)
                                                   (truncate-string-to-width label 80 nil nil "…")
                                                   (line-number-at-pos from))
                                           from (point-max))))
                          (push entry res)
                          (push entry stack))
                      (push 'blk stack))
                    (setq start (point)))))
               ((eq ch ?})
                (let ((top (pop stack)))
                  (when (consp top) (setcar (cddr top) (point)))
                  (unless (eq top 'interp) (setq start (point)))))
               (t (setq start (point)))))))
        (mapcar (lambda (e) (cons (propertize (car e) 'my-end (nth 2 e)) (nth 1 e)))
                (nreverse res))))))

(defconst +my/css-file-regexp "\\.\\(css\\|scss\\|less\\|pcss\\|postcss\\)\\'")

(defun +my/css-buffer-p ()
  "Non-nil if the current buffer is a CSS-like file, whatever mode it is in."
  (or (derived-mode-p 'css-mode 'css-ts-mode 'scss-mode 'less-css-mode)
      (and buffer-file-name (string-match-p +my/css-file-regexp buffer-file-name))))

(defun +my/css-outline-candidates ()
  "Return (LABEL . POSITION) for each CSS/SCSS/Less rule, indented by nesting.
Each comma-separated selector group is one entry.  Buffers that are not in a
CSS mode are scanned as SCSS in a temporary copy, so comments are skipped."
  (if (derived-mode-p 'css-mode 'css-ts-mode 'scss-mode 'less-css-mode)
      (+my/css--scan)
    (let ((text (save-restriction (widen) (buffer-substring-no-properties (point-min) (point-max)))))
      (with-temp-buffer
        (require 'css-mode)
        (insert text)
        (scss-mode)
        (+my/css--scan)))))

(defun +my/outline-entry-at (entries pt)
  "Return the entry in ENTRIES for the innermost item containing PT.
Falls back to the closest item before PT, then the first item."
  (let ((start (lambda (e) (save-excursion (goto-char (cdr e)) (line-beginning-position)))))
    (or (car (last (cl-remove-if-not
                    (lambda (e) (and (<= (funcall start e) pt)
                                     (<= pt (get-text-property 0 'my-end (car e)))))
                    entries)))
        (car (last (cl-remove-if-not (lambda (e) (<= (funcall start e) pt)) entries)))
        (car entries))))

(defconst +my/outline-kinds
  '((java . (("class_declaration" "class" t)
             ("interface_declaration" "interface" t)
             ("enum_declaration" "enum" t)
             ("record_declaration" "record" t)
             ("annotation_type_declaration" "@interface" t)
             ("method_declaration" "ƒ" t)
             ("constructor_declaration" "ƒ" t)
             ("compact_constructor_declaration" "ƒ" t)
             ("variable_declarator" "·" nil)))
    (c-sharp . (("namespace_declaration" "namespace" t)
                ("file_scoped_namespace_declaration" "namespace" nil)
                ("class_declaration" "class" t)
                ("interface_declaration" "interface" t)
                ("struct_declaration" "struct" t)
                ("enum_declaration" "enum" t)
                ("record_declaration" "record" t)
                ("record_struct_declaration" "record struct" t)
                ("method_declaration" "ƒ" t)
                ("constructor_declaration" "ƒ" t)
                ("destructor_declaration" "ƒ" t)
                ("local_function_statement" "ƒ" t)
                ("property_declaration" "prop" nil)
                ("variable_declarator" "·" nil))))
  "Per tree-sitter language: (NODE-TYPE LABEL-PREFIX NESTS-CHILDREN) rows.")

(defun +my/outline-parser (lang)
  "Return a tree-sitter parser for LANG in this buffer, creating one if needed."
  (cond
   ((cl-find-if (lambda (p) (eq (treesit-parser-language p) lang))
                (treesit-parser-list)))
   ((treesit-language-available-p lang) (treesit-parser-create lang))
   (t (user-error "No tree-sitter grammar for %s; install it with M-x treesit-install-language-grammar" lang))))

(defun +my/outline-field-declarator-p (node)
  "Non-nil if the variable declarator NODE belongs to a class field, not a local."
  (let* ((parent (treesit-node-parent node))
         (grandparent (and parent (treesit-node-parent parent))))
    (or (equal (treesit-node-type parent) "field_declaration")
        (and grandparent (equal (treesit-node-type grandparent) "field_declaration")))))

(defun +my/treesit-outline-candidates (lang)
  "Return (LABEL . POSITION) for each declaration in LANG, indented by nesting."
  (let ((kinds (alist-get lang +my/outline-kinds))
        (root (treesit-parser-root-node (+my/outline-parser lang)))
        res)
    (cl-labels
        ((walk (node depth)
           (let* ((type (treesit-node-type node))
                  (kind (and (or (not (equal type "variable_declarator"))
                                 (+my/outline-field-declarator-p node))
                             (assoc type kinds)))
                  (name-node (and kind (treesit-node-child-by-field-name node "name")))
                  (d depth))
             (when name-node
               (push (cons (propertize (format "%s%s %s  L%d"
                                               (make-string (* 2 depth) ?\s)
                                               (nth 1 kind)
                                               (treesit-node-text name-node t)
                                               (line-number-at-pos (treesit-node-start node)))
                                       'my-end (treesit-node-end node))
                           (treesit-node-start node))
                     res)
               (when (nth 2 kind) (setq d (1+ depth))))
             (dolist (c (treesit-node-children node t))
               (walk c d)))))
      (walk root 0))
    (nreverse res)))

(defun +my/outline-language ()
  "Return the outline language for this buffer: css, java, c-sharp or jsx."
  (cond
   ((+my/css-buffer-p) 'css)
   ((or (derived-mode-p 'java-mode 'java-ts-mode)
        (and buffer-file-name (string-match-p "\\.java\\'" buffer-file-name)))
    'java)
   ((or (derived-mode-p 'csharp-mode 'csharp-ts-mode)
        (and buffer-file-name (string-match-p "\\.cs\\'" buffer-file-name)))
    'c-sharp)
   (t 'jsx)))

(defun +my/jsx-outline ()
  "Pick a declaration, component or tag from an indented outline and jump to it.
Detects CSS, Java, C# and JSX/TSX from the buffer."
  (interactive)
  (require 'consult)
  (let* ((lang (+my/outline-language))
         (entries (or (pcase lang
                        ('css (+my/css-outline-candidates))
                        ('jsx (+my/jsx-outline-candidates))
                        (_ (+my/treesit-outline-candidates lang)))
                      (user-error "Nothing to outline in this %s buffer" lang)))
         (idx (cl-position (+my/outline-entry-at entries (point)) entries))
         (cands (mapcar (lambda (e)
                          (propertize (car e) 'consult--candidate
                                      (copy-marker (cdr e))))
                        entries)))
    ;; Keep the list in file order and only move the highlight to the entry at
    ;; point (a `:default' would move that entry to the top of the list).
    (let* ((done nil)
           (select (lambda (&rest _)
                     (when (and idx (not done)
                                (bound-and-true-p vertico--total)
                                (> vertico--total 0))
                       (setq done t)
                       (vertico--goto idx)))))
      (advice-add 'vertico--update :after select)
      (unwind-protect
          (consult--read cands
                         :prompt "Outline: "
                         :sort nil
                         :require-match t
                         :category 'jsx-outline
                         :lookup #'consult--lookup-candidate
                         :state (consult--jump-state))
        (advice-remove 'vertico--update select)))))

(map! :leader :desc "Code outline" "c o" #'+my/jsx-outline)

;; Git permalink: `SPC g y' copies a commit-pinned GitHub link to the selection,
;; or to the current line when nothing is selected.
(defun +my/git-permalink ()
  "Copy a permalink (commit hash, not branch) to the selection or current line."
  (interactive)
  (require 'git-link)
  (let ((git-link-use-commit t)
        (git-link-open-in-browser nil))
    (apply #'git-link (git-link--remote)
           (if (use-region-p)
               (git-link--get-region)
             (list (line-number-at-pos) nil)))))

(map! :leader :desc "Copy git permalink" "g y" #'+my/git-permalink)

;; Use tree-sitter CSS highlighting for .css files when the grammar is installed.
(after! treesit
  (add-to-list 'treesit-extra-load-path (concat doom-cache-dir "tree-sitter/")))
(add-to-list 'major-mode-remap-alist '(css-mode . css-ts-mode))

;; Org: turn the selected text into a link to the URL on the clipboard
;; (`SPC l y', or `C-c y' from any state incl. insert). With no selection,
;; prompt for the link text.
(defun +my/org-link-from-clipboard ()
  "Wrap the active region in an Org link whose target is the clipboard URL."
  (interactive)
  (let ((url (string-trim (or (current-kill 0 t) ""))))
    (unless (string-match-p "\\`[a-z][a-z0-9+.-]*:" url)
      (user-error "Clipboard doesn't look like a URL: %s" url))
    (if (use-region-p)
        (let ((label (buffer-substring-no-properties (region-beginning) (region-end))))
          (delete-region (region-beginning) (region-end))
          (insert (org-link-make-string url label)))
      (let ((label (read-string "Link text (empty for bare URL): ")))
        (insert (org-link-make-string url (unless (string-empty-p label) label)))))))

(map! :after org :map org-mode-map :localleader
      :desc "Link from clipboard" "y" #'+my/org-link-from-clipboard)
(map! :after org :map org-mode-map "C-c y" #'+my/org-link-from-clipboard)

;; Side-by-side diffs: old on the left, new on the right, control panel in the
;; same frame instead of a separate one.
(after! ediff
  (setq ediff-split-window-function #'split-window-horizontally
        ediff-window-setup-function #'ediff-setup-windows-plain
        ediff-diff-options "-w"))

;; Claude Code: highlight code, switch to the Claude window and ask -- it already
;; sees the selection and current file. Proposed edits open as ediff.
(use-package! claude-code-ide
  :commands (claude-code-ide claude-code-ide-menu)
  :init
  (map! :leader
        (:prefix-map ("k" . "claude")
         :desc "Menu"            "k" #'claude-code-ide-menu
         :desc "Start/switch"    "s" #'claude-code-ide
         :desc "Send prompt"     "p" #'claude-code-ide-send-prompt
         :desc "Toggle window"   "t" #'claude-code-ide-toggle
         :desc "Stop"            "q" #'claude-code-ide-stop))
  :config
  ;; Absolute path: Emacs.app launched from the Dock may not have Homebrew on PATH.
  (setq claude-code-ide-cli-path "/opt/homebrew/bin/claude"
        claude-code-ide-terminal-backend 'ghostel)
  (claude-code-ide-emacs-tools-setup))

;; Rich, Typora-ish Markdown: hide syntax, big headings, inline images.
;; C-c C-x C-m toggles markup hiding when you need to see the raw syntax.
(after! markdown-mode
  ;; setq-default: these are buffer-local, so plain setq gets wiped by the mode.
  (setq-default markdown-hide-markup t
                markdown-hide-urls t)
  (setq markdown-fontify-code-blocks-natively t
        markdown-enable-highlighting-syntax t
        markdown-display-remote-images t)
  (add-hook 'markdown-mode-hook #'markdown-display-inline-images)
  (add-hook 'markdown-mode-hook #'visual-line-mode))

;; Via custom-set-faces! so heading sizes survive theme (re)loads.
(custom-set-faces!
  '(markdown-header-face-1 :height 1.6 :weight bold)
  '(markdown-header-face-2 :height 1.4 :weight bold)
  '(markdown-header-face-3 :height 1.2 :weight bold)
  '(markdown-header-face-4 :height 1.1 :weight bold))

(defun my/org-tags-all-files ()
  "Tag/property match across every .org file under `org-directory'."
  (interactive)
  (let ((org-agenda-files
         (directory-files-recursively (expand-file-name org-directory) "\\.org$")))
    (call-interactively #'org-tags-view)))

(map! :leader
      :desc "Search tags (all org files)" "n m" #'my/org-tags-all-files)

;; csharp-ls (installed as a dotnet global tool) and the Homebrew .NET runtime
;; aren't on PATH when Emacs.app is launched from the Dock.
(let ((tools (expand-file-name "~/.dotnet/tools")))
  (add-to-list 'exec-path tools)
  (setenv "PATH" (concat tools path-separator (getenv "PATH")))
  (setenv "DOTNET_ROOT" "/opt/homebrew/opt/dotnet/libexec"))

;; Show eldoc (TypeScript types, signatures) in a popup at point on demand
;; with `SPC c h', and keep the echo area to a single line.
(use-package! eldoc-box
  :commands (eldoc-box-help-at-point eldoc-box-hover-at-point-mode)
  :init
  (setq eldoc-echo-area-use-multiline-p nil)
  (map! :leader :desc "Hover doc popup" "c h" #'eldoc-box-help-at-point)
  :config
  (setq eldoc-box-max-pixel-width 800
        eldoc-box-max-pixel-height 500))

;; The css-modules TS plugin answers go-to-definition for `styles.foo' with the
;; wrong line in the .module.css file (it reports positions in its generated
;; typings). Look the class up in the CSS file ourselves instead, and fall back
;; to the language server for anything else.
(require 'thingatpt)

(defun +my/css-module-class-location ()
  "Return (FILE . POS) of the CSS class for `styles.foo' at point, or nil."
  (when (thing-at-point-looking-at
         "\\([A-Za-z_$][A-Za-z0-9_$]*\\)\\.\\([A-Za-z_][A-Za-z0-9_-]*\\)")
    (let ((obj (match-string-no-properties 1))
          (cls (match-string-no-properties 2))
          (case-fold-search nil)
          file)
      (save-excursion
        (goto-char (point-min))
        (when (re-search-forward
               (format "import[ \t\n]+%s[ \t\n]+from[ \t\n]+['\"]\\([^'\"]+\\.s?css\\)['\"]"
                       (regexp-quote obj))
               nil t)
          (setq file (expand-file-name (match-string-no-properties 1)
                                       (file-name-directory (or buffer-file-name
                                                                default-directory))))))
      (when (and file (file-exists-p file))
        (with-current-buffer (find-file-noselect file)
          (save-excursion
            (goto-char (point-min))
            (when (re-search-forward
                   (format "\\.\\(%s\\)\\([^A-Za-z0-9_-]\\|$\\)" (regexp-quote cls))
                   nil t)
              (cons file (match-beginning 1)))))))))

(defun +my/css-module-jump (&rest _)
  "Jump to the CSS module class at point; return non-nil if it did."
  (when-let ((loc (+my/css-module-class-location)))
    (xref-push-marker-stack)
    (find-file (car loc))
    (goto-char (cdr loc))
    t))

(advice-add '+lookup/definition :before-until #'+my/css-module-jump)

;; Meow's `U' (undo in selection) just sends C-/ with the region active. Doom's
;; undo-fu ignores the region unless this is on.
(after! undo-fu
  (setq undo-fu-allow-undo-in-region t))

;; Undo within the selection, and keep the selection active so `U' can be
;; pressed again to keep stepping back.
(defun +my/meow-undo-in-selection ()
  (interactive)
  (when (region-active-p)
    (let ((cmd (key-binding (kbd "C-/")))
          (deactivate-mark nil))
      (setq this-command cmd)
      (call-interactively cmd)
      (setq deactivate-mark nil))))

(after! meow
  (meow-normal-define-key '("U" . +my/meow-undo-in-selection)))

;; `w' marks the word, and pressing it again keeps extending the selection one
;; word at a time (Meow's own `w' just re-marks the same word).
(defun +my/meow-mark-word-extend ()
  (interactive)
  (if (and (region-active-p) (eq last-command this-command))
      (call-interactively #'meow-next-word)
    (call-interactively #'meow-mark-word)))

(after! meow
  (meow-normal-define-key '("w" . +my/meow-mark-word-extend)))

;; `T' in normal state steps the Org heading or checkbox item at point through
;; its common statuses. Meow's normal state swallows unbound keys, so it can't
;; live in `org-mode-map'; outside Org it does nothing.
(defvar +my/org-todo-cycle '("TODO" "STRT" "DONE")
  "Statuses `T' steps a heading through, then back to no status.")

(defun +my/org-next-todo-state ()
  "The status after the current heading's, or nil to clear it."
  (let* ((cycle (seq-filter (lambda (state) (member state org-todo-keywords-1))
                            +my/org-todo-cycle))
         (rest (cdr (member (org-get-todo-state) cycle))))
    (cond ((null (org-get-todo-state)) (car cycle))
          (rest (car rest))
          (t nil))))

(defun +my/org-toggle-status-dwim ()
  "Toggle the checkbox at point, or step the heading's status."
  (interactive)
  (cond
   ((not (derived-mode-p 'org-mode)) (user-error "Not in an Org buffer"))
   ((org-at-item-checkbox-p) (org-toggle-checkbox))
   ((org-at-heading-p) (org-todo (or (+my/org-next-todo-state) 'none)))
   (t (user-error "Not on a heading or a checkbox"))))

(after! meow
  (meow-normal-define-key '("T" . +my/org-toggle-status-dwim)))

(defvar +my/diff-hl-branch-mode nil)

(defun +my/diff-hl-toggle-branch-base ()
  "Switch the gutter between HEAD and the merge-base with the main branch."
  (interactive)
  (if +my/diff-hl-branch-mode
      (progn
        (diff-hl-reset-reference-rev-in-project)
        (setq +my/diff-hl-branch-mode nil)
        (message "Gutter: changes vs HEAD"))
    (let ((base (magit-git-string "merge-base" "HEAD"
                                  (concat "origin/" (magit-main-branch)))))
      (diff-hl-set-reference-rev-in-project base)
      (setq +my/diff-hl-branch-mode t)
      (message "Gutter: changes vs %s (branch point)" (substring base 0 8)))))

(map! :leader :desc "Gutter: toggle branch/HEAD" "g b" #'+my/diff-hl-toggle-branch-base)

(after! diff-hl
  (setq diff-hl-fringe-flat-bmp 'diff-hl-bmp-middle))

(defun +my/org-promote-dwim ()
  "Promote the heading or list item at point."
  (interactive)
  (unless (derived-mode-p 'org-mode) (user-error "Not in an Org buffer"))
  (org-metaleft))

(defun +my/org-demote-dwim ()
  "Demote the heading or list item at point."
  (interactive)
  (unless (derived-mode-p 'org-mode) (user-error "Not in an Org buffer"))
  (org-metaright))

(defun +my/org-promote-subtree-dwim ()
  "Promote the heading or list item at point along with its children."
  (interactive)
  (unless (derived-mode-p 'org-mode) (user-error "Not in an Org buffer"))
  (org-shiftmetaleft))

(defun +my/org-demote-subtree-dwim ()
  "Demote the heading or list item at point along with its children."
  (interactive)
  (unless (derived-mode-p 'org-mode) (user-error "Not in an Org buffer"))
  (org-shiftmetaright))

(after! meow
  (meow-normal-define-key
   '("{" . +my/org-promote-dwim)
   '("}" . +my/org-demote-dwim)
   '("(" . +my/org-promote-subtree-dwim)
   '(")" . +my/org-demote-subtree-dwim)))

(defun +my/org-move-up-dwim ()
  "Move the heading or list item at point above its previous sibling."
  (interactive)
  (unless (derived-mode-p 'org-mode) (user-error "Not in an Org buffer"))
  (org-metaup))

(defun +my/org-move-down-dwim ()
  "Move the heading or list item at point below its next sibling."
  (interactive)
  (unless (derived-mode-p 'org-mode) (user-error "Not in an Org buffer"))
  (org-metadown))

(after! meow
  (meow-normal-define-key
   '("%" . +my/org-move-up-dwim)
   '("$" . +my/org-move-down-dwim)))
