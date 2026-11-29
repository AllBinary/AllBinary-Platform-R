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

FullTouchButton.jclass <- JR.newClass("FullTouchButton", function() TouchButton.jclass, function() list(),
    list(), FALSE)
FullTouchButton.jclinitDone <- FALSE
FullTouchButton.jclinit <- function() {
    if (!FullTouchButton.jclinitDone) {
        FullTouchButton.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FullTouchButton.jfields <- function(this) {
    invisible(NULL)
}

FullTouchButton.jinit_7 <- function(this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder) {
        TouchButton.jinit_7(this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder)
        FullTouchButton.jfields(this)
    invisible(this)
}
FullTouchButton.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(FullTouchButton.jclass); FullTouchButton.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

FullTouchButton.jm_createButton_6 <- function(touchButtonInput, touchButtonResource, rawRectangle, cellPosition, xBorder, yBorder) {
        return(FullTouchButton.jnew_7(touchButtonInput, JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(touchButtonResource, "RESOURCE")), "jm_getInstance_1", 0), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(touchButtonResource, "HINT")), "jm_getInstance_1", 0), rawRectangle, cellPosition, xBorder, yBorder))
}

FullTouchButton.jvm_updateRectangle_0 <- function(this) {
        jcaught1 <- tryCatch({
            pointFactory <- PointFactory.jm_getInstance_0()
            x <- JR.imul(JR.send(this$rawRectangle, "jm_getWidth_0"), JR.send(this$cellPositionP, "jm_getColumn_0"))
            y <- JR.imul(JR.send(this$rawRectangle, "jm_getHeight_0"), JR.send(this$cellPositionP, "jm_getRow_0"))
            this$rectangleP <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", x, y), JR.i32(JR.send(this$rawRectangle, "jm_getWidth_0") + (JR.imul(2, this$xBorder))), JR.i32(JR.send(this$rawRectangle, "jm_getHeight_0") + (JR.imul(2, this$yBorder))))
            point <- JR.send(this$rectangleP, "jm_getPoint_0")
            this$animationX <- JR.i32(JR.send(point, "jm_getX_0") + this$xBorder)
            this$animationY <- JR.i32(JR.send(point, "jm_getY_0") + this$yBorder)
            this$hintAnimationY <- JR.shr(JR.i32(this$animationY - JR.send(this$rectangleP, "jm_getHeight_0")), 1)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "updateRectangle", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FullTouchButton.jclass, "jm_updateRectangle_0", FullTouchButton.jvm_updateRectangle_0)



