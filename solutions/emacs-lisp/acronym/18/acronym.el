;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (cl-loop for st = t then (memq chr '(?  ?_ ?-))
           for chr across (upcase phrase)
           for idx from 0
           concat (when (and st (eq (char-syntax chr) ?w))
                    (setq st nil)
                    (string chr))))
  
(provide 'acronym)
;;; acronym.el ends here
