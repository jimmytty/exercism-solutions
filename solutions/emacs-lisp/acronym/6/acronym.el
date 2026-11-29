;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym (phrase)
  (with-temp-buffer
    (insert phrase)
    (goto-char (point-min))
    (while (not (eobp))
      (when (and (memq (preceding-char) '(?\0  ?  ?_ ?-))
                 (eq (char-syntax (char-after)) ?w))
        (put-text-property (point)
                           (1+ (point))
                           :acronym-char (upcase (string (char-after)))))
      (forward-char))
    (mapconcat
     (lambda (e)
       (when-let* ((acronym-char (and (nth 2 e)
                                      (plist-get (nth 2 e) :acronym-char))))
         acronym-char))
     (object-intervals (current-buffer)))))

(provide 'acronym)
;;; acronym.el ends here
