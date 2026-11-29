#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.logic.util.queue

BasicQueue.jclass <- JR.newClass("BasicQueue", function() JObject.jclass, function() list(),
    list(queueVector = NULL), FALSE)
BasicQueue.jclinitDone <- FALSE
BasicQueue.jclinit <- function() {
    if (!BasicQueue.jclinitDone) {
        BasicQueue.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicQueue.jfields <- function(this) {
    this$queueVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

BasicQueue.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicQueue.jfields(this)
    invisible(this)
}
BasicQueue.jnew_0 <- function() { this <- JR.newObject(BasicQueue.jclass); BasicQueue.jinit_0(this); this }

BasicQueue.jvm_offer_1 <- function(this, anyType) {
        JR.send(this$queueVector, "jm_add_1", anyType)
        return(TRUE)
}
JR.defineMethod(BasicQueue.jclass, "jm_offer_1", BasicQueue.jvm_offer_1)

BasicQueue.jvm_remove_1 <- function(this, anyType) {
        JR.send(this$queueVector, "jm_remove_1", anyType)
}
JR.defineMethod(BasicQueue.jclass, "jm_remove_1", BasicQueue.jvm_remove_1)

BasicQueue.jvm_removeLast_0 <- function(this) {
        anyType <- JR.send(this$queueVector, "jm_get_1", JR.i32(JR.send(this$queueVector, "jm_size_0") - 1))
        JR.send(this$queueVector, "jm_remove_1", anyType)
        return(anyType)
}
JR.defineMethod(BasicQueue.jclass, "jm_removeLast_0", BasicQueue.jvm_removeLast_0)



