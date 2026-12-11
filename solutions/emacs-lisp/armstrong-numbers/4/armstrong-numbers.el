;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (calc)
  (calc-pop 0)
  (calc-push-list (list  n))
  (with-current-buffer "*Calculator*"
    (if (>= n 10 )
        (progn 
          (while (>= (calc-top 1) 10)
            (calc-enter 1)
            (execute-kbd-macro "10%")
            (execute-kbd-macro "\t")
            (execute-kbd-macro "10\\"))
          (execute-kbd-macro (make-string (1- (calc-stack-size)) ?|)))
      (execute-kbd-macro "1vp"))
    (calc-enter 1)
    (execute-kbd-macro "vl")
    (execute-kbd-macro "stl")
    (execute-kbd-macro "'<x:x^l>")
    (execute-kbd-macro "=")
    (execute-kbd-macro "VM$")
    (execute-kbd-macro "u+")
    (= (calc-top 1) n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
