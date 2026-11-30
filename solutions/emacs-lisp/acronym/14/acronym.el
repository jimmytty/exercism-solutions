;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase &optional result)
  (if-let* ((has-len (> (length phrase) 0))
            (words (split-string phrase "[ _-]+")))
      (acronym (string-join (cdr words) " ")
               (concat result (substring (car words) 0 1)))
    (upcase result)))

(provide 'acronym)
;;; acronym.el ends here
