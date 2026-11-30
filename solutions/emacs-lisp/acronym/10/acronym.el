;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase)
  (with-temp-buffer
    (insert (format "|%s|\n" (replace-regexp-in-string "[ _-]+" "|" phrase)))
    (insert "|\n")
    (insert "|\n")
    (insert "#+TBLFM: ")
    (insert "@2$<..@2$>='(string-to-char @-1)")
    (insert "::")
    (insert "@3$1='(upcase (concat '(@-1$<..@-1$>)));L")
    (previous-line)
    (org-mode)
    (org-cycle)
    (goto-char (point-max))
    (search-backward "#+TBLFM")
    (org-ctrl-c-ctrl-c)
    (car (nth 2 (org-table-to-lisp
                 (buffer-substring-no-properties (point-min) (point-max)))))))

(provide 'acronym)
;;; acronym.el ends here
