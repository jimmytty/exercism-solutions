;;; allergies.el --- Allergies Exercise (exercism)  -*- lexical-binding: t; -*-
;;; Commentary:

;;; Code:


(defvar allergies--list
  '((  1 . (?🥚 . "eggs"        ))
    (  2 . (?🥜 . "peanuts"     ))
    (  4 . (?🦐 . "shellfish"   ))
    (  8 . (?🍓 . "strawberries"))
    ( 16 . (?🍅 . "tomatoes"    ))
    ( 32 . (?🍫 . "chocolate"   ))
    ( 64 . (?🌼 . "pollen"      ))
    (128 . (?🐈 . "cats"        )))
  "The list of items that were tested")

(defun allergen-list (score)
  (let ((main-buff (get-buffer-create "*Exercism*"))
        (aux-buff (get-buffer-create "*Exercism Auxiliary*"))
        (kbd-keys "C-c i"))
    (with-current-buffer aux-buff (erase-buffer))
    (with-current-buffer main-buff
      (erase-buffer)
      (remove-overlays)
      (save-excursion (insert (number-to-string score) "\n"))
      (use-local-map (make-composed-keymap nil (current-local-map)))
      (local-set-key
       (kbd kbd-keys)
       (lambda ()
         (interactive)
         (when-let* ((num (thing-at-point 'number t)))
           (with-current-buffer aux-buff
             (mapc
              (lambda (cell)
                (let ((bit (car cell))
                      (char (cadr cell))
                      (name (cddr cell)))
                  (when (/= 0 (logand num bit))
                    (insert (format "%c\t% 3d\t%s\n" char bit name)))))
              allergies--list)))))
      (display-buffer-in-side-window
       aux-buff
       '((side . right)
         (window-width . 0.5))))
    (switch-to-buffer main-buff)
    (execute-kbd-macro (kbd kbd-keys))
    (remove
     ""
     (split-string 
      (replace-regexp-in-string
       "^.*\t" ""
       (with-current-buffer aux-buff
         (buffer-substring-no-properties (point-min) (point-max))))
      "\n"))))

(defun allergic-to-p (score allergen)
  (member allergen (allergen-list score)))

(provide 'allergies)
;;; allergies.el ends here
