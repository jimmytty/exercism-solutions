;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:



(defun acronym (phrase)
  (with-temp-buffer
    (let* ((words (string-split phrase "[ _-]+"))
           (col-width (make-list (length words) "<1>")))
      (insert "#+STARTUP: shrink\n")
      (insert (format "| %s |\n" (string-join col-width " | ")))
      (insert (format "| %s |" (string-join words " | "))))
    (org-mode)
    (goto-line 3)
    (let ((chars '()))
      (while (not (eolp))
        (when (and (not (overlays-at (point))) (not (eq (char-after) ?|)))
          (push (char-after) chars))
        (forward-char))
      (upcase (concat (reverse chars))))))

(provide 'acronym)
;;; acronym.el ends here
