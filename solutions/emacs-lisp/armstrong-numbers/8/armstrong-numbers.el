;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let ((len (or (and (= n 0) 1) (floor (+ 1 (log n 10))))))
    (= (apply
        #'+
        (mapcan
         (lambda (x)
           (list (expt (/ (% n (expt 10 x)) (expt 10 (1- x))) len)))
         (number-sequence 1 len)))
       n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
