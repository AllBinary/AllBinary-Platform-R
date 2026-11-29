# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.util

ABVector.jclass <- JR.newClass("ABVector", function() Vector.jclass, function() list(),
    list(), FALSE)
ABVector.jclinitDone <- FALSE
ABVector.jclinit <- function() {
    if (!ABVector.jclinitDone) {
        ABVector.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABVector.jfields <- function(this) {
    invisible(NULL)
}
ABVector.jinit_0 <- function(this) {
    Vector.jinit_0(this)
    ABVector.jfields(this)
    invisible(this)
}
ABVector.jnew_0 <- function() { this <- JR.newObject(ABVector.jclass); ABVector.jinit_0(this); this }

ABVector.jvm_ensureCapacity_1 <- function(this, minCapacity) {
        JR.sendSuper(ABVector.jclass, this, "jm_ensureCapacity_1", minCapacity)
}
JR.defineMethod(ABVector.jclass, "jm_ensureCapacity_1", ABVector.jvm_ensureCapacity_1)

ABVector.jvm_capacity_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_capacity_0"))
}
JR.defineMethod(ABVector.jclass, "jm_capacity_0", ABVector.jvm_capacity_0)

ABVector.jvm_size_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_size_0"))
}
JR.defineMethod(ABVector.jclass, "jm_size_0", ABVector.jvm_size_0)

ABVector.jvm_isEmpty_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_isEmpty_0"))
}
JR.defineMethod(ABVector.jclass, "jm_isEmpty_0", ABVector.jvm_isEmpty_0)

ABVector.jvm_contains_1 <- function(this, obj) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_contains_1", obj))
}
JR.defineMethod(ABVector.jclass, "jm_contains_1", ABVector.jvm_contains_1)

ABVector.jvm_indexOf_1 <- function(this, obj) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_indexOf_1", obj))
}
JR.defineMethod(ABVector.jclass, "jm_indexOf_1", ABVector.jvm_indexOf_1)

ABVector.jvm_lastIndexOf_1 <- function(this, obj) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_lastIndexOf_1", obj))
}
JR.defineMethod(ABVector.jclass, "jm_lastIndexOf_1", ABVector.jvm_lastIndexOf_1)

ABVector.jvm_elementAt_1 <- function(this, index) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_elementAt_1", index))
}
JR.defineMethod(ABVector.jclass, "jm_elementAt_1", ABVector.jvm_elementAt_1)

ABVector.jvm_firstElement_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_firstElement_0"))
}
JR.defineMethod(ABVector.jclass, "jm_firstElement_0", ABVector.jvm_firstElement_0)

ABVector.jvm_lastElement_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_lastElement_0"))
}
JR.defineMethod(ABVector.jclass, "jm_lastElement_0", ABVector.jvm_lastElement_0)

ABVector.jvm_setElementAt_2 <- function(this, obj, index) {
        JR.sendSuper(ABVector.jclass, this, "jm_setElementAt_2", obj, index)
}
JR.defineMethod(ABVector.jclass, "jm_setElementAt_2", ABVector.jvm_setElementAt_2)

ABVector.jvm_removeElementAt_1 <- function(this, index) {
        JR.sendSuper(ABVector.jclass, this, "jm_removeElementAt_1", index)
}
JR.defineMethod(ABVector.jclass, "jm_removeElementAt_1", ABVector.jvm_removeElementAt_1)

ABVector.jvm_addElement_1 <- function(this, obj) {
        JR.sendSuper(ABVector.jclass, this, "jm_addElement_1", obj)
}
JR.defineMethod(ABVector.jclass, "jm_addElement_1", ABVector.jvm_addElement_1)

ABVector.jvm_insertElementAt_2 <- function(this, obj, index) {
        JR.sendSuper(ABVector.jclass, this, "jm_insertElementAt_2", obj, index)
}
JR.defineMethod(ABVector.jclass, "jm_insertElementAt_2", ABVector.jvm_insertElementAt_2)

ABVector.jvm_removeElement_1 <- function(this, obj) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_removeElement_1", obj))
}
JR.defineMethod(ABVector.jclass, "jm_removeElement_1", ABVector.jvm_removeElement_1)

ABVector.jvm_removeAllElements_0 <- function(this) {
        JR.sendSuper(ABVector.jclass, this, "jm_removeAllElements_0")
}
JR.defineMethod(ABVector.jclass, "jm_removeAllElements_0", ABVector.jvm_removeAllElements_0)

ABVector.jvm_clone_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_clone_0"))
}
JR.defineMethod(ABVector.jclass, "jm_clone_0", ABVector.jvm_clone_0)

ABVector.jvm_toArray_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_toArray_0"))
}
JR.defineMethod(ABVector.jclass, "jm_toArray_0", ABVector.jvm_toArray_0)

ABVector.jvm_set_2 <- function(this, index, element) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_set_2", index, element))
}
JR.defineMethod(ABVector.jclass, "jm_set_2", ABVector.jvm_set_2)

ABVector.jvm_add_1 <- function(this, element) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_add_1", element))
}
JR.defineMethod(ABVector.jclass, "jm_add_1", ABVector.jvm_add_1)

ABVector.jvm_remove_1 <- function(this, jp1) {
}
JR.defineMethod(ABVector.jclass, "jm_remove_1", ABVector.jvm_remove_1)

ABVector.jvm_add_2 <- function(this, index, element) {
        JR.sendSuper(ABVector.jclass, this, "jm_add_2", index, element)
}
JR.defineMethod(ABVector.jclass, "jm_add_2", ABVector.jvm_add_2)

ABVector.jvm_clear_0 <- function(this) {
        JR.sendSuper(ABVector.jclass, this, "jm_clear_0")
}
JR.defineMethod(ABVector.jclass, "jm_clear_0", ABVector.jvm_clear_0)

ABVector.jvm_equals_1 <- function(this, obj) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_equals_1", obj))
}
JR.defineMethod(ABVector.jclass, "jm_equals_1", ABVector.jvm_equals_1)

ABVector.jvm_hashCode_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_hashCode_0"))
}
JR.defineMethod(ABVector.jclass, "jm_hashCode_0", ABVector.jvm_hashCode_0)

ABVector.jvm_toString_0 <- function(this) {
        return(JR.sendSuper(ABVector.jclass, this, "jm_toString_0"))
}
JR.defineMethod(ABVector.jclass, "jm_toString_0", ABVector.jvm_toString_0)

ABVector.jvm_removeRange_2 <- function(this, fromIndex, toIndex) {
        JR.sendSuper(ABVector.jclass, this, "jm_removeRange_2", fromIndex, toIndex)
}
JR.defineMethod(ABVector.jclass, "jm_removeRange_2", ABVector.jvm_removeRange_2)



