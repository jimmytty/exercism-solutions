;;; rna-transcription.el -- RNA Transcription (exercism)

;;; Commentary:
;; Receives a strand of DNA and transcribes it to RNA by substituting
;; each complementary nucleotide

;;; DNA -> RNA
;; - `G` -> `C`
;; - `C` -> `G`
;; - `T` -> `A`
;; - `A` -> `U`

;;; Code:

(defun rna-transcription--nucleotides-parser ()
  (let (nucleotides)
    (with-temp-buffer
      (insert-file-contents (or load-file-name (buffer-file-name)))
      (let ((regexp (rx (seq ";;; DNA -> RNA"
                             (one-or-more (any ?\n blank))
                             (group (+? anything))
                             (one-or-more (any ?\n blank))
                             ";;; Code:"))))
        (when (re-search-forward regexp)
          (narrow-to-region (match-beginning 1) (match-end 1))))
      (goto-char (point-min))
      (save-excursion
        (while (re-search-forward "[^A-Z]" nil t)
          (replace-match "" t t)))
      (while (not (eobp))
        (push (cons (char-after (point)) (char-after (1+ (point)))) nucleotides)
        (forward-char 2)))
    nucleotides))

(defvar rna-transcription--nucleotides (rna-transcription--nucleotides-parser) "Complement list.")

(defun to-rna (strand)
  (string-join
   (mapcar
    (lambda (char)
      (string
       (cdr 
        (assoc (format "^%c$" char)
               rna-transcription--nucleotides
               (lambda (key re)
                 (string-match-p re (char-to-string key)))))))
    (append strand nil))))

(provide 'rna-transcription)
;;; rna-transcription.el ends here
