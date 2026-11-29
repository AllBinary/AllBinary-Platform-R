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
# package org.allbinary.graphics.displayable.event

DisplayChangeEvent.jclass <- JR.newClass("DisplayChangeEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(), FALSE)
DisplayChangeEvent.jclinitDone <- FALSE
DisplayChangeEvent.jclinit <- function() {
    if (!DisplayChangeEvent.jclinitDone) {
        DisplayChangeEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DisplayChangeEvent.jfields <- function(this) {
    invisible(NULL)
}

DisplayChangeEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        DisplayChangeEvent.jfields(this)
    invisible(this)
}
DisplayChangeEvent.jnew_1 <- function(jp1) { this <- JR.newObject(DisplayChangeEvent.jclass); DisplayChangeEvent.jinit_1(this, jp1); this }



