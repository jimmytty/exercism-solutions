;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n &optional num len sum)
  (let* ((num (or num n))
         (len (or len (or (and (= num 0) 1) (floor (+ 1 (log num 10))))))
         (sum (or sum 0)))
    (if (not (zerop num))
        (armstrong-p n (/ num 10) len (+ sum (expt (% num 10) len)))
      (= sum n))))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
