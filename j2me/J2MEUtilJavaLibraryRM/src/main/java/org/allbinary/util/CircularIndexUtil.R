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
# package org.allbinary.util

CircularIndexUtil.jclass <- JR.newClass("CircularIndexUtil", function() JObject.jclass, function() list(),
    list(index = 0, lastIndex = 0, size = 0), FALSE)
CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL <- NULL
CircularIndexUtil.jclinitDone <- FALSE
CircularIndexUtil.jclinit <- function() {
    if (!CircularIndexUtil.jclinitDone) {
        CircularIndexUtil.jclinitDone <<- TRUE
        CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL <<- CircularIndexUtil.jnew_2(0, 0)
    }
    invisible(NULL)
}
CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL <- function() { CircularIndexUtil.jclinit(); CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL }
CircularIndexUtil.jsetstatic_NULL_CIRCULAR_INDEX_UTIL <- function(jvalue) { CircularIndexUtil.jclinit(); CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL <<- jvalue; invisible(jvalue) }

CircularIndexUtil.jfields <- function(this) {
    this$index <- 0
    this$lastIndex <- 0
    this$size <- 0
    invisible(NULL)
}

CircularIndexUtil.jinit_2 <- function(this, index, size) {
    JObject.jinit_0(this)
    CircularIndexUtil.jfields(this)
        JR.send(this, "jm_setSize_1", size)
        JR.send(this, "jm_setIndex_1", index)
    invisible(this)
}
CircularIndexUtil.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CircularIndexUtil.jclass); CircularIndexUtil.jinit_2(this, jp1, jp2); this }

CircularIndexUtil.jvm_next_0 <- function(this) {
        if (this$index >= this$lastIndex) {
            this$index <- 0
        } else {
            this$index <- JR.i32(this$index + 1)
        }
        return(this$index)
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_next_0", CircularIndexUtil.jvm_next_0)

CircularIndexUtil.jvm_previous_0 <- function(this) {
        if (this$index < 1) {
            this$index <- this$lastIndex
        } else {
            this$index <- JR.i32(this$index - 1)
        }
        return(this$index)
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_previous_0", CircularIndexUtil.jvm_previous_0)

CircularIndexUtil.jvm_setIndex_1 <- function(this, index) {
        if (index > this$lastIndex) {
            return(invisible(NULL))
        }
        this$index <- index
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_setIndex_1", CircularIndexUtil.jvm_setIndex_1)

CircularIndexUtil.jvm_getIndex_0 <- function(this) {
        return(this$index)
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_getIndex_0", CircularIndexUtil.jvm_getIndex_0)

CircularIndexUtil.jm_createInstance_1 <- function(max) {
        return(CircularIndexUtil.jnew_2(0, max))
}

CircularIndexUtil.jm_createInstanceAt_2 <- function(index, max) {
        return(CircularIndexUtil.jnew_2(index, max))
}

CircularIndexUtil.jvm_setSize_1 <- function(this, size) {
        this$size <- size
        this$lastIndex <- JR.i32(size - 1)
        this$index <- 0
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_setSize_1", CircularIndexUtil.jvm_setSize_1)

CircularIndexUtil.jvm_getSize_0 <- function(this) {
        return(this$size)
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_getSize_0", CircularIndexUtil.jvm_getSize_0)

CircularIndexUtil.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "INDEX_LABEL")), "jm_appendint_1", this$index), "jm_append_1", "lastIndex: "), "jm_appendint_1", this$lastIndex), "jm_append_1", "size: "), "jm_appendint_1", this$size)))
}
JR.defineMethod(CircularIndexUtil.jclass, "jm_toString_0", CircularIndexUtil.jvm_toString_0)



