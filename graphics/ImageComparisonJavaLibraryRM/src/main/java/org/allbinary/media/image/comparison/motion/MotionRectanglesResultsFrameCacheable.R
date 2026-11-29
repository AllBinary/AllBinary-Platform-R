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

MotionRectanglesResultsFrameCacheable.jclass <- JR.newClass("MotionRectanglesResultsFrameCacheable", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(motionRectangles = NULL, frame = NULL), FALSE)
MotionRectanglesResultsFrameCacheable.jclinitDone <- FALSE
MotionRectanglesResultsFrameCacheable.jclinit <- function() {
    if (!MotionRectanglesResultsFrameCacheable.jclinitDone) {
        MotionRectanglesResultsFrameCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectanglesResultsFrameCacheable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionRectanglesResultsFrameCacheable.jinit_2 <- function(this, motionRectangles, frame) {
    JObject.jinit_0(this)
    MotionRectanglesResultsFrameCacheable.jfields(this)
        this$frame <- frame
        JR.send(this, "jm_setMotionRectangles_1", motionRectangles)
    invisible(this)
}
MotionRectanglesResultsFrameCacheable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MotionRectanglesResultsFrameCacheable.jclass); MotionRectanglesResultsFrameCacheable.jinit_2(this, jp1, jp2); this }

MotionRectanglesResultsFrameCacheable.jvm_getKey_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(MotionRectanglesResultsFrameCacheable.jclass, "jm_getKey_0", MotionRectanglesResultsFrameCacheable.jvm_getKey_0)

MotionRectanglesResultsFrameCacheable.jvm_getMotionRectangles_0 <- function(this) {
        return(this$motionRectangles)
}
JR.defineMethod(MotionRectanglesResultsFrameCacheable.jclass, "jm_getMotionRectangles_0", MotionRectanglesResultsFrameCacheable.jvm_getMotionRectangles_0)

MotionRectanglesResultsFrameCacheable.jvm_setMotionRectangles_1 <- function(this, motionRectangles) {
        this$motionRectangles <- motionRectangles
}
JR.defineMethod(MotionRectanglesResultsFrameCacheable.jclass, "jm_setMotionRectangles_1", MotionRectanglesResultsFrameCacheable.jvm_setMotionRectangles_1)

MotionRectanglesResultsFrameCacheable.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", " Frame: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getKey_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(MotionRectanglesResultsFrameCacheable.jclass, "jm_toString_0", MotionRectanglesResultsFrameCacheable.jvm_toString_0)



