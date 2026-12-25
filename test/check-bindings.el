;;; check-bindings.el --- compare the guide with a running Doom Emacs -*- lexical-binding: t; -*-
;; Reads every "{{{kbd(KEY)}}} (~command~)" pair from doom-org-guide.org and
;; checks that KEY runs that command in the right buffer and Evil state.
;; Usage: test/run.sh   (writes test/report.txt, exits non-zero on mismatch)

(defvar gc-root (file-name-directory (directory-file-name (file-name-directory (or load-file-name buffer-file-name)))))
(defvar gc-dir (file-name-as-directory (make-temp-file "org-guide-" t)))
(setq org-directory gc-dir org-agenda-files (list gc-dir)
      org-roam-directory (expand-file-name "roam/" gc-dir))
(make-directory (expand-file-name "roam/daily" gc-dir) t)
(make-directory (expand-file-name "journal" gc-dir) t)

;; Commands that call another command, depending on what is at point.
(defconst gc-delegates
  '((org-cycle org-table-next-field) (org-shifttab org-table-previous-field)
    (+org/return org-table-next-row) (org-meta-return org-ctrl-c-ret)
    (org-forward-heading-same-level outline-forward-same-level)))
;; Prefix commands that read one more key themselves.
(defconst gc-dispatchers
  '(org-sparse-tree org-agenda org-export-dispatch org-agenda-view-mode-dispatch))

(defun gc-norm (cmd)
  (while (and (symbolp cmd) (fboundp cmd) (symbolp (symbol-function cmd)) (symbol-function cmd))
    (setq cmd (symbol-function cmd)))
  cmd)

(defun gc-pairs ()
  "Return (KIND KEY COMMAND CONTEXT LINE) for every pair in the guide."
  (with-temp-buffer
    (insert-file-contents (expand-file-name "doom-org-guide.org" gc-root))
    (let ((ctx "org") keys res end)
      (while (re-search-forward "^\\(\\*+\\) .*$\\|^:KEYS: \\(.*\\)$\\|{{{\\([ivr]?kbd\\)(\\(.*?\\))}}}\\|(~\\([^~ ]+\\)~)" nil t)
        (cond ((match-string 1) (setq ctx "org" keys nil))
              ((match-string 2) (setq ctx (match-string 2)))
              ((match-string 3)
               ;; keys belong together only when separated by commas
               (unless (and end (string-match-p "\\`[,\n ]+\\'" (buffer-substring end (match-beginning 0))))
                 (setq keys nil))
               (push (list (match-string 3) (string-replace "\\," "," (match-string 4))) keys)
               (setq end (match-end 0)))
              ((match-string 5)
               (when (and end (string-match-p "\\`[\n ]+\\'" (buffer-substring end (match-beginning 0))))
                 (dolist (k (reverse keys))
                   (push (list (car k) (cadr k) (intern (match-string 5)) ctx (line-number-at-pos)) res)))
               (setq keys nil))))
      (nreverse res))))

(defun gc-vec (key)
  "Candidate key vectors for KEY, graphical form first."
  (let ((g key))
    (dolist (r '(("S-TAB" . "<backtab>") ("RET" . "<return>") ("TAB" . "<tab>")
                 ("LEFT" . "<left>") ("RIGHT" . "<right>") ("UP" . "<up>") ("DOWN" . "<down>") ("ESC" . "<escape>")))
      (let ((case-fold-search nil)) (setq g (replace-regexp-in-string (concat "\\_<" (car r) "\\_>\\|" (regexp-quote (car r)) "\\'") (cdr r) g t t))))
    (setq g (replace-regexp-in-string "\\([CMS]-\\)+<" (lambda (m) (concat "<" (substring m 0 -1))) g t t))
    (setq g (replace-regexp-in-string "<<" "<" g))
    (delq nil (list (ignore-errors (kbd g)) (ignore-errors (kbd key))
                    (and (string-match-p "RET\\|TAB" key)
                         (ignore-errors (kbd (replace-regexp-in-string "-RET" "-<return>" key))))))))

(defun gc-lookup (key cmd)
  (setq key (string-remove-prefix "SPC u " key)) ; prefix argument
  (let (found)
    (dolist (v (gc-vec key))
      (let ((b (key-binding v t)))
        (when (numberp b)               ; too long: maybe a dispatcher
          (setq b nil))
        (when (and b (symbolp b)) (push b found))))
    (let* ((parts (split-string key " ")) (n (1- (length parts))))
      (while (> n 0)
        (let ((b (ignore-errors (key-binding (kbd (string-join (seq-take parts n) " ")) t))))
          (when (memq b gc-dispatchers) (push (list 'via b (string-join (seq-drop parts n) " ")) found)))
        (setq n (1- n))))
    (let ((want (gc-norm cmd)))
      (cond ((seq-some (lambda (b) (and (symbolp b) (eq (gc-norm b) want))) found) (list 'ok nil))
            ((seq-some (lambda (b) (and (symbolp b) (memq cmd (cdr (assq b gc-delegates))))) found) (list 'ok 'delegates))
            ((assq 'via (seq-filter #'consp found)) (list 'ok (assq 'via (seq-filter #'consp found))))
            (t (list 'BAD found))))))

(defun gc-open ()
  (find-file (expand-file-name "t.org" gc-dir))
  (when (= (buffer-size) 0)
    (insert "* TODO Alpha :work:\nSCHEDULED: " (format-time-string "<%Y-%m-%d %a>") "\ntext\n| a | b |\n| 1 | 2 |\n\n- item\n")
    (save-buffer))
  (goto-char (point-min)))

(defun gc-in (kind ctx fn)
  "Call FN with the buffer and state for KIND and CTX current."
  (pcase ctx
    ("agenda" (unless (derived-mode-p 'org-agenda-mode) (gc-open) (org-agenda nil "a")))
    ("capture" (let ((org-capture-templates '(("t" "t" entry (file "t.org") "* %?")))) (gc-open) (org-capture nil "t")))
    ("journal" (gc-open) (let ((org-journal-carryover-items "")) (org-journal-new-entry nil)))
    (_ (gc-open)))
  (when (equal kind "rkbd")
    (switch-to-buffer (get-buffer-create "*roam-test*")) (org-roam-mode))
  (pcase kind
    ("ikbd" (evil-insert-state)) ("vkbd" (evil-visual-state))
    ("kbd" (unless (equal ctx "agenda") (evil-normal-state)))
    ("rkbd" (evil-normal-state)))
  (prog1 (if (and (equal kind "ikbd") (equal ctx "org"))
             ;; try on the heading and inside a table
             (let ((a (funcall fn))) (if (eq (car a) 'ok) a (search-forward "| a") (funcall fn)))
           (funcall fn))
    (when (equal ctx "capture") (org-capture-kill))
    (when (bound-and-true-p evil-local-mode) (unless (equal ctx "agenda") (evil-normal-state)))))

;; Flags of the org module that some keys need.
(defconst gc-flags '(("^org-journal-" . +journal) ("^org-plot/" . +gnuplot)))
(defun gc-off (cmd)
  "Return the flag that CMD needs, if it is not enabled."
  (let ((f (cdr (seq-find (lambda (x) (string-match-p (car x) (symbol-name cmd))) gc-flags))))
    (and f (not (eval (list 'modulep! :lang 'org f) t)) f)))

(defun gc-sheet ()
  "Pairs for the cheat sheet.  Its tables show no commands; test/cheat-sheet.txt has them."
  (let (res shown)
    (with-temp-buffer
      (insert-file-contents (expand-file-name "doom-org-guide.org" gc-root))
      (re-search-forward "^\\* Cheat Sheet") (re-search-forward "^| What")
      (let ((end (save-excursion (re-search-forward "^\\* ") (point))))
        (while (re-search-forward "{{{kbd(\\(.*?\\))}}}" end t) (push (string-replace "\\," "," (match-string 1)) shown))))
    (with-temp-buffer
      (insert-file-contents (expand-file-name "test/cheat-sheet.txt" gc-root))
      (while (re-search-forward "^\\(.*?\\)\t\\(.*?\\)\t\\(.*\\)$" nil t)
        (push (list "kbd" (match-string 2) (intern (match-string 3)) (if (equal (match-string 1) "any") "org" (match-string 1)) (line-number-at-pos)) res)))
    (unless (equal (sort (copy-sequence shown) #'string<) (sort (mapcar #'cadr res) #'string<))
      (error "The cheat sheet and test/cheat-sheet.txt list different keys"))
    (nreverse res)))

(defun gc-table ()
  "Check the stock-to-Doom table: both keys must run the same command."
  (let (rows res)
    (with-temp-buffer
      (insert-file-contents (expand-file-name "doom-org-guide.org" gc-root))
      (search-forward "| Stock key |")
      (while (re-search-forward "^| {{{kbd(\\(.*?\\))}}} | \\(.*?\\) | \\(.*?\\) |$" nil t)
        (push (list (string-replace "\\," "," (match-string 1)) (match-string 2) (match-string 3)) rows)))
    (gc-open) (evil-normal-state)
    (dolist (r (nreverse rows))
      (pcase-let* ((`(,stock ,doom ,what) r)
                   (a (gc-norm (key-binding (kbd stock) t)))
                   (k (and (string-match "kbd(\\([^)]*\\))}}}\\'" doom) (match-string 1 doom)))
                   (b (gc-norm (key-binding (kbd k) t))))
        (push (format "%s table %-14s %-30s %-12s %-28s %s"
                      (cond ((eq a b) "ok  ")
                            ((member stock '("C-u" "C-c !")) "ok* ") ; documented differences
                            ((member k '("RET")) "ok~ ")            ; does the same via dwim
                            ((equal stock "C-c C-j") "ok~ ")        ; other UI, same purpose
                            (t "BAD "))
                      stock a k b what) res)))
    (nreverse res)))

(defun gc-run ()
  (let ((bad 0) (n 0) lines)
    (condition-case err
        (progn
          (require 'org-roam) (require 'org-agenda) (require 'org-journal nil t)
          (when (boundp 'org-journal-dir) (setq org-journal-dir (expand-file-name "journal/" gc-dir)))
          (dolist (l (gc-table))
            (setq n (1+ n))
            (when (string-prefix-p "BAD" l) (setq bad (1+ bad)))
            (push l lines))
          (dolist (p (append (gc-sheet) (gc-pairs)))
            (pcase-let* ((`(,kind ,key ,cmd ,ctx ,line) p)
                         (off (gc-off cmd))
                         (r (condition-case e (if off (list 'skip (format "needs %s" off)) (gc-in kind ctx (lambda () (gc-lookup key cmd)))) (error (list 'BAD e)))))
              (setq n (1+ n))
              (unless (memq (car r) '(ok skip)) (setq bad (1+ bad)))
              (push (format "%-4s line %-5d %-8s %-5s %-18s %-42s %s" (car r) line ctx kind key cmd (or (cadr r) "")) lines))))
      (error (setq bad (1+ bad)) (push (format "ERROR %S" err) lines)))
    (push (format "\n%d bindings, %d skipped because a flag is off, %d mismatches (Emacs %s, Org %s)" n (seq-count (lambda (l) (string-prefix-p "skip" l)) lines) bad emacs-version org-version) lines)
    (with-temp-file (expand-file-name "test/report.txt" gc-root) (insert (string-join (nreverse lines) "\n") "\n"))
    (let ((kill-emacs-hook nil)) (kill-emacs (if (> bad 0) 1 0)))))
(run-with-timer 3 nil #'gc-run)
