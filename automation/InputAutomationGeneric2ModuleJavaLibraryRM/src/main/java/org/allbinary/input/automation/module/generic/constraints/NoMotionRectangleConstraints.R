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
# package org.allbinary.input.automation.module.generic.constraints

NoMotionRectangleConstraints.jclass <- JR.newClass("NoMotionRectangleConstraints", function() MotionRectangleConstraints.jclass, function() list(),
    list(), FALSE)
NoMotionRectangleConstraints.jclinitDone <- FALSE
NoMotionRectangleConstraints.jclinit <- function() {
    if (!NoMotionRectangleConstraints.jclinitDone) {
        NoMotionRectangleConstraints.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoMotionRectangleConstraints.jfields <- function(this) {
    invisible(NULL)
}

NoMotionRectangleConstraints.jinit_0 <- function(this) {
    MotionRectangleConstraints.jinit_0(this)
    NoMotionRectangleConstraints.jfields(this)
        JR.send(this, "jm_setMinDimension_1", Dimension.jnew_2(0, 0))
        JR.send(this, "jm_setMinArea_1", 0)
        JR.send(this, "jm_setMaxDimension_1", Dimension.jnew_2(Integer.jstatic_MAX_VALUE(), Integer.jstatic_MAX_VALUE()))
        JR.send(this, "jm_setMaxMotionRectangles_1", Integer.jstatic_MAX_VALUE())
    invisible(this)
}
NoMotionRectangleConstraints.jnew_0 <- function() { this <- JR.newObject(NoMotionRectangleConstraints.jclass); NoMotionRectangleConstraints.jinit_0(this); this }

NoMotionRectangleConstraints.jvm_isValid_3 <- function(this, frame, bufferedImage, rectangle) {
        return(TRUE)
}
JR.defineMethod(NoMotionRectangleConstraints.jclass, "jm_isValid_3", NoMotionRectangleConstraints.jvm_isValid_3)



