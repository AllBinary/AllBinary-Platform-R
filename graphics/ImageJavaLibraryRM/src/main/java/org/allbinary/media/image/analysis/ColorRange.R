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

ColorRange.jclass <- JR.newClass("ColorRange", function() JObject.jclass, function() list(ColorRangeInterface.jclass),
    list(minRed = 0, maxRed = 0, minGreen = 0, maxGreen = 0, minBlue = 0, maxBlue = 0), FALSE)
ColorRange.jclinitDone <- FALSE
ColorRange.jclinit <- function() {
    if (!ColorRange.jclinitDone) {
        ColorRange.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorRange.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ColorRange.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorRange.jfields(this)
        this$minRed <- 0
        this$maxRed <- 0
        this$minGreen <- 0
        this$maxGreen <- 0
        this$minBlue <- 0
        this$maxBlue <- 0
    invisible(this)
}
ColorRange.jnew_0 <- function() { this <- JR.newObject(ColorRange.jclass); ColorRange.jinit_0(this); this }

ColorRange.jvm_getMinRed_0 <- function(this) {
        return(this$minRed)
}
JR.defineMethod(ColorRange.jclass, "jm_getMinRed_0", ColorRange.jvm_getMinRed_0)

ColorRange.jvm_setMinRed_1 <- function(this, minRed) {
        this$minRed <- minRed
}
JR.defineMethod(ColorRange.jclass, "jm_setMinRed_1", ColorRange.jvm_setMinRed_1)

ColorRange.jvm_getMaxRed_0 <- function(this) {
        return(this$maxRed)
}
JR.defineMethod(ColorRange.jclass, "jm_getMaxRed_0", ColorRange.jvm_getMaxRed_0)

ColorRange.jvm_setMaxRed_1 <- function(this, maxRed) {
        this$maxRed <- maxRed
}
JR.defineMethod(ColorRange.jclass, "jm_setMaxRed_1", ColorRange.jvm_setMaxRed_1)

ColorRange.jvm_getMinGreen_0 <- function(this) {
        return(this$minGreen)
}
JR.defineMethod(ColorRange.jclass, "jm_getMinGreen_0", ColorRange.jvm_getMinGreen_0)

ColorRange.jvm_setMinGreen_1 <- function(this, minGreen) {
        this$minGreen <- minGreen
}
JR.defineMethod(ColorRange.jclass, "jm_setMinGreen_1", ColorRange.jvm_setMinGreen_1)

ColorRange.jvm_getMaxGreen_0 <- function(this) {
        return(this$maxGreen)
}
JR.defineMethod(ColorRange.jclass, "jm_getMaxGreen_0", ColorRange.jvm_getMaxGreen_0)

ColorRange.jvm_setMaxGreen_1 <- function(this, maxGreen) {
        this$maxGreen <- maxGreen
}
JR.defineMethod(ColorRange.jclass, "jm_setMaxGreen_1", ColorRange.jvm_setMaxGreen_1)

ColorRange.jvm_getMinBlue_0 <- function(this) {
        return(this$minBlue)
}
JR.defineMethod(ColorRange.jclass, "jm_getMinBlue_0", ColorRange.jvm_getMinBlue_0)

ColorRange.jvm_setMinBlue_1 <- function(this, minBlue) {
        this$minBlue <- minBlue
}
JR.defineMethod(ColorRange.jclass, "jm_setMinBlue_1", ColorRange.jvm_setMinBlue_1)

ColorRange.jvm_getMaxBlue_0 <- function(this) {
        return(this$maxBlue)
}
JR.defineMethod(ColorRange.jclass, "jm_getMaxBlue_0", ColorRange.jvm_getMaxBlue_0)

ColorRange.jvm_setMaxBlue_1 <- function(this, maxBlue) {
        this$maxBlue <- maxBlue
}
JR.defineMethod(ColorRange.jclass, "jm_setMaxBlue_1", ColorRange.jvm_setMaxBlue_1)

ColorRange.jvm_isInRange_1 <- function(this, color) {
        if (JR.send(color, "jm_getRed_0") >= JR.send(this, "jm_getMinRed_0") && JR.send(color, "jm_getRed_0") <= JR.send(this, "jm_getMaxRed_0") && JR.send(color, "jm_getGreen_0") >= JR.send(this, "jm_getMinGreen_0") && JR.send(color, "jm_getGreen_0") <= JR.send(this, "jm_getMaxGreen_0") && JR.send(color, "jm_getBlue_0") >= JR.send(this, "jm_getMinBlue_0") && JR.send(color, "jm_getBlue_0") <= JR.send(this, "jm_getMaxBlue_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(ColorRange.jclass, "jm_isInRange_1", ColorRange.jvm_isInRange_1)

ColorRange.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "getMinRed(): ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMinRed_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getMaxRed(): ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMaxRed_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getMinGreen(): ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMinGreen_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getMaxGreen(): ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMaxGreen_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getMinBlue(): ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMinGreen_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getMaxBlue(): ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMaxBlue_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ColorRange.jclass, "jm_toString_0", ColorRange.jvm_toString_0)



