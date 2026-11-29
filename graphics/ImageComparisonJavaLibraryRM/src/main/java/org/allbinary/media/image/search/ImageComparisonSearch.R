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
# package org.allbinary.media.image.search

ImageComparisonSearch.jclass <- JR.newClass("ImageComparisonSearch", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, isSameHeight = FALSE, isSameWidth = FALSE, pixelsThatMatch = 0, pixelsIgnored = 0, imageHeight = 0, imageWidth = 0, tolerance = 0, nonMatchingPixelVector = NULL, bufferedImages = NULL, matchingPercent = 0), FALSE)
ImageComparisonSearch.jclinitDone <- FALSE
ImageComparisonSearch.jclinit <- function() {
    if (!ImageComparisonSearch.jclinitDone) {
        ImageComparisonSearch.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonSearch.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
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

ImageComparisonSearch.jinit_3 <- function(this, bufferedImage, bufferedImage2, tolerance) {
    JObject.jinit_0(this)
    ImageComparisonSearch.jfields(this)
        this$nonMatchingPixelVector <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_setBufferedImages_1", JR.newArray(NULL, 2))
        JR.aset(JR.send(this, "jm_getBufferedImages_0"), 0, bufferedImage)
        JR.aset(JR.send(this, "jm_getBufferedImages_0"), 1, bufferedImage2)
        this$imageHeight <- JR.send(bufferedImage, "jm_getHeight_0")
        this$imageWidth <- JR.send(bufferedImage, "jm_getWidth_0")
        if (JR.send(bufferedImage, "jm_getHeight_0") != JR.send(bufferedImage2, "jm_getHeight_0")) {
            this$isSameHeight <- FALSE
            if (this$imageHeight > JR.send(bufferedImage2, "jm_getHeight_0")) {
                this$imageHeight <- JR.send(bufferedImage2, "jm_getHeight_0")
            }
        } else {
            this$isSameHeight <- TRUE
        }
        if (JR.send(bufferedImage, "jm_getWidth_0") != JR.send(bufferedImage2, "jm_getWidth_0")) {
            this$isSameWidth <- FALSE
            if (this$imageWidth > JR.send(bufferedImage2, "jm_getWidth_0")) {
                this$imageWidth <- JR.send(bufferedImage2, "jm_getWidth_0")
            }
        } else {
            this$isSameWidth <- TRUE
        }
        if (!this$isSameWidth || !this$isSameHeight) {
            imageUtil <- ImageUtil.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", "Images were not the same size? Most likely a resolution change.", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("1: ", JR.str(JR.send(imageUtil, "jm_toString_1", bufferedImage))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("2: ", JR.str(JR.send(imageUtil, "jm_toString_1", bufferedImage2))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
ImageComparisonSearch.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ImageComparisonSearch.jclass); ImageComparisonSearch.jinit_3(this, jp1, jp2, jp3); this }

ImageComparisonSearch.jvm_getMatchingPercent_0 <- function(this) {
        if (this$matchingPercent == (JR.i32(-1))) {
            this$matchingPercent <- this$pixelsThatMatch / (JR.imul(this$imageWidth, this$imageHeight))
        }
        return(this$matchingPercent)
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_getMatchingPercent_0", ImageComparisonSearch.jvm_getMatchingPercent_0)

ImageComparisonSearch.jvm_add_1 <- function(this, pixel) {
        JR.send(this$nonMatchingPixelVector, "jm_add_1", pixel)
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_add_1", ImageComparisonSearch.jvm_add_1)

ImageComparisonSearch.jvm_getNonMatchingPixelVector_0 <- function(this) {
        return(this$nonMatchingPixelVector)
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_getNonMatchingPixelVector_0", ImageComparisonSearch.jvm_getNonMatchingPixelVector_0)

ImageComparisonSearch.jvm_toString_0 <- function(this) {
        return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("ImageComparisonInfo: ", " Number Of Matching Pixels: ")), JR.str(this$pixelsThatMatch))), "\nNumber Of Non-Matching Pixels: ")), JR.str(JR.send(JR.send(this, "jm_getNonMatchingPixelVector_0"), "jm_size_0")))), "\nNumber Of Pixels Ignored: ")), JR.str(this$pixelsIgnored))), "\nMatching Percentage: ")), JR.float(JR.send(this, "jm_getMatchingPercent_0"))))
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_toString_0", ImageComparisonSearch.jvm_toString_0)

ImageComparisonSearch.jvm_getBufferedImages_0 <- function(this) {
        return(this$bufferedImages)
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_getBufferedImages_0", ImageComparisonSearch.jvm_getBufferedImages_0)

ImageComparisonSearch.jvm_setBufferedImages_1 <- function(this, bufferedImages) {
        this$bufferedImages <- bufferedImages
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_setBufferedImages_1", ImageComparisonSearch.jvm_setBufferedImages_1)

ImageComparisonSearch.jvm_getTolerance_0 <- function(this) {
        return(this$tolerance)
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_getTolerance_0", ImageComparisonSearch.jvm_getTolerance_0)

ImageComparisonSearch.jvm_setTolerance_1 <- function(this, tolerance) {
        this$tolerance <- tolerance
}
JR.defineMethod(ImageComparisonSearch.jclass, "jm_setTolerance_1", ImageComparisonSearch.jvm_setTolerance_1)



