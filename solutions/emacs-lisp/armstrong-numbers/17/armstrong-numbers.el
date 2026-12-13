;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (with-temp-buffer
    (insert (number-to-string n))
    (let* ((len (save-excursion
                   (end-of-line)
                   (current-column)))
           (tmp-ring (make-ring len)))
      (goto-char (point-min))
      (while (not (eolp))
        (ring-insert tmp-ring (expt (- (char-after) ?0) len))
        (forward-char 1)
        )
      (= (apply #'+ (ring-elements tmp-ring)) n))))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
