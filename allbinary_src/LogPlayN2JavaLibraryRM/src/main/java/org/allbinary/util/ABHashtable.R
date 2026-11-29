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

ABHashtable.jclass <- JR.newClass("ABHashtable", function() Hashtable.jclass, function() list(),
    list(), FALSE)
ABHashtable.jclinitDone <- FALSE
ABHashtable.jclinit <- function() {
    if (!ABHashtable.jclinitDone) {
        ABHashtable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABHashtable.jfields <- function(this) {
    invisible(NULL)
}

ABHashtable.jinit_0 <- function(this) {
        Hashtable.jinit_0(this)
        ABHashtable.jfields(this)
    invisible(this)
}
ABHashtable.jnew_0 <- function() { this <- JR.newObject(ABHashtable.jclass); ABHashtable.jinit_0(this); this }

ABHashtable.jvm_size_0 <- function(this) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_size_0"))
}
JR.defineMethod(ABHashtable.jclass, "jm_size_0", ABHashtable.jvm_size_0)

ABHashtable.jvm_isEmpty_0 <- function(this) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_isEmpty_0"))
}
JR.defineMethod(ABHashtable.jclass, "jm_isEmpty_0", ABHashtable.jvm_isEmpty_0)

ABHashtable.jvm_elements_0 <- function(this) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_elements_0"))
}
JR.defineMethod(ABHashtable.jclass, "jm_elements_0", ABHashtable.jvm_elements_0)

ABHashtable.jvm_contains_1 <- function(this, value) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_contains_1", value))
}
JR.defineMethod(ABHashtable.jclass, "jm_contains_1", ABHashtable.jvm_contains_1)

ABHashtable.jvm_containsValue_1 <- function(this, value) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_containsValue_1", value))
}
JR.defineMethod(ABHashtable.jclass, "jm_containsValue_1", ABHashtable.jvm_containsValue_1)

ABHashtable.jvm_containsKey_1 <- function(this, key) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_containsKey_1", key))
}
JR.defineMethod(ABHashtable.jclass, "jm_containsKey_1", ABHashtable.jvm_containsKey_1)

ABHashtable.jvm_get_1 <- function(this, key) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_get_1", key))
}
JR.defineMethod(ABHashtable.jclass, "jm_get_1", ABHashtable.jvm_get_1)

ABHashtable.jvm_clear_0 <- function(this) {
        JR.sendSuper(ABHashtable.jclass, this, "jm_clear_0")
}
JR.defineMethod(ABHashtable.jclass, "jm_clear_0", ABHashtable.jvm_clear_0)

ABHashtable.jvm_clone_0 <- function(this) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_clone_0"))
}
JR.defineMethod(ABHashtable.jclass, "jm_clone_0", ABHashtable.jvm_clone_0)

ABHashtable.jvm_toString_0 <- function(this) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_toString_0"))
}
JR.defineMethod(ABHashtable.jclass, "jm_toString_0", ABHashtable.jvm_toString_0)

ABHashtable.jvm_equals_1 <- function(this, obj) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_equals_1", obj))
}
JR.defineMethod(ABHashtable.jclass, "jm_equals_1", ABHashtable.jvm_equals_1)

ABHashtable.jvm_hashCode_0 <- function(this) {
        return(JR.sendSuper(ABHashtable.jclass, this, "jm_hashCode_0"))
}
JR.defineMethod(ABHashtable.jclass, "jm_hashCode_0", ABHashtable.jvm_hashCode_0)



