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
# package org.allbinary.input.automation.module.game

MeteredGameObject.jclass <- JR.newClass("MeteredGameObject", function() JObject.jclass, function() list(MeteredGameObjectInterface.jclass),
    list(ratios = NULL, good = FALSE, dropping = FALSE, minX = NULL, maxX = NULL, y = NULL, size = NULL, RATIOS_LABEL = NULL, IS_GOOD_LABEL = NULL, IS_DROPPPING_LABEL = NULL), FALSE)
MeteredGameObject.jclinitDone <- FALSE
MeteredGameObject.jclinit <- function() {
    if (!MeteredGameObject.jclinitDone) {
        MeteredGameObject.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MeteredGameObject.jfields <- function(this) {
    invisible(NULL)
    this$good <- FALSE
    this$dropping <- FALSE
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$RATIOS_LABEL <- "Ratios: "
    this$IS_GOOD_LABEL <- "isGood: "
    this$IS_DROPPPING_LABEL <- "isDropping: "
    invisible(NULL)
}

MeteredGameObject.jinit_4 <- function(this, bufferedImage, minX, maxX, y) {
    JObject.jinit_0(this)
    MeteredGameObject.jfields(this)
        JR.send(this, "jm_setRatios_1", JR.newArray(NULL, JR.alength(bufferedImage)))
        JR.send(this, "jm_setMinX_1", minX)
        JR.send(this, "jm_setMaxX_1", maxX)
        JR.send(this, "jm_setY_1", y)
        JR.send(this, "jm_setSize_1", JR.i32(maxX - minX))
        {
            index <- 0
            while (index < JR.alength(bufferedImage)) {
            nominator <- GraphicsAnalysisUtil.jm_getNominator_4(JR.aget(bufferedImage, index), JR.send(this, "jm_getMinX_0"), JR.send(this, "jm_getMaxX_0"), JR.send(this, "jm_getY_0"))
            JR.aset(JR.send(this, "jm_getRatios_0"), index, nominator / JR.send(this, "jm_getSize_0"))
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(JR.aget(JR.send(this, "jm_getRatios_0"), JR.i32(JR.alength(bufferedImage) - 1)), "jm_doubleValue_0") > 0.93) {
            JR.send(this, "jm_setGood_1", TRUE)
        } else {
            JR.send(this, "jm_setGood_1", FALSE)
        }
        if (JR.send(JR.aget(JR.send(this, "jm_getRatios_0"), JR.i32(JR.alength(bufferedImage) - 1)), "jm_doubleValue_0") < JR.send(JR.aget(JR.send(this, "jm_getRatios_0"), 0), "jm_doubleValue_0")) {
            JR.send(this, "jm_setDropping_1", TRUE)
        } else {
            JR.send(this, "jm_setDropping_1", FALSE)
        }
    invisible(this)
}
MeteredGameObject.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(MeteredGameObject.jclass); MeteredGameObject.jinit_4(this, jp1, jp2, jp3, jp4); this }

MeteredGameObject.jvm_isGood_0 <- function(this) {
        return(this$good)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_isGood_0", MeteredGameObject.jvm_isGood_0)

MeteredGameObject.jvm_setGood_1 <- function(this, good) {
        this$good <- good
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setGood_1", MeteredGameObject.jvm_setGood_1)

MeteredGameObject.jvm_isDropping_0 <- function(this) {
        return(this$dropping)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_isDropping_0", MeteredGameObject.jvm_isDropping_0)

MeteredGameObject.jvm_setDropping_1 <- function(this, dropping) {
        this$dropping <- dropping
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setDropping_1", MeteredGameObject.jvm_setDropping_1)

MeteredGameObject.jvm_getRatios_0 <- function(this) {
        return(this$ratios)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_getRatios_0", MeteredGameObject.jvm_getRatios_0)

MeteredGameObject.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", this$RATIOS_LABEL)
        {
            index <- 0
            while (index < JR.alength(JR.send(this, "jm_getRatios_0"))) {
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.aget(JR.send(this, "jm_getRatios_0"), index)))
            if (index < JR.i32(JR.alength(JR.send(this, "jm_getRatios_0")) - 1)) {
                JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", this$IS_GOOD_LABEL)
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isGood_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", this$IS_DROPPPING_LABEL)
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isDropping_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(MeteredGameObject.jclass, "jm_toString_0", MeteredGameObject.jvm_toString_0)

MeteredGameObject.jvm_setRatios_1 <- function(this, ratios) {
        this$ratios <- ratios
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setRatios_1", MeteredGameObject.jvm_setRatios_1)

MeteredGameObject.jvm_getMinX_0 <- function(this) {
        return(this$minX)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_getMinX_0", MeteredGameObject.jvm_getMinX_0)

MeteredGameObject.jvm_setMinX_1 <- function(this, minX) {
        this$minX <- minX
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setMinX_1", MeteredGameObject.jvm_setMinX_1)

MeteredGameObject.jvm_getMaxX_0 <- function(this) {
        return(this$maxX)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_getMaxX_0", MeteredGameObject.jvm_getMaxX_0)

MeteredGameObject.jvm_setMaxX_1 <- function(this, maxX) {
        this$maxX <- maxX
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setMaxX_1", MeteredGameObject.jvm_setMaxX_1)

MeteredGameObject.jvm_getY_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_getY_0", MeteredGameObject.jvm_getY_0)

MeteredGameObject.jvm_setY_1 <- function(this, y) {
        this$y <- y
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setY_1", MeteredGameObject.jvm_setY_1)

MeteredGameObject.jvm_getSize_0 <- function(this) {
        return(this$size)
}
JR.defineMethod(MeteredGameObject.jclass, "jm_getSize_0", MeteredGameObject.jvm_getSize_0)

MeteredGameObject.jvm_setSize_1 <- function(this, size) {
        this$size <- size
}
JR.defineMethod(MeteredGameObject.jclass, "jm_setSize_1", MeteredGameObject.jvm_setSize_1)



