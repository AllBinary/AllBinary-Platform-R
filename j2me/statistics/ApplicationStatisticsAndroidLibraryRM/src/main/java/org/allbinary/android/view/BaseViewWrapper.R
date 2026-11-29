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
# package org.allbinary.android.view

BaseViewWrapper.jclass <- JR.newClass("BaseViewWrapper", function() JObject.jclass, function() list(),
    list(), FALSE)
BaseViewWrapper.jcell_NULL_VIEW_WRAPPER <- NULL
BaseViewWrapper.jclinitDone <- FALSE
BaseViewWrapper.jclinit <- function() {
    if (!BaseViewWrapper.jclinitDone) {
        BaseViewWrapper.jclinitDone <<- TRUE
        BaseViewWrapper.jcell_NULL_VIEW_WRAPPER <<- BaseViewWrapper.jnew_0()
    }
    invisible(NULL)
}
BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER <- function() { BaseViewWrapper.jclinit(); BaseViewWrapper.jcell_NULL_VIEW_WRAPPER }
BaseViewWrapper.jsetstatic_NULL_VIEW_WRAPPER <- function(jvalue) { BaseViewWrapper.jclinit(); BaseViewWrapper.jcell_NULL_VIEW_WRAPPER <<- jvalue; invisible(jvalue) }

BaseViewWrapper.jfields <- function(this) {
    invisible(NULL)
}
BaseViewWrapper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseViewWrapper.jfields(this)
    invisible(this)
}
BaseViewWrapper.jnew_0 <- function() { this <- JR.newObject(BaseViewWrapper.jclass); BaseViewWrapper.jinit_0(this); this }

BaseViewWrapper.jvm_invalidate_0 <- function(this) {
}
JR.defineMethod(BaseViewWrapper.jclass, "jm_invalidate_0", BaseViewWrapper.jvm_invalidate_0)

BaseViewWrapper.jvm_postInvalidate_0 <- function(this) {
}
JR.defineMethod(BaseViewWrapper.jclass, "jm_postInvalidate_0", BaseViewWrapper.jvm_postInvalidate_0)



