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

ABStack.jclass <- JR.newClass("ABStack", function() Stack.jclass, function() list(),
    list(), FALSE)
ABStack.jclinitDone <- FALSE
ABStack.jclinit <- function() {
    if (!ABStack.jclinitDone) {
        ABStack.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABStack.jfields <- function(this) {
    invisible(NULL)
}
ABStack.jinit_0 <- function(this) {
    Stack.jinit_0(this)
    ABStack.jfields(this)
    invisible(this)
}
ABStack.jnew_0 <- function() { this <- JR.newObject(ABStack.jclass); ABStack.jinit_0(this); this }

ABStack.jvm_push_1 <- function(this, item) {
        return(JR.sendSuper(ABStack.jclass, this, "jm_push_1", item))
}
JR.defineMethod(ABStack.jclass, "jm_push_1", ABStack.jvm_push_1)

ABStack.jvm_pop_0 <- function(this) {
        return(JR.sendSuper(ABStack.jclass, this, "jm_pop_0"))
}
JR.defineMethod(ABStack.jclass, "jm_pop_0", ABStack.jvm_pop_0)

ABStack.jvm_peek_0 <- function(this) {
        return(JR.sendSuper(ABStack.jclass, this, "jm_peek_0"))
}
JR.defineMethod(ABStack.jclass, "jm_peek_0", ABStack.jvm_peek_0)

ABStack.jvm_empty_0 <- function(this) {
        return(JR.sendSuper(ABStack.jclass, this, "jm_empty_0"))
}
JR.defineMethod(ABStack.jclass, "jm_empty_0", ABStack.jvm_empty_0)

ABStack.jvm_search_1 <- function(this, obj) {
        return(JR.sendSuper(ABStack.jclass, this, "jm_search_1", obj))
}
JR.defineMethod(ABStack.jclass, "jm_search_1", ABStack.jvm_search_1)

ABStack.jvm_removeElement_1 <- function(this, obj) {
        return(JR.sendSuper(ABStack.jclass, this, "jm_removeElement_1", obj))
}
JR.defineMethod(ABStack.jclass, "jm_removeElement_1", ABStack.jvm_removeElement_1)



