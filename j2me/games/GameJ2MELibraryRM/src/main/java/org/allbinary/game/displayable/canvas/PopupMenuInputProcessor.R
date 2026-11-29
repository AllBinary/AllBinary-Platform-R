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
# package org.allbinary.game.displayable.canvas

PopupMenuInputProcessor.jclass <- JR.newClass("PopupMenuInputProcessor", function() BasicMenuInputProcessor.jclass, function() list(),
    list(rectangleCollisionUtil = NULL, CLICK_DELAY = 0, clickTimeHelper = NULL, rectangle = NULL), FALSE)
PopupMenuInputProcessor.jclinitDone <- FALSE
PopupMenuInputProcessor.jclinit <- function() {
    if (!PopupMenuInputProcessor.jclinitDone) {
        PopupMenuInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PopupMenuInputProcessor.jfields <- function(this) {
    this$rectangleCollisionUtil <- RectangleCollisionUtil.jm_getInstance_0()
    this$CLICK_DELAY <- 120
    this$clickTimeHelper <- TimeDelayHelper.jnew_1(this$CLICK_DELAY)
    invisible(NULL)
    invisible(NULL)
}

PopupMenuInputProcessor.jinit_4 <- function(this, gameKeyEventList, playerInputId, gameCanvas, rectangle) {
        BasicMenuInputProcessor.jinit_3(this, gameKeyEventList, playerInputId, gameCanvas)
        PopupMenuInputProcessor.jfields(this)
        this$rectangle <- rectangle
    invisible(this)
}
PopupMenuInputProcessor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PopupMenuInputProcessor.jclass); PopupMenuInputProcessor.jinit_4(this, jp1, jp2, jp3, jp4); this }

PopupMenuInputProcessor.jvm_init_1 <- function(this, rectangle) {
        this$rectangle <- rectangle
}
JR.defineMethod(PopupMenuInputProcessor.jclass, "jm_init_1", PopupMenuInputProcessor.jvm_init_1)

PopupMenuInputProcessor.jvm_processInput_1 <- function(this, key) {
        if (key == Canvas.jstatic_KEY_STAR()) {
            gameCanvas <- JR.send(this, "jm_getCanvas_0")
            JR.send(gameCanvas, "jm_toggleMenu_0")
            return(1)
        }
        return(0)
}
JR.defineMethod(PopupMenuInputProcessor.jclass, "jm_processInput_1", PopupMenuInputProcessor.jvm_processInput_1)

PopupMenuInputProcessor.jvm_processInputList_0 <- function(this) {
        jcaught1 <- tryCatch({
            motionInputsIndex <- JR.send(this, "jm_processMotionInputs_0")
            list <- JR.send(this, "jm_getGameKeyEventList_0")
            size <- JR.send(list, "jm_size_0")
            key <- 0
            gameKeyEvent <- NULL
            {
                index <- 0
                while (index < size) {
                gameKeyEvent <- JR.aget(JR.get(list, "objectArray"), index)
                if (!is.null(gameKeyEvent)) {
                    key <- JR.send(gameKeyEvent, "jm_getKey_0")
                    if (JR.send(this, "jm_processInput_1", key) == 1) {
                        break
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_clear_0")
            if (size > 0 || motionInputsIndex >= 0) {
                return(1)
            } else {
                return(JR.i32(-1))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(GameInputStrings.jm_getInstance_0(), "PROCESS_INPUT"), e)
            return(JR.i32(-1))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PopupMenuInputProcessor.jclass, "jm_processInputList_0", PopupMenuInputProcessor.jvm_processInputList_0)

PopupMenuInputProcessor.jvm_processMotionInputs_0 <- function(this) {
        lastIndex <- JR.i32(JR.send(this$motionGestureEventList, "jm_size_0") - 1)
        if (lastIndex >= 0) {
            motionGestureEvent <- JR.aget(JR.get(this$motionGestureEventList, "objectArray"), lastIndex)
            JR.send(this, "jm_processMotionInput_1", motionGestureEvent)
        }
        JR.send(this$motionGestureEventList, "jm_clear_0")
        return(lastIndex)
}
JR.defineMethod(PopupMenuInputProcessor.jclass, "jm_processMotionInputs_0", PopupMenuInputProcessor.jvm_processMotionInputs_0)

PopupMenuInputProcessor.jvm_processMotionInput_1 <- function(this, motionGestureEvent) {
        if (is.null(motionGestureEvent)) {
            JR.send(this$logUtil, "jm_putF_3", "Exception: Bug", this, JR.get(this$gameInputStrings, "PROCESS_MOTION_INPUT"))
            return(invisible(NULL))
        }
        touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
        motionGestureInput <- JR.send(motionGestureEvent, "jm_getMotionGesture_0")
        if (JR.same(motionGestureInput, JR.get(touchMotionGestureFactory, "RELEASED"))) {
            point <- JR.send(motionGestureEvent, "jm_getCurrentPoint_0")
            rectPoint <- JR.send(this$rectangle, "jm_getPoint_0")
            if (JR.send(this$rectangleCollisionUtil, "jm_isInside_6", JR.send(rectPoint, "jm_getX_0"), JR.send(rectPoint, "jm_getY_0"), JR.i32(JR.send(this$rectangle, "jm_getMaxX_0") + 20), JR.send(this$rectangle, "jm_getMaxY_0"), JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))) {
                if (JR.send(this$clickTimeHelper, "jm_isTimeTNT_0")) {
                    gameCanvas <- JR.send(this, "jm_getCanvas_0")
                    JR.send(gameCanvas, "jm_toggleMenu_0")
                }
            }
        }
}
JR.defineMethod(PopupMenuInputProcessor.jclass, "jm_processMotionInput_1", PopupMenuInputProcessor.jvm_processMotionInput_1)



