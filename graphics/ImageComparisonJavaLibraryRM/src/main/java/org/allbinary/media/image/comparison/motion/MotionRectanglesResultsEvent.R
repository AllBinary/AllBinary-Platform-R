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
# package org.allbinary.media.image.comparison.motion

MotionRectanglesResultsEvent.jclass <- JR.newClass("MotionRectanglesResultsEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(frame = NULL, motionRectangles = NULL), FALSE)
MotionRectanglesResultsEvent.jclinitDone <- FALSE
MotionRectanglesResultsEvent.jclinit <- function() {
    if (!MotionRectanglesResultsEvent.jclinitDone) {
        MotionRectanglesResultsEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectanglesResultsEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionRectanglesResultsEvent.jinit_3 <- function(this, anyType, frame, motionRectangles) {
        AllBinaryEventObject.jinit_1(this, anyType)
        MotionRectanglesResultsEvent.jfields(this)
        this$frame <- frame
        JR.send(this, "jm_setMotionRectangles_1", motionRectangles)
    invisible(this)
}
MotionRectanglesResultsEvent.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(MotionRectanglesResultsEvent.jclass); MotionRectanglesResultsEvent.jinit_3(this, jp1, jp2, jp3); this }

MotionRectanglesResultsEvent.jvm_getMotionRectangles_0 <- function(this) {
        return(this$motionRectangles)
}
JR.defineMethod(MotionRectanglesResultsEvent.jclass, "jm_getMotionRectangles_0", MotionRectanglesResultsEvent.jvm_getMotionRectangles_0)

MotionRectanglesResultsEvent.jvm_setMotionRectangles_1 <- function(this, motionRectangles) {
        this$motionRectangles <- motionRectangles
}
JR.defineMethod(MotionRectanglesResultsEvent.jclass, "jm_setMotionRectangles_1", MotionRectanglesResultsEvent.jvm_setMotionRectangles_1)

MotionRectanglesResultsEvent.jvm_getFrame_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(MotionRectanglesResultsEvent.jclass, "jm_getFrame_0", MotionRectanglesResultsEvent.jvm_getFrame_0)



