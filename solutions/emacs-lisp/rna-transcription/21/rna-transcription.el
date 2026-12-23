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
  (with-temp-buffer
    (insert-file-contents (or load-file-name (buffer-file-name)))
    (let ((regexp (rx (seq ";;; DNA -> RNA"
                           (one-or-more (any ?\n blank))
                           (group (+? anything))
                           (one-or-more (any ?\n blank))
                           ";;; Code:"))))
      (when (re-search-forward regexp)
        (narrow-to-region (match-beginning 1) (match-end 1))))
    (buffer-substring-no-properties (point-min) (point-max))))

(defvar rna-transcription--nucleotides (rna-transcription--nucleotides-parser) "Complement list.")

(defun to-rna (strand)
  (with-temp-buffer
    (insert rna-transcription--nucleotides)
    (goto-char (point-min))
    (save-excursion
      (while (re-search-forward "[^A-Z\n]+" nil t)
        (replace-match "|")))
    (insert "#+TBLNAME: nucleotides\n")
    (goto-char (point-max))
    (insert "\n\n")
    (save-excursion (insert strand))
    (save-excursion
      (while (re-search-forward "[A-Z]" nil t)
        (replace-match "|\\&|||\n"))
      (insert "|||\n"))
    (goto-char (point-max))
    (save-excursion
      (insert "#+TBLFM: ")
      (insert (concat "@<$2..@-1$2 = "
                      "'(org-lookup-first $1 "
                      "'(remote(nucleotides,@<$1..@>$1)) "
                      "'(remote(nucleotides,@<$2..@>$2)))"))
      (insert " :: ")
      (insert (concat "@<$3..@-1$3 = "
                      "'(if (string= $2 \"nil\") nil (string-to-char $2))"))
      (insert " :: ")
      (insert " @>$1 = '(concat '(@<$3..@-1$3));LN"))
    (org-mode)
    (org-ctrl-c-ctrl-c)
    (org-mode)
    (let ((rna (caar (last (org-table-to-lisp)))))
      (when (string= rna "#ERROR") (error ""))
      rna)))

(provide 'rna-transcription)
;;; rna-transcription.el ends here
