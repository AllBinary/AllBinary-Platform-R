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
# package org.allbinary.media.image.comparison

ImageComparisonResult.jclass <- JR.newClass("ImageComparisonResult", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, bufferedImages = NULL, name = NULL, isSameHeight = FALSE, isSameWidth = FALSE, imageHeight = 0, imageWidth = 0, nonMatchingPixelVector = NULL, frameOne = NULL, frameTwo = NULL, pixelsThatMatch = 0, pixelsIgnored = 0, tolerance = 0, matchingPercent = 0), FALSE)
ImageComparisonResult.jclinitDone <- FALSE
ImageComparisonResult.jclinit <- function() {
    if (!ImageComparisonResult.jclinitDone) {
        ImageComparisonResult.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonResult.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$bufferedImages <- JR.newArray(NULL, 2)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$matchingPercent <- (JR.i32(-1))
    invisible(NULL)
}

ImageComparisonResult.jinit_6 <- function(this, name, bufferedImage, bufferedImage2, frameOne, frameTwo, tolerance) {
    JObject.jinit_0(this)
    ImageComparisonResult.jfields(this)
        this$name <- name
        this$nonMatchingPixelVector <- BasicArrayListD.jnew_0()
        JR.aset(this$bufferedImages, 0, bufferedImage)
        JR.aset(this$bufferedImages, 1, bufferedImage2)
        this$frameOne <- frameOne
        this$frameTwo <- frameTwo
        JR.send(this, "jm_setTolerance_1", 0)
        imageHeight <- JR.send(bufferedImage, "jm_getHeight_0")
        imageWidth <- JR.send(bufferedImage, "jm_getWidth_0")
        if (JR.send(bufferedImage, "jm_getHeight_0") != JR.send(bufferedImage2, "jm_getHeight_0")) {
            this$isSameHeight <- FALSE
            if (imageHeight > JR.send(bufferedImage2, "jm_getHeight_0")) {
                imageHeight <- JR.send(bufferedImage2, "jm_getHeight_0")
            }
        } else {
            this$isSameHeight <- TRUE
        }
        if (JR.send(bufferedImage, "jm_getWidth_0") != JR.send(bufferedImage2, "jm_getWidth_0")) {
            this$isSameWidth <- FALSE
            if (imageWidth > JR.send(bufferedImage2, "jm_getWidth_0")) {
                imageWidth <- JR.send(bufferedImage2, "jm_getWidth_0")
            }
        } else {
            this$isSameWidth <- TRUE
        }
        this$imageWidth <- imageWidth
        this$imageHeight <- imageHeight
        if (!this$isSameWidth || !this$isSameHeight) {
            imageUtil <- ImageUtil.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", "Images were not the same size? Most likely a resolution change.", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("1: ", JR.str(JR.send(imageUtil, "jm_toString_1", bufferedImage))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("2: ", JR.str(JR.send(imageUtil, "jm_toString_1", bufferedImage2))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
ImageComparisonResult.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(ImageComparisonResult.jclass); ImageComparisonResult.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

ImageComparisonResult.jvm_getMatchingPercent_0 <- function(this) {
        if (this$matchingPercent == (JR.i32(-1))) {
            this$matchingPercent <- this$pixelsThatMatch / (JR.imul(this$imageWidth, this$imageHeight))
        }
        return(this$matchingPercent)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_getMatchingPercent_0", ImageComparisonResult.jvm_getMatchingPercent_0)

ImageComparisonResult.jvm_add_1 <- function(this, pixel) {
        JR.send(this$nonMatchingPixelVector, "jm_add_1", pixel)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_add_1", ImageComparisonResult.jvm_add_1)

ImageComparisonResult.jvm_getNonMatchingPixelVector_0 <- function(this) {
        return(this$nonMatchingPixelVector)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_getNonMatchingPixelVector_0", ImageComparisonResult.jvm_getNonMatchingPixelVector_0)

ImageComparisonResult.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "ImageComparisonInfo: "), "jm_append_1", this$name), "jm_append_1", " Number Of Matching Pixels: "), "jm_appendint_1", this$pixelsThatMatch), "jm_append_1", "\nNumber Of Non-Matching Pixels: "), "jm_appendint_1", JR.send(JR.send(this, "jm_getNonMatchingPixelVector_0"), "jm_size_0")), "jm_append_1", "\nNumber Of Pixels Ignored: "), "jm_appendint_1", this$pixelsIgnored), "jm_append_1", "\nMatching Percentage: "), "jm_appendfloat_1", JR.send(this, "jm_getMatchingPercent_0"))))
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_toString_0", ImageComparisonResult.jvm_toString_0)

ImageComparisonResult.jvm_getBufferedImages_0 <- function(this) {
        return(this$bufferedImages)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_getBufferedImages_0", ImageComparisonResult.jvm_getBufferedImages_0)

ImageComparisonResult.jvm_getTolerance_0 <- function(this) {
        return(this$tolerance)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_getTolerance_0", ImageComparisonResult.jvm_getTolerance_0)

ImageComparisonResult.jvm_setTolerance_1 <- function(this, tolerance) {
        this$tolerance <- tolerance
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_setTolerance_1", ImageComparisonResult.jvm_setTolerance_1)

ImageComparisonResult.jvm_getFrameOne_0 <- function(this) {
        return(this$frameOne)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_getFrameOne_0", ImageComparisonResult.jvm_getFrameOne_0)

ImageComparisonResult.jvm_getFrameTwo_0 <- function(this) {
        return(this$frameTwo)
}
JR.defineMethod(ImageComparisonResult.jclass, "jm_getFrameTwo_0", ImageComparisonResult.jvm_getFrameTwo_0)



