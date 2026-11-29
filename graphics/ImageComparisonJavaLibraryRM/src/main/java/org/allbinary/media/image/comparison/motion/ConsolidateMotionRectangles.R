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

ConsolidateMotionRectangles.jclass <- JR.newClass("ConsolidateMotionRectangles", function() MotionRectangles.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ConsolidateMotionRectangles.jcell_NAME <- NULL
ConsolidateMotionRectangles.jclinitDone <- FALSE
ConsolidateMotionRectangles.jclinit <- function() {
    if (!ConsolidateMotionRectangles.jclinitDone) {
        ConsolidateMotionRectangles.jclinitDone <<- TRUE
        ConsolidateMotionRectangles.jcell_NAME <<- "consolidatedMotionRectangles_"
    }
    invisible(NULL)
}
ConsolidateMotionRectangles.jstatic_NAME <- function() { ConsolidateMotionRectangles.jclinit(); ConsolidateMotionRectangles.jcell_NAME }
ConsolidateMotionRectangles.jsetstatic_NAME <- function(jvalue) { ConsolidateMotionRectangles.jclinit(); ConsolidateMotionRectangles.jcell_NAME <<- jvalue; invisible(jvalue) }

ConsolidateMotionRectangles.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ConsolidateMotionRectangles.jinit_1 <- function(this, motionRectangles) {
        MotionRectangles.jinit_2(this, ConsolidateMotionRectangles.jstatic_NAME(), JR.send(motionRectangles, "jm_getImageComparisonResult_0"))
        ConsolidateMotionRectangles.jfields(this)
        vector <- JR.send(motionRectangles, "jm_getVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            motionRectangle <- JR.send(vector, "jm_get_1", index)
            JR.send(vector, "jm_add_1", JR.send(motionRectangle, "jm_clone_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_consolidateMotionRectangles_0")
    invisible(this)
}
ConsolidateMotionRectangles.jnew_1 <- function(jp1) { this <- JR.newObject(ConsolidateMotionRectangles.jclass); ConsolidateMotionRectangles.jinit_1(this, jp1); this }

ConsolidateMotionRectangles.jvm_consolidateMotionRectangles_0 <- function(this) {
        vector <- JR.send(this, "jm_getVector_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Start - Size Before: ", JR.str(JR.send(vector, "jm_size_0"))), this, "consolidateMotionRectangleConstraints")
        removeVector <- BasicArrayListD.jnew_0()
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            motionRectangle <- JR.send(vector, "jm_get_1", index)
            {
                i <- JR.i32(index + 1)
                while (i < JR.send(vector, "jm_size_0")) {
                motionRectangle2 <- JR.send(vector, "jm_get_1", i)
                rectangle <- JR.send(motionRectangle, "jm_getRectangle_0")
                rectangle2 <- JR.send(motionRectangle2, "jm_getRectangle_0")
                x2 <- JR.i32(JR.get(rectangle, "x") + JR.get(rectangle, "width"))
                y2 <- JR.i32(JR.get(rectangle, "y") + JR.get(rectangle, "height"))
                rightX <- JR.i32(JR.get(rectangle2, "x") + JR.get(rectangle2, "width"))
                bottomY <- JR.i32(JR.get(rectangle2, "y") + JR.get(rectangle2, "height"))
                if (JR.get(rectangle, "x") <= JR.get(rectangle2, "x") && JR.get(rectangle, "y") <= JR.get(rectangle2, "y") && x2 >= rightX && y2 >= bottomY) {
                    JR.send(removeVector, "jm_add_1", motionRectangle2)
                }
                    i <- JR.i32(i + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_remove_1", removeVector)
}
JR.defineMethod(ConsolidateMotionRectangles.jclass, "jm_consolidateMotionRectangles_0", ConsolidateMotionRectangles.jvm_consolidateMotionRectangles_0)

ConsolidateMotionRectangles.jvm_remove_1 <- function(this, removeVector) {
        vector <- JR.send(this, "jm_getVector_0")
        size <- JR.send(removeVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.send(vector, "jm_remove_1", JR.send(removeVector, "jm_get_1", index))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ConsolidateMotionRectangles.jclass, "jm_remove_1", ConsolidateMotionRectangles.jvm_remove_1)



