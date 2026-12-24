;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (let ((buff (get-buffer-create "*Exercism Overlays*"))
        (re (rx (or bol (any " _-")) (group (syntax word)))))
    (with-current-buffer buff
      (erase-buffer)
      (remove-overlays)
      (save-excursion (insert phrase))
      (goto-char (point-min))
      (while (re-search-forward re nil t)
        (let* ((beg (match-beginning 1))
               (end (match-end 1))
               (char (upcase (match-string 1)))
               (ov (make-overlay beg end)))
          (overlay-put ov 'display char)
          (overlay-put ov 'face '(:foreground "magenta"))))
      (mapconcat
       (lambda (ov)
         (overlay-get ov 'display))
       (overlays-in (point-min) (point-max))))))

(provide 'acronym)
;;; acronym.el ends here
