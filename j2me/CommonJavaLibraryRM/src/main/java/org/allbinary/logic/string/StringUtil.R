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
# package org.allbinary.logic.string

StringUtil.jclass <- JR.newClass("StringUtil", function() JObject.jclass, function() list(),
    list(INIT_STRING = NULL, NULL_STRING = NULL, EMPTY_STRING = NULL, ONE_EMPTY_STRING_ARRAY = NULL, ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = NULL, stringArray = NULL), FALSE)
StringUtil.jcell_instance <- NULL
StringUtil.jclinitDone <- FALSE
StringUtil.jclinit <- function() {
    if (!StringUtil.jclinitDone) {
        StringUtil.jclinitDone <<- TRUE
        StringUtil.jcell_instance <<- StringUtil.jnew_0()
    }
    invisible(NULL)
}
StringUtil.jstatic_instance <- function() { StringUtil.jclinit(); StringUtil.jcell_instance }
StringUtil.jsetstatic_instance <- function(jvalue) { StringUtil.jclinit(); StringUtil.jcell_instance <<- jvalue; invisible(jvalue) }

StringUtil.jfields <- function(this) {
    this$INIT_STRING <- ""
    this$NULL_STRING <- "null"
    this$EMPTY_STRING <- ""
    this$ONE_EMPTY_STRING_ARRAY <- JR.arrayOf(list(), this$EMPTY_STRING)
    this$ONE_EMPTY_STRING_ARRAY_OF_ARRAYS <- JR.newArray(NULL, 0, 0)
    this$stringArray <- JR.newArray(NULL, 0)
    invisible(NULL)
}

StringUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StringUtil.jfields(this)
    invisible(this)
}
StringUtil.jnew_0 <- function() { this <- JR.newObject(StringUtil.jclass); StringUtil.jinit_0(this); this }

StringUtil.jm_getInstance_0 <- function() {
        return(StringUtil.jstatic_instance())
}

StringUtil.jvm_getNonNull_1 <- function(this, string) {
        return(string)
}
JR.defineMethod(StringUtil.jclass, "jm_getNonNull_1", StringUtil.jvm_getNonNull_1)

StringUtil.jvm_getArrayInstance_0 <- function(this) {
        return(this$stringArray)
}
JR.defineMethod(StringUtil.jclass, "jm_getArrayInstance_0", StringUtil.jvm_getArrayInstance_0)

StringUtil.jvm_count_2 <- function(this, string, aChar) {
        count <- 0
        size <- JR.length(string)
        {
            index <- 0
            while (index < size) {
            if (JR.same(JR.charAt(string, index), aChar)) {
                count <- JR.i32(count + 1)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(count)
}
JR.defineMethod(StringUtil.jclass, "jm_count_2", StringUtil.jvm_count_2)

StringUtil.jvm_toString_1 <- function(this, anyType) {
        if (!is.null(anyType)) {
            return(JR.toString(anyType))
        } else {
            return(this$NULL_STRING)
        }
}
JR.defineMethod(StringUtil.jclass, "jm_toString_1", StringUtil.jvm_toString_1)



