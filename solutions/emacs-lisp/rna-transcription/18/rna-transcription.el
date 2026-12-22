;;; rna-transcription.el -- RNA Transcription (exercism)

;;; Commentary:
;; Receives a strand of DNA and transcribes it to RNA by substituting
;; each complementary nucleotide

;;; Code:

(defun to-rna (strand)
  (with-temp-buffer
    (insert strand)
    (goto-char (point-min))
    (let ((tmp-ring (make-ring (length strand))))
      (while (not (eobp))
        (let* ((char (char-after))
               (rna (pcase char
                      (?G ?C)
                      (?C ?G)
                      (?T ?A)
                      (?A ?U))))
          (ring-insert tmp-ring rna))
        (forward-char))
      (concat (reverse (ring-elements tmp-ring))))))

(provide 'rna-transcription)
;;; rna-transcription.el ends here
