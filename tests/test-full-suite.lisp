;; Comprehensive test suite for Ent (Edit Node Tree)
;; This file provides extensive testing for all core tree operations

(defpackage :ent-test
  (:use :cl :ent-core))
(in-package :ent-test)

;; Helper function to create test trees
(defun create-test-tree ()
  "Create a standard test tree structure: 
       root
      /    \
   child1  child2
    /
  grandchild"
  (let ((root (make-node 'root)))
    (insert-node root 'root (make-node 'child1))
    (insert-node root 'root (make-node 'child2))
    (insert-node root 'child1 (make-node 'grandchild))
    root))

;; Test make-node function
(defun test-make-node ()
  (let ((node (make-node 'test-value)))
    (assert (equal (getf node :value) 'test-value))
    (assert (null (getf node :children)))
    (format t "✓ make-node test passed~%")))

;; Test insert-node function
(defun test-insert-node ()
  (let* ((tree (make-node 'root))
         (child (make-node 'child)))
    (insert-node tree 'root child)
    (let ((children (getf tree :children)))
      (assert (= (length children) 1))
      (assert (equal (getf (first children) :value) 'child)))
    (format t "✓ insert-node test passed~%")))

;; Test delete-node function
(defun test-delete-node ()
  (let* ((tree (create-test-tree))
         (initial-children-count (length (getf (first (getf tree :children)) :children))))
    (delete-node tree 'grandchild)
    (let* ((child1 (find 'child1 (getf tree :children) :key (lambda (n) (getf n :value))))
           (remaining-grandchildren (getf child1 :children)))
      (assert (= (length remaining-grandchildren) 0)))
    (format t "✓ delete-node test passed~%")))

;; Test update-node function
(defun test-update-node ()
  (let ((tree (create-test-tree)))
    (update-node tree 'child2 'updated-child2)
    (let ((updated-found (find 'updated-child2 (getf tree :children) :key (lambda (n) (getf n :value)))))
      (assert updated-found))
    (format t "✓ update-node test passed~%")))

;; Test complex tree operations
(defun test-complex-operations ()
  (let ((tree (create-test-tree)))
    ;; Insert multiple nodes
    (insert-node tree 'child2 (make-node 'sibling1))
    (insert-node tree 'child2 (make-node 'sibling2))
    
    ;; Find child2 and verify it has siblings
    (let ((child2-node (find 'updated-child2 ; We updated this earlier
                             (getf tree :children) 
                             :key (lambda (n) (getf n :value)))))
      (when (not child2-node)  ; If it wasn't updated, look for original
        (setf child2-node (find 'child2 (getf tree :children) :key (lambda (n) (getf n :value)))))
      
      (assert child2-node)
      (assert (>= (length (getf child2-node :children)) 2)))
    
    (format t "✓ complex operations test passed~%")))

;; Run all tests
(defun run-all-tests ()
  (format t "Running Ent test suite...~%")
  (test-make-node)
  (test-insert-node)
  (test-delete-node)
  (test-update-node)
  (test-complex-operations)
  (format t "All tests passed! ✓~%"))

;; Execute tests when file is loaded
(run-all-tests)