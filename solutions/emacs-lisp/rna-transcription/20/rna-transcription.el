;;; rna-transcription.el -- RNA Transcription (exercism)

;;; Commentary:
;; Receives a strand of DNA and transcribes it to RNA by substituting
;; each complementary nucleotide

;;; Code:

(defun to-rna (strand)
  (let ((buff (get-buffer-create "*RNA Transcription*")))
    (with-current-buffer buff
      (remove-overlays)
      (erase-buffer)
      (insert strand)
      (goto-char (point-min))
    (while (not (eobp))
      (let* ((char (char-after))
             (rna (pcase char
                    (?G ?C)
                    (?C ?G)
                    (?T ?A)
                    (?A ?U)))
             (ov (make-overlay (point) (1+ (point)))))
        (overlay-put ov 'rna-char rna))
        (forward-char))
    (mapconcat
     (lambda (ov)
       (string (overlay-get ov 'rna-char)))
     (overlays-in (point-min) (point-max))))))

(provide 'rna-transcription)
;;; rna-transcription.el ends here
