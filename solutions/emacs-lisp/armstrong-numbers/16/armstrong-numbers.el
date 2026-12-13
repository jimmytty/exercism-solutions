;;; armstrong-numbers.el --- armstrong-numbers Exercise (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:
;; Determine whether a number is an Armstrong number.
;; An Armstrong number is a number that is the sum of its own digits
;; each raised to the power of the number of digits.

;;; Code:

(defun armstrong-p (n)
  (with-temp-buffer
      (insert (number-to-string n))
      (goto-char (point-min))
      (let ((len (save-excursion
                   (end-of-line)
                   (current-column))))
        (while (not (eolp))
          (put-text-property (point)
                             (1+ (point))
                             :expt-digit (expt (- (char-after) ?0 ) len))
          (forward-char 1)))
      (= (seq-reduce (lambda (acc lst)
                       (+ acc (plist-get (nth 2 lst) :expt-digit)))
                     (object-intervals (current-buffer))
                     0)
         n)))

(provide 'armstrong-numbers)
;;; armstrong-numbers.el ends here
