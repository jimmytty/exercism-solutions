;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (cl-labels
      ((integer-digits-count (num)
         (cl-loop for x = num then (/ x 10)
                  count t
                  until (< x 10)))
       (integer-sum-expt-digit-len (num)
         (cl-loop for len = (integer-digits-count num)
                  for idx = 0 then (1+ idx)
                  for digit = (% (/ n (expt 10 (- len idx 1))) 10)
                  for power = (expt digit len)
                  sum power
                  while (< idx (1- len)))))
    (= (integer-sum-expt-digit-len n) n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
