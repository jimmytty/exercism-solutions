;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (let ((string phrase)
        (regexp (rx (seq (group bow (syntax word))
                         (opt (group (or
                                      (seq (*? nonl) (any " -") (*? nonl) bow)
                                      (seq (zero-or-more nonl) eol)))))))
        (rep (lambda (str) (upcase (match-string 1 str)))))
    (replace-regexp-in-string regexp rep string)))

(provide 'acronym)
;;; acronym.el ends here
