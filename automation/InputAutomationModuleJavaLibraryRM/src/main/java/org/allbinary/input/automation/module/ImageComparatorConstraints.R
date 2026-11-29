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
# package org.allbinary.input.automation.module

ImageComparatorConstraints.jclass <- JR.newClass("ImageComparatorConstraints", function() JObject.jclass, function() list(ImageComparatorConstraintsInterface.jclass),
    list(logUtil = NULL, avoidVector = NULL, maxNonMatchingPixelDeltas = 0, doImageComparisonEveryNthFrame = 0), FALSE)
ImageComparatorConstraints.jclinitDone <- FALSE
ImageComparatorConstraints.jclinit <- function() {
    if (!ImageComparatorConstraints.jclinitDone) {
        ImageComparatorConstraints.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparatorConstraints.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageComparatorConstraints.jinit_1 <- function(this, doImageComparisonEveryNthFrame) {
    JObject.jinit_0(this)
    ImageComparatorConstraints.jfields(this)
        this$doImageComparisonEveryNthFrame <- doImageComparisonEveryNthFrame
        JR.send(this, "jm_setAvoidVector_1", BasicArrayListD.jnew_0())
    invisible(this)
}
ImageComparatorConstraints.jnew_1 <- function(jp1) { this <- JR.newObject(ImageComparatorConstraints.jclass); ImageComparatorConstraints.jinit_1(this, jp1); this }

ImageComparatorConstraints.jvm_getAvoidVector_0 <- function(this) {
        return(this$avoidVector)
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_getAvoidVector_0", ImageComparatorConstraints.jvm_getAvoidVector_0)

ImageComparatorConstraints.jvm_isColorAllowed_3 <- function(this, frame, point, color) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_isColorAllowed_3", ImageComparatorConstraints.jvm_isColorAllowed_3)

ImageComparatorConstraints.jvm_isCollisionWithAvoidRectangles_1 <- function(this, jp1) {
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_isCollisionWithAvoidRectangles_1", ImageComparatorConstraints.jvm_isCollisionWithAvoidRectangles_1)

ImageComparatorConstraints.jvm_setAvoidVector_1 <- function(this, avoidVector) {
        this$avoidVector <- avoidVector
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_setAvoidVector_1", ImageComparatorConstraints.jvm_setAvoidVector_1)

ImageComparatorConstraints.jvm_getMaxNonMatchingPixelDeltas_0 <- function(this) {
        return(this$maxNonMatchingPixelDeltas)
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_getMaxNonMatchingPixelDeltas_0", ImageComparatorConstraints.jvm_getMaxNonMatchingPixelDeltas_0)

ImageComparatorConstraints.jvm_setMaxNonMatchingPixelDeltas_1 <- function(this, maxNonMatchingPixelDeltas) {
        this$maxNonMatchingPixelDeltas <- maxNonMatchingPixelDeltas
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_setMaxNonMatchingPixelDeltas_1", ImageComparatorConstraints.jvm_setMaxNonMatchingPixelDeltas_1)

ImageComparatorConstraints.jvm_isFrameAllowed_1 <- function(this, frame) {
        remainder <- (JR.irem((JR.i32(frame + 1)), this$doImageComparisonEveryNthFrame))
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(" Frame: ", JR.str(frame))), " remainder: ")), JR.str(remainder))), " this.doImageComparisonEveryNthFrame: ")), JR.str(this$doImageComparisonEveryNthFrame)), this, "isCollisionWithAvoidRectangles")
        if (remainder == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_isFrameAllowed_1", ImageComparatorConstraints.jvm_isFrameAllowed_1)

ImageComparatorConstraints.jvm_isImageValid_1 <- function(this, bufferedImage) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_isImageValid_1", ImageComparatorConstraints.jvm_isImageValid_1)

ImageComparatorConstraints.jvm_log_0 <- function(this) {
        avoidVector <- JR.send(this, "jm_getAvoidVector_0")
        size <- JR.send(avoidVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            avoidRectangle <- JR.send(avoidVector, "jm_get_1", index)
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Avoid Rectangle: ", JR.str(avoidRectangle)), this, "log")
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageComparatorConstraints.jclass, "jm_log_0", ImageComparatorConstraints.jvm_log_0)



