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

ViewWrapper.jclass <- JR.newClass("ViewWrapper", function() BaseViewWrapper.jclass, function() list(),
    list(view = NULL), FALSE)
ViewWrapper.jclinitDone <- FALSE
ViewWrapper.jclinit <- function() {
    if (!ViewWrapper.jclinitDone) {
        ViewWrapper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewWrapper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ViewWrapper.jinit_1 <- function(this, view) {
    BaseViewWrapper.jinit_0(this)
    ViewWrapper.jfields(this)
        this$view <- view
    invisible(this)
}
ViewWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(ViewWrapper.jclass); ViewWrapper.jinit_1(this, jp1); this }

ViewWrapper.jvm_invalidate_0 <- function(this) {
        JR.send(this$view, "jm_invalidate_0")
}
JR.defineMethod(ViewWrapper.jclass, "jm_invalidate_0", ViewWrapper.jvm_invalidate_0)

ViewWrapper.jvm_postInvalidate_0 <- function(this) {
        JR.send(this$view, "jm_postInvalidate_0")
}
JR.defineMethod(ViewWrapper.jclass, "jm_postInvalidate_0", ViewWrapper.jvm_postInvalidate_0)



