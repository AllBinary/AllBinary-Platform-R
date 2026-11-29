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

MotionRectangles.jclass <- JR.newClass("MotionRectangles", function() JObject.jclass, function() list(),
    list(name = NULL, rectangleVector = NULL, imageComparisonResult = NULL, MAX_PIXEL_DISTANCE_THRESHOLD = 0), FALSE)
MotionRectangles.jclinitDone <- FALSE
MotionRectangles.jclinit <- function() {
    if (!MotionRectangles.jclinitDone) {
        MotionRectangles.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectangles.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$MAX_PIXEL_DISTANCE_THRESHOLD <- 2
    invisible(NULL)
}

MotionRectangles.jinit_2 <- function(this, name, imageComparisonResult) {
    JObject.jinit_0(this)
    MotionRectangles.jfields(this)
        this$name <- name
        JR.send(this, "jm_setImageComparisonResult_1", imageComparisonResult)
        JR.send(this, "jm_setVector_1", BasicArrayListD.jnew_0())
    invisible(this)
}
MotionRectangles.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MotionRectangles.jclass); MotionRectangles.jinit_2(this, jp1, jp2); this }

MotionRectangles.jvm_getVector_0 <- function(this) {
        return(this$rectangleVector)
}
JR.defineMethod(MotionRectangles.jclass, "jm_getVector_0", MotionRectangles.jvm_getVector_0)

MotionRectangles.jvm_setVector_1 <- function(this, rectangleVector) {
        this$rectangleVector <- rectangleVector
}
JR.defineMethod(MotionRectangles.jclass, "jm_setVector_1", MotionRectangles.jvm_setVector_1)

MotionRectangles.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(MotionRectangles.jclass, "jm_getName_0", MotionRectangles.jvm_getName_0)

MotionRectangles.jvm_getImageComparisonResult_0 <- function(this) {
        return(this$imageComparisonResult)
}
JR.defineMethod(MotionRectangles.jclass, "jm_getImageComparisonResult_0", MotionRectangles.jvm_getImageComparisonResult_0)

MotionRectangles.jvm_setImageComparisonResult_1 <- function(this, imageComparisonResult) {
        this$imageComparisonResult <- imageComparisonResult
}
JR.defineMethod(MotionRectangles.jclass, "jm_setImageComparisonResult_1", MotionRectangles.jvm_setImageComparisonResult_1)



