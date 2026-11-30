;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase &optional result)
  (if-let* ((has-len (> (length phrase) 0))
            (sep-idx (or (string-match-p "[ _-]\\w" phrase) -1))
            (new-phrase (or (and (>= sep-idx 0) (substring phrase (1+ sep-idx))) ""))
            (new-result (concat result (substring phrase 0 1))))
      (acronym new-phrase new-result )
    (upcase result)))

(provide 'acronym)
;;; acronym.el ends here
