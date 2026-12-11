;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (calc)
  (with-current-buffer "*Calculator*"
    (calc-pop 0)
    (execute-kbd-macro (format "'\"%d\"" n))
    (execute-kbd-macro "'<x:x-48>")
    (execute-kbd-macro "VM$")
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
