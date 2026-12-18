;;; two-fer.el --- Two-fer Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

(defun two-fer (&optional name)
;;; Code:
  (format "One for %s, one for me."
          (catch 'you
            (unless name (throw 'you "you"))
            name)))

(provide 'two-fer)
;;; two-fer.el ends here
