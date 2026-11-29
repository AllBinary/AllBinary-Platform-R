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
# package org.allbinary.graphics

ResizableEmptyListener.jclass <- JR.newClass("ResizableEmptyListener", function() JObject.jclass, function() list(ResizableListenerInterface.jclass),
    list(), FALSE)
ResizableEmptyListener.jclinitDone <- FALSE
ResizableEmptyListener.jclinit <- function() {
    if (!ResizableEmptyListener.jclinitDone) {
        ResizableEmptyListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResizableEmptyListener.jfields <- function(this) {
    invisible(NULL)
}
ResizableEmptyListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ResizableEmptyListener.jfields(this)
    invisible(this)
}
ResizableEmptyListener.jnew_0 <- function() { this <- JR.newObject(ResizableEmptyListener.jclass); ResizableEmptyListener.jinit_0(this); this }

ResizableEmptyListener.jvm_onResizable_1 <- function(this, isResizable) {
}
JR.defineMethod(ResizableEmptyListener.jclass, "jm_onResizable_1", ResizableEmptyListener.jvm_onResizable_1)



