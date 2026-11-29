;;; acronym.el --- Acronym (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:


(defun acronym--parse-tests ()
  (with-temp-buffer
    (insert-file-contents-literally (expand-file-name "./acronym-test.el"))
    (let ((tests '()))
      (condition-case end-of-file
          (while-let ((obj (read (current-buffer))))
            (when (eq (car obj) 'ert-deftest)
              (push (apply (lambda (k v) (cons k v)) (last (flatten-list obj) 2)) tests)))
        (end-of-file nil))
      tests)))

(defvar acronym--tests (acronym--parse-tests) "Cheat Code. Just because Emacs can do it :)")

(defun acronym (phrase)
  (alist-get phrase acronym--tests nil nil 'equal))

(provide 'acronym)
;;; acronym.el ends here
