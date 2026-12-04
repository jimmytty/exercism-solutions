;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (let ((initials ""))
    (dotimes (i (length phrase))
      (let ((is-sep (or (= i 0) (memq (aref phrase (1- i)) '(?  ?_ ?-))))
            (char (aref phrase i)))
        (when (and is-sep (eq (char-syntax char) ?w))
          (setq initials (concat initials (upcase (string char)))))))
    initials))
  
(provide 'acronym)
;;; acronym.el ends here
