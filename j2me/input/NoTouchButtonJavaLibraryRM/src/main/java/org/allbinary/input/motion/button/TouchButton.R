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
    list(logUtil = NULL, commonStrings = NULL, touchButtonInput = NULL, animationInterface = NULL, rawRectangle = NULL, xBorder = 0, yBorder = 0, rectangle = NULL, cellPosition = NULL, animationX = 0, animationY = 0), FALSE)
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
    this$rectangle <- RectangleFactory.jstatic_SINGLETON()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TouchButton.jinit_6 <- function(this, touchButtonInput, animationInterface, rawRectangle, cellPosition, xBorder, yBorder) {
    Paintable.jinit_0(this)
    TouchButton.jfields(this)
        this$touchButtonInput <- touchButtonInput
        this$animationInterface <- animationInterface
        this$rawRectangle <- rawRectangle
        this$cellPosition <- cellPosition
        this$xBorder <- xBorder
        this$yBorder <- yBorder
        JR.send(this, "jm_updateRectangle_0")
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Created: "), "jm_append_1", JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
TouchButton.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(TouchButton.jclass); TouchButton.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

TouchButton.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, this$animationX, this$animationY)
}
JR.defineMethod(TouchButton.jclass, "jm_paint_1", TouchButton.jvm_paint_1)

TouchButton.jvm_updateRectangle_0 <- function(this) {
        jcaught1 <- tryCatch({
            x <- JR.imul(JR.send(this$rawRectangle, "jm_getWidth_0"), JR.send(this$cellPosition, "jm_getColumn_0"))
            y <- JR.imul(JR.send(this$rawRectangle, "jm_getHeight_0"), JR.send(this$cellPosition, "jm_getRow_0"))
            pointFactory <- PointFactory.jm_getInstance_0()
            this$rectangle <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", JR.i32(x + this$xBorder), JR.i32(y + this$yBorder)), JR.send(this$rawRectangle, "jm_getWidth_0"), JR.send(this$rawRectangle, "jm_getHeight_0"))
            point <- JR.send(this$rectangle, "jm_getPoint_0")
            this$animationX <- JR.send(point, "jm_getX_0")
            this$animationY <- JR.send(point, "jm_getY_0")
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

TouchButton.jvm_getCellPositionP_0 <- function(this) {
        return(this$cellPosition)
}
JR.defineMethod(TouchButton.jclass, "jm_getCellPositionP_0", TouchButton.jvm_getCellPositionP_0)

TouchButton.jvm_getRectangleP_0 <- function(this) {
        return(this$rectangle)
}
JR.defineMethod(TouchButton.jclass, "jm_getRectangleP_0", TouchButton.jvm_getRectangleP_0)

TouchButton.jvm_getTouchButtonInput_0 <- function(this) {
        return(this$touchButtonInput)
}
JR.defineMethod(TouchButton.jclass, "jm_getTouchButtonInput_0", TouchButton.jvm_getTouchButtonInput_0)

TouchButton.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", "TouchButton: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$rectangle))
        JR.send(stringBuffer, "jm_append_1", " CellPosition: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$cellPosition))
        JR.send(stringBuffer, "jm_append_1", " xBorder: ")
        JR.send(stringBuffer, "jm_appendint_1", this$xBorder)
        JR.send(stringBuffer, "jm_append_1", " yBorder: ")
        JR.send(stringBuffer, "jm_appendint_1", this$yBorder)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TouchButton.jclass, "jm_toString_0", TouchButton.jvm_toString_0)



