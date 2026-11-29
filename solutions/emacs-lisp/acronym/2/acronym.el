;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (with-temp-buffer
    (let ((tmp-syntbl (copy-syntax-table)))
      (modify-syntax-entry ?' "w" tmp-syntbl)
      (with-syntax-table tmp-syntbl
        (modify-syntax-entry ?' "w")
        (insert " ")
        (insert phrase)
        (goto-char (point-min))
        (cl-loop until (eobp) do
                 (forward-to-word)
                 concat (or
                         (and (char-after) (upcase (string (char-after))))
                         ""))))))

(provide 'acronym)
;;; acronym.el ends here
