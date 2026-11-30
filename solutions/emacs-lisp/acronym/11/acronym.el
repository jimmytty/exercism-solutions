;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase)
  (seq-mapcat (lambda (w) (upcase (substring w 0 1)))
              (split-string phrase "[ _-]+")
              'string))

(provide 'acronym)
;;; acronym.el ends here
