;;; build.el --- build docs/index.html and doom-org-guide.md -*- lexical-binding: t; -*-
;; Usage: emacs --batch -l build.el
(require 'org) (require 'ox-html) (require 'ox-md)
(setq org-confirm-babel-evaluate nil make-backup-files nil
      org-html-htmlize-output-type nil org-html-validation-link nil org-html-prefer-user-labels t
      org-html-head-include-default-style nil org-html-head-include-scripts nil)
(defconst b-dir (file-name-directory (or load-file-name buffer-file-name)))
(defconst b-css (with-temp-buffer (insert-file-contents (expand-file-name "docs/style.css" b-dir)) (buffer-string)))
(defun b-src-block (block _contents _info)
  (format "```%s\n%s```\n" (or (org-element-property :language block) "")
          (org-remove-indentation (org-element-property :value block))))
;; The text of an example block may lack the final newline, which would glue the
;; closing fence to the last line and break the page on GitHub.
(defun b-example-block (block _contents _info)
  (format "```\n%s\n```\n" (string-trim-right (car (org-export-unravel-code block)) "\n+")))
(org-export-define-derived-backend 'guide-md 'md
  :translate-alist '((src-block . b-src-block)
                     (example-block . b-example-block)))
(defconst b-nav "<nav class=\"top\"><a href=\"https://piakbt.github.io/doom-emacs-guide/doom-emacs-tutorial.html\">Doom tutorial</a> <a href=\"https://piakbt.github.io/doom-emacs-guide/doom-emacs-reference.html\">Doom reference</a> <strong>Org guide</strong> <a href=\"https://piakbt.github.io/doom-org-manual/\">Org manual</a> <a href=\"https://piakbt.github.io/doom-org-roam-manual/\">Org-roam manual</a></nav>")
(defun b-export (backend file plist)
  (with-temp-buffer
    (insert-file-contents (expand-file-name "doom-org-guide.org" b-dir))
    ;; escape < and > inside key names
    (goto-char (point-min))
    (while (re-search-forward "{{{[iv r]?kbd(\\([^)]*\\))}}}" nil t)
      (let ((s (match-string 1)))
        (when (string-match-p "[<>]" s)
          (replace-match (string-replace ">" "&gt;" (string-replace "<" "&lt;" s)) t t nil 1))))
    (org-mode)
    ;; readable, stable anchors
    (let ((seen (list "table-of-contents" "content")))   ; ids that the page itself uses
      (org-map-entries
       (lambda ()
         (let* ((base (string-trim (replace-regexp-in-string "[^a-z0-9]+" "-" (downcase (org-get-heading t t t t))) "-" "-"))
                (id base) (n 1))
           (while (member id seen) (setq n (1+ n) id (format "%s-%d" base n)))
           (push id seen)
           (org-entry-put nil "CUSTOM_ID" id)))))
    (let ((out (org-export-as backend nil nil nil plist)))
      (when (eq backend 'html)          ; side contents and links to the other guides
        (setq out (string-replace "<body>" "<body class=\"ref\">" out)
              out (replace-regexp-in-string "<div id=\"content\"[^>]*>" (lambda (m) (concat m "\n" b-nav)) out t t)))
      (with-temp-file (expand-file-name file b-dir) (when (eq backend 'guide-md)
          (insert "# Org Mode Compact Guide for Doom Emacs\n\n"))
        (insert (string-trim out) "\n")))))
(b-export 'html "docs/index.html" (list :html-head (concat "<style>\n" b-css "</style>") :html-postamble nil))
(b-export 'guide-md "doom-org-guide.md" nil)
