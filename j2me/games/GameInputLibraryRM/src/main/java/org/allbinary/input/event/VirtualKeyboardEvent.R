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
# package org.allbinary.input.event

VirtualKeyboardEvent.jclass <- JR.newClass("VirtualKeyboardEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(), FALSE)
VirtualKeyboardEvent.jclinitDone <- FALSE
VirtualKeyboardEvent.jclinit <- function() {
    if (!VirtualKeyboardEvent.jclinitDone) {
        VirtualKeyboardEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VirtualKeyboardEvent.jfields <- function(this) {
    invisible(NULL)
}

VirtualKeyboardEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        VirtualKeyboardEvent.jfields(this)
    invisible(this)
}
VirtualKeyboardEvent.jnew_1 <- function(jp1) { this <- JR.newObject(VirtualKeyboardEvent.jclass); VirtualKeyboardEvent.jinit_1(this, jp1); this }



