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
# package org.allbinary.view.event

ViewPositionEvent.jclass <- JR.newClass("ViewPositionEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(), FALSE)
ViewPositionEvent.jclinitDone <- FALSE
ViewPositionEvent.jclinit <- function() {
    if (!ViewPositionEvent.jclinitDone) {
        ViewPositionEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewPositionEvent.jfields <- function(this) {
    invisible(NULL)
}

ViewPositionEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        ViewPositionEvent.jfields(this)
    invisible(this)
}
ViewPositionEvent.jnew_1 <- function(jp1) { this <- JR.newObject(ViewPositionEvent.jclass); ViewPositionEvent.jinit_1(this, jp1); this }



