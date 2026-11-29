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
# package org.allbinary.input.motion.button

TouchButton.jclass <- JR.newClass("TouchButton", function() Paintable.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, touchButtonInput = NULL, animationInterface = NULL, hintAnimationInterface = NULL, rawRectangle = NULL, xBorder = 0, yBorder = 0, rectangleP = NULL, cellPositionP = NULL, animationX = 0, animationY = 0, hintAnimationY = 0), FALSE)
TouchButton.jclinitDone <- FALSE
TouchButton.jclinit <- function() {
    if (!TouchButton.jclinitDone) {
        TouchButton.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$rectangleP <- RectangleFactory.jstatic_SINGLETON()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TouchButton.jinit_7 <- function(this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder) {
    Paintable.jinit_0(this)
    TouchButton.jfields(this)
        this$touchButtonInput <- touchButtonInput
        this$animationInterface <- animationInterface
        this$hintAnimationInterface <- hintAnimationInterface
        this$rawRectangle <- rawRectangle
        this$cellPositionP <- cellPosition
        this$xBorder <- xBorder
        this$yBorder <- yBorder
        JR.send(this, "jm_updateRectangle_0")
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Created: "), "jm_append_1", JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
TouchButton.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(TouchButton.jclass); TouchButton.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

TouchButton.jm_createButton_6 <- function(touchButtonInput, touchButtonResource, rawRectangle, cellPosition, xBorder, yBorder) {
        return(TouchButton.jnew_7(touchButtonInput, JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(touchButtonResource, "RESOURCE")), "jm_getInstance_1", 0), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(touchButtonResource, "HINT")), "jm_getInstance_1", 0), rawRectangle, cellPosition, xBorder, yBorder))
}

TouchButton.jvm_paintHint_1 <- function(this, graphics) {
        JR.send(this$hintAnimationInterface, "jm_paintXY_3", graphics, this$animationX, this$hintAnimationY)
}
JR.defineMethod(TouchButton.jclass, "jm_paintHint_1", TouchButton.jvm_paintHint_1)

TouchButton.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, this$animationX, this$animationY)
}
JR.defineMethod(TouchButton.jclass, "jm_paint_1", TouchButton.jvm_paint_1)

TouchButton.jvm_updateRectangle_0 <- function(this) {
        jcaught1 <- tryCatch({
            pointFactory <- PointFactory.jm_getInstance_0()
            x <- JR.imul(JR.send(this$rawRectangle, "jm_getWidth_0"), JR.send(this$cellPositionP, "jm_getColumn_0"))
            y <- JR.imul(JR.send(this$rawRectangle, "jm_getHeight_0"), JR.send(this$cellPositionP, "jm_getRow_0"))
            this$rectangleP <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", JR.i32(x + this$xBorder), JR.i32(y + this$yBorder)), JR.send(this$rawRectangle, "jm_getWidth_0"), JR.send(this$rawRectangle, "jm_getHeight_0"))
            point <- JR.send(this$rectangleP, "jm_getPoint_0")
            this$animationX <- JR.send(point, "jm_getX_0")
            this$animationY <- JR.send(point, "jm_getY_0")
            this$hintAnimationY <- JR.i32(this$animationY - 32)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "updateRectangle", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchButton.jclass, "jm_updateRectangle_0", TouchButton.jvm_updateRectangle_0)

TouchButton.jvm_getCellPosition_0 <- function(this) {
        return(this$cellPositionP)
}
JR.defineMethod(TouchButton.jclass, "jm_getCellPosition_0", TouchButton.jvm_getCellPosition_0)

TouchButton.jvm_getRectangle_0 <- function(this) {
        return(this$rectangleP)
}
JR.defineMethod(TouchButton.jclass, "jm_getRectangle_0", TouchButton.jvm_getRectangle_0)

TouchButton.jvm_getTouchButtonInput_0 <- function(this) {
        return(this$touchButtonInput)
}
JR.defineMethod(TouchButton.jclass, "jm_getTouchButtonInput_0", TouchButton.jvm_getTouchButtonInput_0)

TouchButton.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", "TouchButton: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.send(this, "jm_getRectangle_0")))
        JR.send(stringBuffer, "jm_append_1", " CellPosition: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$cellPositionP))
        JR.send(stringBuffer, "jm_append_1", " xBorder: ")
        JR.send(stringBuffer, "jm_appendint_1", this$xBorder)
        JR.send(stringBuffer, "jm_append_1", " yBorder: ")
        JR.send(stringBuffer, "jm_appendint_1", this$yBorder)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TouchButton.jclass, "jm_toString_0", TouchButton.jvm_toString_0)



