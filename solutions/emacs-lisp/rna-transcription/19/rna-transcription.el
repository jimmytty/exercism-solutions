;;; rna-transcription.el -- RNA Transcription (exercism)

;;; Commentary:
;; Receives a strand of DNA and transcribes it to RNA by substituting
;; each complementary nucleotide

;;; Code:

(defun to-rna (strand)
  (with-temp-buffer
    (insert strand)
    (goto-char (point-min))
    (while (not (eobp))
      (let* ((char (char-after))
             (rna (pcase char
                    (?G ?C)
                    (?C ?G)
                    (?T ?A)
                    (?A ?U))))
        (put-text-property (point) (1+ (point)) :rna-char rna))
      (forward-char))
    (mapconcat
     (lambda (text-property)
       (char-to-string (plist-get (nth 2 text-property) :rna-char)))
     (object-intervals (current-buffer)))))

(provide 'rna-transcription)
;;; rna-transcription.el ends here
