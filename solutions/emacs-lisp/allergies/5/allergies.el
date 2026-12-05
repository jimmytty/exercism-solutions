;;; allergies.el --- Allergies Exercise (exercism)  -*- lexical-binding: t; -*-
;;; Commentary:
;; - eggs (1)
;; - peanuts (2)
;; - shellfish (4)
;; - strawberries (8)
;; - tomatoes (16)
;; - chocolate (32)
;; - pollen (64)
;; - cats (128)

;;; Code:


(defun allergies--list-parser ()
  (let ((items '()))
    (with-temp-buffer
      (insert-file-contents load-file-name)
      (let ((regexp (rx (seq ";;; Commentary:"
                             (one-or-more (any ?\n blank))
                             (group (+? anything))
                             (one-or-more (any ?\n blank))
                             ";;; Code:"))))
        (when (re-search-forward regexp)
          (narrow-to-region (match-beginning 1) (match-end 1))))
      (buffer-string))))

(defvar allergies--list (allergies--list-parser) "The list of items that were tested")

(defun allergen-list (score)
  (with-temp-buffer
    (insert allergies--list)
    (goto-char (point-min))
    (replace-regexp "[[:punct:][:blank:]]+" "|")
    (goto-char (point-min))
    (while (not (eobp))
      (end-of-line)
      (insert "|||")
      (forward-line 1))
    (insert "\n")
    (insert "#+tblfm: $3 = remote(score, @1$1)")
    (insert " :: ")
    (insert "$4 = '(apply (lambda (score idx) (logand (ash score (- 0 (1- idx))) 1)) (list $-1 @#));N")
    (insert " :: ")
    (insert "$5=if($-1 == 1, $1, string(\"\"))")
    (insert "\n\n")
    (insert "#+name: score\n")
    (insert (format "| %d |" score))
    (search-backward "#+tblfm:")
    (org-mode)
    (org-ctrl-c-ctrl-c)
    (org-mode)
    (mapcan
     (lambda (row)
       (let ((item (nth 4 row)))
         (when (not (string= item ""))
           (list item))))
     (org-table-to-lisp))))

(defun allergic-to-p (score allergen)
  (let ((lst (allergen-list score)))
    (catch 'found
      (while lst
        (when (string= allergen (pop lst))
          (throw 'found t))))))

(provide 'allergies)
;;; allergies.el ends here
