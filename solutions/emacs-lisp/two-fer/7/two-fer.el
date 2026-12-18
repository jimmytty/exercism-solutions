;;; two-fer.el --- Two-fer Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

(defun two-fer (&optional name)
;;; Code:
  (mapconcat
   (lambda (sym)
     (if (eq sym 'name\,)
         (concat (or name "you") ",")
       (symbol-name sym)))
   (quote (One for name\, one for me.))
   " "))

(provide 'two-fer)
;;; two-fer.el ends here
