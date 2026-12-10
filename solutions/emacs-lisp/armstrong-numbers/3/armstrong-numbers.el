;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let* ((num n)
         (len (or (and (= num 0) 1) (floor (+ 1 (log num 10)))))
         (sum 0))
    (dolist (i (number-sequence 0 (1- len)) (= sum n))
      (incf sum (expt (% num 10) len))
      (setq num (/ num 10)))))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
