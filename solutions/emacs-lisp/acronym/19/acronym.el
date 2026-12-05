;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (let* ((text (concat " " (upcase phrase)))
         (initials (seq-mapn (lambda (a b)
                               (and (memq a '(?  ?_ ?-))
                                    (eq (char-syntax b) ?w) b))
                             text
                             (substring text 1))))
    (seq-concatenate 'string (seq-filter #'identity initials))))
  
(provide 'acronym)
;;; acronym.el ends here
