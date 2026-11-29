;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (with-temp-buffer
    (insert phrase)
    (goto-char (point-min))
    (let ((tmp-ring (make-ring ?d)))
      (while (re-search-forward "\\<\\w" nil t)
        (when (or (not (char-before (1- (point))))
                  (not (eq (char-before (1- (point))) 39)))
          (ring-insert tmp-ring (char-before))))
      (upcase (concat (reverse (ring-elements tmp-ring)))))))

(provide 'acronym)
;;; acronym.el ends here
