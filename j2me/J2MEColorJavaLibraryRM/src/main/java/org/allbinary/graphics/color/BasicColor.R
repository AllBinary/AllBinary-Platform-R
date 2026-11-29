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
# package org.allbinary.graphics.color

BasicColor.jclass <- JR.newClass("BasicColor", function() JObject.jclass, function() list(),
    list(name = NULL, value = 0, redComponent = 0, greenComponent = 0, blueComponent = 0, alphaComponent = 0, red = 0, green = 0, blue = 0, alpha = 0), FALSE)
BasicColor.jclinitDone <- FALSE
BasicColor.jclinit <- function() {
    if (!BasicColor.jclinitDone) {
        BasicColor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicColor.jfields <- function(this) {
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
}

BasicColor.jinit_3 <- function(this, alphaValue, value, name) {
    JObject.jinit_0(this)
    BasicColor.jfields(this)
        this$name <- name
        tempValue <- 0
        basicColorUtil <- BasicColorUtil.jm_getInstance_0()
        if (JR.get(basicColorUtil, "isAlpha")) {
            if (JR.get(basicColorUtil, "ffOpaque")) {
                tempValue <- JR.bor(alphaValue, value)
            } else {
                tempValue <- JR.bor(0x00000000, value)
            }
        } else {
            tempValue <- value
        }
        alphaInt <- (JR.band((JR.shr(tempValue, 24)), 255))
        this$alpha <- JR.i16(alphaInt)
        this$alphaComponent <- (alphaInt) / 255
        redInt <- (JR.band((JR.shr(tempValue, 16)), 255))
        this$red <- JR.i16(redInt)
        this$redComponent <- (redInt) / 255
        greenInt <- (JR.band((JR.shr(tempValue, 8)), 255))
        this$green <- JR.i16(greenInt)
        this$greenComponent <- (greenInt) / 255
        blueInt <- (JR.band((tempValue), 255))
        this$blue <- JR.i16(blueInt)
        this$blueComponent <- (blueInt) / 255
        this$value <- tempValue
    invisible(this)
}
BasicColor.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicColor.jclass); BasicColor.jinit_3(this, jp1, jp2, jp3); this }

BasicColor.jvm_intValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(BasicColor.jclass, "jm_intValue_0", BasicColor.jvm_intValue_0)

BasicColor.jvm_toInt_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(BasicColor.jclass, "jm_toInt_0", BasicColor.jvm_toInt_0)

BasicColor.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "BasicColor: ")
        JR.send(stringBuffer, "jm_append_1", "Alpha: ")
        JR.send(stringBuffer, "jm_appendshort_1", this$alpha)
        JR.send(stringBuffer, "jm_append_1", " Red: ")
        JR.send(stringBuffer, "jm_appendshort_1", this$red)
        JR.send(stringBuffer, "jm_append_1", " Green: ")
        JR.send(stringBuffer, "jm_appendshort_1", this$green)
        JR.send(stringBuffer, "jm_append_1", " Blue: ")
        JR.send(stringBuffer, "jm_appendshort_1", this$blue)
        JR.send(stringBuffer, "jm_append_1", " Value: ")
        JR.send(stringBuffer, "jm_appendint_1", this$value)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicColor.jclass, "jm_toString_0", BasicColor.jvm_toString_0)

BasicColor.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicColor.jclass, "jm_getName_0", BasicColor.jvm_getName_0)

BasicColor.jvm_getRedComponent_0 <- function(this) {
        return(this$redComponent)
}
JR.defineMethod(BasicColor.jclass, "jm_getRedComponent_0", BasicColor.jvm_getRedComponent_0)

BasicColor.jvm_getGreenComponent_0 <- function(this) {
        return(this$greenComponent)
}
JR.defineMethod(BasicColor.jclass, "jm_getGreenComponent_0", BasicColor.jvm_getGreenComponent_0)

BasicColor.jvm_getBlueComponent_0 <- function(this) {
        return(this$blueComponent)
}
JR.defineMethod(BasicColor.jclass, "jm_getBlueComponent_0", BasicColor.jvm_getBlueComponent_0)

BasicColor.jvm_getAlphaComponent_0 <- function(this) {
        return(this$alphaComponent)
}
JR.defineMethod(BasicColor.jclass, "jm_getAlphaComponent_0", BasicColor.jvm_getAlphaComponent_0)



