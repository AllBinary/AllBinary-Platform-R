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

ImageColorResults.jclass <- JR.newClass("ImageColorResults", function() JObject.jclass, function() list(),
    list(colorRange = NULL, colorAverage = NULL), FALSE)
ImageColorResults.jclinitDone <- FALSE
ImageColorResults.jclinit <- function() {
    if (!ImageColorResults.jclinitDone) {
        ImageColorResults.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageColorResults.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageColorResults.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageColorResults.jfields(this)
        JR.send(this, "jm_setColorRange_1", ColorRange.jnew_0())
        JR.send(JR.send(this, "jm_getColorRange_0"), "jm_setMaxRed_1", JR.i32(-1))
        JR.send(JR.send(this, "jm_getColorRange_0"), "jm_setMaxGreen_1", JR.i32(-1))
        JR.send(JR.send(this, "jm_getColorRange_0"), "jm_setMaxBlue_1", JR.i32(-1))
        JR.send(JR.send(this, "jm_getColorRange_0"), "jm_setMinRed_1", 256)
        JR.send(JR.send(this, "jm_getColorRange_0"), "jm_setMinGreen_1", 256)
        JR.send(JR.send(this, "jm_getColorRange_0"), "jm_setMinBlue_1", 256)
        JR.send(this, "jm_setColorAverage_1", ColorAverage.jnew_0())
    invisible(this)
}
ImageColorResults.jnew_0 <- function() { this <- JR.newObject(ImageColorResults.jclass); ImageColorResults.jinit_0(this); this }

ImageColorResults.jvm_getColorRange_0 <- function(this) {
        return(this$colorRange)
}
JR.defineMethod(ImageColorResults.jclass, "jm_getColorRange_0", ImageColorResults.jvm_getColorRange_0)

ImageColorResults.jvm_setColorRange_1 <- function(this, colorRange) {
        this$colorRange <- colorRange
}
JR.defineMethod(ImageColorResults.jclass, "jm_setColorRange_1", ImageColorResults.jvm_setColorRange_1)

ImageColorResults.jvm_getColorAverage_0 <- function(this) {
        return(this$colorAverage)
}
JR.defineMethod(ImageColorResults.jclass, "jm_getColorAverage_0", ImageColorResults.jvm_getColorAverage_0)

ImageColorResults.jvm_setColorAverage_1 <- function(this, colorAverage) {
        this$colorAverage <- colorAverage
}
JR.defineMethod(ImageColorResults.jclass, "jm_setColorAverage_1", ImageColorResults.jvm_setColorAverage_1)



