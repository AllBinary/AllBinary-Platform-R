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
# package org.allbinary.media.image.analysis

ImageColorRangeResults.jclass <- JR.newClass("ImageColorRangeResults", function() JObject.jclass, function() list(),
    list(colorRangeInterface = NULL, matchingPixelsChecked = 0, totalPixelsChecked = 0), FALSE)
ImageColorRangeResults.jclinitDone <- FALSE
ImageColorRangeResults.jclinit <- function() {
    if (!ImageColorRangeResults.jclinitDone) {
        ImageColorRangeResults.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageColorRangeResults.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageColorRangeResults.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageColorRangeResults.jfields(this)
        JR.send(this, "jm_setColorRangeInterface_1", ColorRange.jnew_0())
    invisible(this)
}
ImageColorRangeResults.jnew_0 <- function() { this <- JR.newObject(ImageColorRangeResults.jclass); ImageColorRangeResults.jinit_0(this); this }

ImageColorRangeResults.jvm_getColorRangeInterface_0 <- function(this) {
        return(this$colorRangeInterface)
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_getColorRangeInterface_0", ImageColorRangeResults.jvm_getColorRangeInterface_0)

ImageColorRangeResults.jvm_setColorRangeInterface_1 <- function(this, colorRangeInterface) {
        this$colorRangeInterface <- colorRangeInterface
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_setColorRangeInterface_1", ImageColorRangeResults.jvm_setColorRangeInterface_1)

ImageColorRangeResults.jvm_getMatchingPixelsChecked_0 <- function(this) {
        return(this$matchingPixelsChecked)
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_getMatchingPixelsChecked_0", ImageColorRangeResults.jvm_getMatchingPixelsChecked_0)

ImageColorRangeResults.jvm_setMatchingPixelsChecked_1 <- function(this, matchingPixelsChecked) {
        this$matchingPixelsChecked <- matchingPixelsChecked
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_setMatchingPixelsChecked_1", ImageColorRangeResults.jvm_setMatchingPixelsChecked_1)

ImageColorRangeResults.jvm_addMatchingPixelsChecked_0 <- function(this) {
        this$matchingPixelsChecked <- JR.i64(this$matchingPixelsChecked + 1)
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_addMatchingPixelsChecked_0", ImageColorRangeResults.jvm_addMatchingPixelsChecked_0)

ImageColorRangeResults.jvm_getTotalPixelsChecked_0 <- function(this) {
        return(this$totalPixelsChecked)
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_getTotalPixelsChecked_0", ImageColorRangeResults.jvm_getTotalPixelsChecked_0)

ImageColorRangeResults.jvm_addTotalPixelsChecked_0 <- function(this) {
        this$totalPixelsChecked <- JR.i64(this$totalPixelsChecked + 1)
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_addTotalPixelsChecked_0", ImageColorRangeResults.jvm_addTotalPixelsChecked_0)

ImageColorRangeResults.jvm_setTotalPixelsChecked_1 <- function(this, totalPixelsChecked) {
        this$totalPixelsChecked <- totalPixelsChecked
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_setTotalPixelsChecked_1", ImageColorRangeResults.jvm_setTotalPixelsChecked_1)

ImageColorRangeResults.jvm_getPercent_0 <- function(this) {
        return((JR.send(this, "jm_getMatchingPixelsChecked_0") / JR.send(this, "jm_getTotalPixelsChecked_0")))
}
JR.defineMethod(ImageColorRangeResults.jclass, "jm_getPercent_0", ImageColorRangeResults.jvm_getPercent_0)



