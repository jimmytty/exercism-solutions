;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let* ((str (number-to-string n))
         (len (cl-loop for digit across (number-to-string n)
                       for sum = 1 then (+ sum 1)
                       finally return sum)))
    (cl-loop for digit across str
             for sum = (expt (% (- digit ?0) 10) len) then (+ sum (expt (% (- digit ?0) 10) len))
             finally return (= sum n))))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
