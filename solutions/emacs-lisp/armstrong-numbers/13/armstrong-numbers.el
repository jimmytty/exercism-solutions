;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let ((len (or (and (= n 0) 1) (floor (+ 1 (log n 10))))))
    (cl-loop for num = n then (/ num 10)
             for sum = (expt (% num 10) len) then (+ sum (expt (% num 10) len))
             when (zerop num)
             return (= sum n))))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
