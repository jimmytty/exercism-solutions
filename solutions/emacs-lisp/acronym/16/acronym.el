;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (let (chars)
    (dolist (word
             (split-string phrase "[ _-]+")
             (upcase (concat (reverse chars))))
      (push (string-to-char word) chars))))

(provide 'acronym)
;;; acronym.el ends here
