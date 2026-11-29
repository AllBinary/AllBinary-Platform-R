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
# package org.allbinary.bounds.event

BoundsChangeEvent.jclass <- JR.newClass("BoundsChangeEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(), FALSE)
BoundsChangeEvent.jclinitDone <- FALSE
BoundsChangeEvent.jclinit <- function() {
    if (!BoundsChangeEvent.jclinitDone) {
        BoundsChangeEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BoundsChangeEvent.jfields <- function(this) {
    invisible(NULL)
}

BoundsChangeEvent.jinit_1 <- function(this, rectangle) {
        AllBinaryEventObject.jinit_1(this, rectangle)
        BoundsChangeEvent.jfields(this)
    invisible(this)
}
BoundsChangeEvent.jnew_1 <- function(jp1) { this <- JR.newObject(BoundsChangeEvent.jclass); BoundsChangeEvent.jinit_1(this, jp1); this }

BoundsChangeEvent.jvm_getRectangle_0 <- function(this) {
        return(JR.send(this, "jm_getSource_0"))
}
JR.defineMethod(BoundsChangeEvent.jclass, "jm_getRectangle_0", BoundsChangeEvent.jvm_getRectangle_0)



