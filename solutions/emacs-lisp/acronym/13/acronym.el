;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase)
  (cadr
   (seq-reduce
    (lambda (st chr)
      (cond ((and (car st) (eq (char-syntax chr) ?w))
             (list nil (concat (cadr st) (upcase (string chr)))))
            ((memq chr '(?  ?_ ?-)) (list t (cadr st)))
            (t st)))
    phrase
    (list t ""))))


(provide 'acronym)
;;; acronym.el ends here
