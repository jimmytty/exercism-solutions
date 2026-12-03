;;; accumulate.el --- Accumulate (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun accumulate (lst op)
  (let (acc)
    (dolist (e lst)
      (push (funcall op e) acc))
    (reverse acc))
  )

(provide 'accumulate)
;;; accumulate.el ends here
