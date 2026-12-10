;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let* ((str (number-to-string n))
         (len (length str))
         (sum 0))
    (dotimes (i len)
      (setq sum (+ sum (expt (string-to-number (substring str i (1+ i))) len))))
    (= sum n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
