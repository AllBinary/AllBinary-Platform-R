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

ColorAverage.jclass <- JR.newClass("ColorAverage", function() JObject.jclass, function() list(),
    list(avgRed = 0, avgGreen = 0, avgBlue = 0), FALSE)
ColorAverage.jclinitDone <- FALSE
ColorAverage.jclinit <- function() {
    if (!ColorAverage.jclinitDone) {
        ColorAverage.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorAverage.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ColorAverage.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorAverage.jfields(this)
        JR.send(this, "jm_setAvgRed_1", 0)
        JR.send(this, "jm_setAvgGreen_1", 0)
        JR.send(this, "jm_setAvgBlue_1", 0)
    invisible(this)
}
ColorAverage.jnew_0 <- function() { this <- JR.newObject(ColorAverage.jclass); ColorAverage.jinit_0(this); this }

ColorAverage.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "getAvgRed(): ")
        JR.send(stringBuffer, "jm_appendfloat_1", JR.send(this, "jm_getAvgRed_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getAvgRed(): ")
        JR.send(stringBuffer, "jm_appendfloat_1", JR.send(this, "jm_getAvgRed_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "getAvgGreen(): ")
        JR.send(stringBuffer, "jm_appendfloat_1", JR.send(this, "jm_getAvgGreen_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ColorAverage.jclass, "jm_toString_0", ColorAverage.jvm_toString_0)

ColorAverage.jvm_getAvgRed_0 <- function(this) {
        return(this$avgRed)
}
JR.defineMethod(ColorAverage.jclass, "jm_getAvgRed_0", ColorAverage.jvm_getAvgRed_0)

ColorAverage.jvm_setAvgRed_1 <- function(this, avgRed) {
        this$avgRed <- avgRed
}
JR.defineMethod(ColorAverage.jclass, "jm_setAvgRed_1", ColorAverage.jvm_setAvgRed_1)

ColorAverage.jvm_getAvgGreen_0 <- function(this) {
        return(this$avgGreen)
}
JR.defineMethod(ColorAverage.jclass, "jm_getAvgGreen_0", ColorAverage.jvm_getAvgGreen_0)

ColorAverage.jvm_setAvgGreen_1 <- function(this, avgGreen) {
        this$avgGreen <- avgGreen
}
JR.defineMethod(ColorAverage.jclass, "jm_setAvgGreen_1", ColorAverage.jvm_setAvgGreen_1)

ColorAverage.jvm_getAvgBlue_0 <- function(this) {
        return(this$avgBlue)
}
JR.defineMethod(ColorAverage.jclass, "jm_getAvgBlue_0", ColorAverage.jvm_getAvgBlue_0)

ColorAverage.jvm_setAvgBlue_1 <- function(this, avgBlue) {
        this$avgBlue <- avgBlue
}
JR.defineMethod(ColorAverage.jclass, "jm_setAvgBlue_1", ColorAverage.jvm_setAvgBlue_1)



