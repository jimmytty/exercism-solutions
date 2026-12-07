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
      (goto-char (point-min))
      (while (not (eobp))
        (let ((line (string-trim-right (thing-at-point 'line t) "\n")))
          (string-match "^;; - \\(\\w+\\) (\\([0-9]+\\))$" line)
          (push (list (string-to-number (match-string 2 line)) (match-string 1 line)) items))
        (forward-line 1)))
    (reverse items)))

(defvar allergies--list (allergies--list-parser) "The list of items that were tested")

(defun allergen-list (score)
  (let* ((max-value (apply #'+ 1 (mapcar #'car allergies--list)))
         (my-score (% score max-value))
         (lst '()))
    (dolist (cell (sort allergies--list :reverse t) lst)
      (let* ((value (car cell))
             (item (cadr cell))
             (remainder (/ my-score value)))
        (when (= remainder 1)
          (push item lst))
        (when (>= my-score value)
          (decf my-score value))))))

(defun allergic-to-p (score allergen)
  (mapcan (lambda (arg)
            (when (string= arg allergen) (list t)))
          (allergen-list score)))

(provide 'allergies)
;;; allergies.el ends here
