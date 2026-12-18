;;; two-fer.el --- Two-fer Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

(defun two-fer (&optional name)
;;; Code:
  (format "One for %s, one for me."
          (condition-case err
              (or name (error "you"))
            (error (cadr err)))))

(provide 'two-fer)
;;; two-fer.el ends here
