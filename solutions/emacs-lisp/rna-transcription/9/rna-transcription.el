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
      (while (not (eobp))
        (when (eq (char-syntax (char-after)) ?w)
          (push (char-after) nucleotides))
        (forward-char)))
    (reverse nucleotides)))

(defvar rna-transcription--nucleotides (rna-transcription--nucleotides-parser) "Complement list.")

(defun to-rna (strand)
  (seq-reduce
   (lambda (acc char)
     (seq-concatenate
      #'string acc
      (list (plist-get rna-transcription--nucleotides char))))
   strand
   ""))

(provide 'rna-transcription)
;;; rna-transcription.el ends here
