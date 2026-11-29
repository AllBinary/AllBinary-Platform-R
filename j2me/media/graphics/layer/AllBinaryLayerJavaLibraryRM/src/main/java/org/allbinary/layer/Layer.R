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
# package org.allbinary.layer

Layer.jclass <- JR.newClass("Layer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, x = 0, y = 0, z = 0, width = 0, height = 0, visible = FALSE), FALSE)
Layer.jcell_ID <- NULL
Layer.jclinitDone <- FALSE
Layer.jclinit <- function() {
    if (!Layer.jclinitDone) {
        Layer.jclinitDone <<- TRUE
        Layer.jcell_ID <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    }
    invisible(NULL)
}
Layer.jstatic_ID <- function() { Layer.jclinit(); Layer.jcell_ID }
Layer.jsetstatic_ID <- function(jvalue) { Layer.jclinit(); Layer.jcell_ID <<- jvalue; invisible(jvalue) }

Layer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$z <- 3
    invisible(NULL)
    invisible(NULL)
    this$visible <- TRUE
    invisible(NULL)
}

Layer.jinit_2 <- function(this, width, height) {
    JObject.jinit_0(this)
    Layer.jfields(this)
        JR.send(this, "jm_setLayerWidth_1", width)
        JR.send(this, "jm_setLayerHeight_1", height)
    invisible(this)
}
Layer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Layer.jclass); Layer.jinit_2(this, jp1, jp2); this }

Layer.jvm_setPosition_3 <- function(this, x, y, z) {
        this$x <- x
        this$y <- y
        this$z <- z
}
JR.defineMethod(Layer.jclass, "jm_setPosition_3", Layer.jvm_setPosition_3)

Layer.jvm_moveDXY_2 <- function(this, dx, dy) {
        this$x <- JR.i32(this$x + (dx))
        this$y <- JR.i32(this$y + (dy))
}
JR.defineMethod(Layer.jclass, "jm_moveDXY_2", Layer.jvm_moveDXY_2)

Layer.jvm_moveDXYZ_3 <- function(this, dx, dy, dz) {
        this$x <- JR.i32(this$x + (dx))
        this$y <- JR.i32(this$y + (dy))
        this$z <- JR.i32(this$z + (dz))
}
JR.defineMethod(Layer.jclass, "jm_moveDXYZ_3", Layer.jvm_moveDXYZ_3)

Layer.jvm_getXP_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(Layer.jclass, "jm_getXP_0", Layer.jvm_getXP_0)

Layer.jvm_getYP_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(Layer.jclass, "jm_getYP_0", Layer.jvm_getYP_0)

Layer.jvm_getZP_0 <- function(this) {
        return(this$z)
}
JR.defineMethod(Layer.jclass, "jm_getZP_0", Layer.jvm_getZP_0)

Layer.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(Layer.jclass, "jm_getWidth_0", Layer.jvm_getWidth_0)

Layer.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(Layer.jclass, "jm_getHeight_0", Layer.jvm_getHeight_0)

Layer.jvm_getDepth_0 <- function(this) {
        return(0)
}
JR.defineMethod(Layer.jclass, "jm_getDepth_0", Layer.jvm_getDepth_0)

Layer.jvm_setVisible_1 <- function(this, visible) {
        this$visible <- visible
}
JR.defineMethod(Layer.jclass, "jm_setVisible_1", Layer.jvm_setVisible_1)

Layer.jvm_isVisible_0 <- function(this) {
        return(this$visible)
}
JR.defineMethod(Layer.jclass, "jm_isVisible_0", Layer.jvm_isVisible_0)

Layer.jvm_paint_1 <- function(this, graphics) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        canvasStrings <- CanvasStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "NOT_IMPLEMENTED"), this, JR.get(canvasStrings, "PAINT"))
}
JR.defineMethod(Layer.jclass, "jm_paint_1", Layer.jvm_paint_1)

Layer.jvm_setLayerWidth_1 <- function(this, width) {
        if (width < 0) {
            JR.throw(IllegalArgumentException.jnew_0())
        }
        this$width <- width
}
JR.defineMethod(Layer.jclass, "jm_setLayerWidth_1", Layer.jvm_setLayerWidth_1)

Layer.jvm_setLayerHeight_1 <- function(this, height) {
        if (height < 0) {
            JR.throw(IllegalArgumentException.jnew_0())
        }
        this$height <- height
}
JR.defineMethod(Layer.jclass, "jm_setLayerHeight_1", Layer.jvm_setLayerHeight_1)

Layer.jvm_toStringAppend_1 <- function(this, stringBuffer) {
}
JR.defineMethod(Layer.jclass, "jm_toStringAppend_1", Layer.jvm_toStringAppend_1)



