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
# package org.allbinary.layer.event

ScrollMapEvent.jclass <- JR.newClass("ScrollMapEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
ScrollMapEvent.jclinitDone <- FALSE
ScrollMapEvent.jclinit <- function() {
    if (!ScrollMapEvent.jclinitDone) {
        ScrollMapEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ScrollMapEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        ScrollMapEvent.jfields(this)
    invisible(this)
}
ScrollMapEvent.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollMapEvent.jclass); ScrollMapEvent.jinit_1(this, jp1); this }

ScrollMapEvent.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(ScrollMapEvent.jclass, "jm_setDx_1", ScrollMapEvent.jvm_setDx_1)

ScrollMapEvent.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(ScrollMapEvent.jclass, "jm_getDx_0", ScrollMapEvent.jvm_getDx_0)

ScrollMapEvent.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(ScrollMapEvent.jclass, "jm_setDy_1", ScrollMapEvent.jvm_setDy_1)

ScrollMapEvent.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(ScrollMapEvent.jclass, "jm_getDy_0", ScrollMapEvent.jvm_getDy_0)

ScrollMapEvent.jvm_setDxDy_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(ScrollMapEvent.jclass, "jm_setDxDy_2", ScrollMapEvent.jvm_setDxDy_2)



