;;; accumulate.el --- Accumulate (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun accumulate (lst op)
  (let (acc)
    (dolist (e lst (nreverse acc))
      (push (funcall op e) acc))))

(provide 'accumulate)
;;; accumulate.el ends here
