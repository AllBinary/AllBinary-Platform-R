# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic

#ActualPlatform
NullUtil.jclass <- JR.newClass("NullUtil", function() JObject.jclass, function() list(),
    list(NULL_OBJECT = NULL, NULL_CLASS = NULL, NULL_OBJECT_ARRAY = NULL, NULL_CHAR_ARRAY = NULL, NULL_BYTE_ARRAY = NULL, NULL_SHORT_ARRAY_ARRAY = NULL, NULL_INT_ARRAY = NULL, NULL_INT_ARRAY_ARRAY = NULL, NULL_INT_ARRAY_ARRAY_ARRAY = NULL, NULL_FLOAT_ARRAY = NULL), FALSE)
NullUtil.jcell_instance <- NULL
NullUtil.jclinitDone <- FALSE
NullUtil.jclinit <- function() {
    if (!NullUtil.jclinitDone) {
        NullUtil.jclinitDone <<- TRUE
        NullUtil.jcell_instance <<- NullUtil.jnew_0()
    }
    invisible(NULL)
}
NullUtil.jstatic_instance <- function() { NullUtil.jclinit(); NullUtil.jcell_instance }
NullUtil.jsetstatic_instance <- function(jvalue) { NullUtil.jclinit(); NullUtil.jcell_instance <<- jvalue; invisible(jvalue) }

NullUtil.jfields <- function(this) {
    this$NULL_OBJECT <- JObject.jnew_0()
    this$NULL_CLASS <- JR.className(this$NULL_OBJECT)
    this$NULL_OBJECT_ARRAY <- JR.newArray(NULL, 0)
    this$NULL_CHAR_ARRAY <- JR.newArray(0, 0)
    this$NULL_BYTE_ARRAY <- JR.newArray(0, 0)
    this$NULL_SHORT_ARRAY_ARRAY <- JR.newArray(0, 0, 0)
    this$NULL_INT_ARRAY <- JR.newArray(0, 0)
    this$NULL_INT_ARRAY_ARRAY <- JR.newArray(0, 0, 0)
    this$NULL_INT_ARRAY_ARRAY_ARRAY <- JR.newArray(0, 0, 0, 0)
    this$NULL_FLOAT_ARRAY <- JR.newArray(0, 0)
    invisible(NULL)
}
NullUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullUtil.jfields(this)
    invisible(this)
}
NullUtil.jnew_0 <- function() { this <- JR.newObject(NullUtil.jclass); NullUtil.jinit_0(this); this }

NullUtil.jm_getInstance_0 <- function() {
        return(NullUtil.jstatic_instance())
}



