;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase)
  (upcase
   (concat
    (delq
     nil
     (seq-map-indexed
      (lambda (chr idx)
        (and (or (= idx 0)
                 (and (memq (elt phrase (1- idx)) '(?  ?_ ?-))
                      (eq (char-syntax chr) ?w)))
             chr))
      phrase)))))

(provide 'acronym)
;;; acronym.el ends here
