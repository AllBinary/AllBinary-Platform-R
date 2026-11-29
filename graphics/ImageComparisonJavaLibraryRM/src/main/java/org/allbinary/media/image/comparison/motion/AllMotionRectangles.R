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

AllMotionRectangles.jclass <- JR.newClass("AllMotionRectangles", function() MotionRectangles.jclass, function() list(),
    list(), FALSE)
AllMotionRectangles.jcell_NAME <- NULL
AllMotionRectangles.jclinitDone <- FALSE
AllMotionRectangles.jclinit <- function() {
    if (!AllMotionRectangles.jclinitDone) {
        AllMotionRectangles.jclinitDone <<- TRUE
        AllMotionRectangles.jcell_NAME <<- "allMotionRectangles_"
    }
    invisible(NULL)
}
AllMotionRectangles.jstatic_NAME <- function() { AllMotionRectangles.jclinit(); AllMotionRectangles.jcell_NAME }
AllMotionRectangles.jsetstatic_NAME <- function(jvalue) { AllMotionRectangles.jclinit(); AllMotionRectangles.jcell_NAME <<- jvalue; invisible(jvalue) }

AllMotionRectangles.jfields <- function(this) {
    invisible(NULL)
}

AllMotionRectangles.jinit_1 <- function(this, imageComparisonResult) {
        MotionRectangles.jinit_2(this, AllMotionRectangles.jstatic_NAME(), imageComparisonResult)
        AllMotionRectangles.jfields(this)
        JR.send(this, "jm_createMotionRectangles_1", imageComparisonResult)
    invisible(this)
}
AllMotionRectangles.jnew_1 <- function(jp1) { this <- JR.newObject(AllMotionRectangles.jclass); AllMotionRectangles.jinit_1(this, jp1); this }

AllMotionRectangles.jvm_createMotionRectangles_1 <- function(this, imageComparisonInfo) {
        vector <- JR.send(imageComparisonInfo, "jm_getNonMatchingPixelVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            pixelDelta <- JR.send(vector, "jm_get_1", index)
            JR.send(this, "jm_addPixelDeltaToAMotionRectangle_1", pixelDelta)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AllMotionRectangles.jclass, "jm_createMotionRectangles_1", AllMotionRectangles.jvm_createMotionRectangles_1)

AllMotionRectangles.jvm_addPixelDeltaToExistingMotionRectangle_1 <- function(this, pixelDelta) {
        vector <- JR.send(this, "jm_getVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            motionRectangle <- JR.send(vector, "jm_get_1", index)
            if (JR.send(this, "jm_shouldPixelDeltaPartOfMotionRectangle_2", motionRectangle, pixelDelta)) {
                newWidth <- JR.i32(JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getX_0") - JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "x"))
                newHeight <- JR.i32(JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getY_0") - JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "y"))
                if (newWidth < JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "width")) {
                    newWidth <- JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "width")
                }
                if (newHeight < JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "height")) {
                    newHeight <- JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "height")
                }
                JR.send(JR.send(motionRectangle, "jm_getRectangle_0"), "jm_setSize_2", newWidth, newHeight)
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(AllMotionRectangles.jclass, "jm_addPixelDeltaToExistingMotionRectangle_1", AllMotionRectangles.jvm_addPixelDeltaToExistingMotionRectangle_1)

AllMotionRectangles.jvm_addPixelDeltaToAMotionRectangle_1 <- function(this, pixelDelta) {
        if (!JR.send(this, "jm_addPixelDeltaToExistingMotionRectangle_1", pixelDelta)) {
            newRectangle <- Rectangle.jnew_4(JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getX_0"), JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getY_0"), 1, 1)
            motionRectangle <- MotionRectangle.jnew_1(newRectangle)
            JR.send(JR.send(motionRectangle, "jm_getPixelDeltaVector_0"), "jm_add_1", pixelDelta)
            JR.send(JR.send(this, "jm_getVector_0"), "jm_add_1", motionRectangle)
        }
}
JR.defineMethod(AllMotionRectangles.jclass, "jm_addPixelDeltaToAMotionRectangle_1", AllMotionRectangles.jvm_addPixelDeltaToAMotionRectangle_1)

AllMotionRectangles.jvm_shouldPixelDeltaPartOfMotionRectangle_2 <- function(this, motionRectangle, pixelDelta) {
        isPixelLeftOfTheRectangle <- FALSE
        if (JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "y") > JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getY_0")) {
            JR.throw(Exception.jnew_1("PixelAboveTheRectangle"))
        }
        if (JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "x") > JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getX_0")) {
            isPixelLeftOfTheRectangle <- TRUE
        }
        if (!isPixelLeftOfTheRectangle) {
            return(JR.send(this, "jm_isPixelDeltaLikelyPartOfMotionRectangle_2", motionRectangle, pixelDelta))
        }
        return(FALSE)
}
JR.defineMethod(AllMotionRectangles.jclass, "jm_shouldPixelDeltaPartOfMotionRectangle_2", AllMotionRectangles.jvm_shouldPixelDeltaPartOfMotionRectangle_2)

AllMotionRectangles.jvm_isPixelDeltaLikelyPartOfMotionRectangle_2 <- function(this, motionRectangle, pixelDelta) {
        maxX <- JR.i32(JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "x") + JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "width"))
        maxY <- JR.i32(JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "y") + JR.get(JR.send(motionRectangle, "jm_getRectangle_0"), "height"))
        horizontalDistance <- JR.i32(JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getX_0") - maxX)
        verticalDistance <- JR.i32(JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getY_0") - maxY)
        if (horizontalDistance < this$MAX_PIXEL_DISTANCE_THRESHOLD && verticalDistance < this$MAX_PIXEL_DISTANCE_THRESHOLD) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AllMotionRectangles.jclass, "jm_isPixelDeltaLikelyPartOfMotionRectangle_2", AllMotionRectangles.jvm_isPixelDeltaLikelyPartOfMotionRectangle_2)



