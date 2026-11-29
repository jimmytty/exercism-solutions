;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (with-temp-buffer
    (insert phrase)
    (let ((re-contraction (rx (seq not-word-boundary
                                   (one-or-more (syntax word))
                                   "'" (any "a-z") eow)))
          (re-non-inital (rx (seq eow (*? nonl) bow))))
      (goto-char (point-min))
      (while (re-search-forward re-contraction nil t)
        (replace-match ""))
      (goto-char (point-min))
      (while (re-search-forward re-non-inital nil t)
        (replace-match "\n")))
    (goto-char (point-max))
    (insert "\n")
    (goto-char (point-min))
    (while (not (eobp))
      (forward-char)
      (zap-to-char 1 ?\n))
    (upcase (buffer-string))))

(provide 'acronym)
;;; acronym.el ends here
