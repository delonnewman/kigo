(defpackage :kigo
  (:use :cl)
  (:export #:puts #:gets))

(in-package :kigo)

(defparameter *rb-topic-variable* nil
  "Ruby's $_ variable")

(defparameter *rb-line-separator* #\Newline
  "Ruby's $/ variable")

(defun puts (object)
  "Equivalent to
```ruby
$stdout.puts
```'"
  (princ
   (if (and (stringp object)
            (char= #\Newline (last-elem object)))
       object
       (concatenate 'string object (string #\Newline)))
   *standard-output*)
  nil)

(defun last-elem (array)
  (aref array (1- (array-total-size array))))

(defun gets (&optional (sep *rb-line-separator*))
  "gets(sep=$/ [, getline_args]) → string or nil
gets(limit [, getline_args]) → string or nil
gets(sep, limit [, getline_args]) → string or nil

Returns (and assigns to $_) the next line from the list of files in ARGV (or $*),
or from standard input if no files are present on the command line. Returns nil
at end of file. The optional argument specifies the record separator. The
separator is included with the contents of each record. A separator of nil reads
the entire contents, and a zero-length separator reads the input one paragraph at
a time, where paragraphs are divided by two consecutive newlines. If the first
argument is an integer, or optional second argument is given, the returning
string would not be longer than the given value in bytes. If multiple filenames
are present in ARGV, gets(nil) will read the contents one file at a time."
  (setf *rb-topic-variable* (read-until sep)))

(defun read-until (sep &optional (stream *standard-input*))
  (with-output-to-string (result)
    (loop for char = (read-char stream NIL 'kigo.gets/end)
          do (cond ((eq char 'kigo.gets/end) (return))
                   ((null char) (sleep 0.01))
                   ((char= char sep) (return))
                   (T (write-char char result))))))
