;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (let* ((str (number-to-string n))
         (len (seq-length str)))
    (= (seq-reduce
        (lambda (acc digit)
          (+ acc (expt (- digit ?0) len)))
        str 0)
       n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
