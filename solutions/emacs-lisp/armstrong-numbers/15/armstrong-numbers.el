;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let ((tblfm "#+TBLFM: ")
        (formulas '("@2$<..@2$> = '(length '(@1$<..@1$>)) ;N"
                    "@3$<..@3$> = @1 ^ @2 ;N"
                    "@4$1 = vsum(@3$<..@3$>) ;N"
                    "@5$1 = '(concat @1$<..@1$>)"
                    "@6$1 = if ( @4 = @5, t, nil )")))
    (with-temp-buffer
      (insert (number-to-string n))
      (goto-char (point-min))
      (while (not (eolp))
        (insert "|")
        (forward-char 1))
      (org-mode)
      (dotimes (i (length formulas))
        (org-table-insert-row 1))
      (goto-char (point-max))
      (insert tblfm)
      (insert (string-join formulas " :: "))
      (org-table-recalculate-buffer-tables)
      (goto-char (point-min))
      (org-mode)
      (intern (caar (last (org-table-to-lisp)))))))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
