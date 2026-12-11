;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let* ((str (number-to-string n))
         (digits (seq-split str 1))
         (sum 0))
    (seq-do
     (lambda (digit)
       (setq sum (+ sum (expt (string-to-number digit) (length digits)))))
     digits)
    (= sum n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
