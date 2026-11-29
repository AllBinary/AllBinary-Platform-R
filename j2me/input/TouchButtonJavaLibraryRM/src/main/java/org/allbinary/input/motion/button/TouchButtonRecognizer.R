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

TouchButtonRecognizer.jclass <- JR.newClass("TouchButtonRecognizer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, rectangleCollisionUtil = NULL, upGameKeyEventHandler = NULL, downGameKeyEventHandler = NULL, lastPressedTouchButtonInput = NULL, currentlyPressedTouchButtonSingleton = NULL, releaseHelper = NULL), FALSE)
TouchButtonRecognizer.jclinitDone <- FALSE
TouchButtonRecognizer.jclinit <- function() {
    if (!TouchButtonRecognizer.jclinitDone) {
        TouchButtonRecognizer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonRecognizer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$rectangleCollisionUtil <- RectangleCollisionUtil.jm_getInstance_0()
    this$upGameKeyEventHandler <- UpGameKeyEventHandler.jm_getInstance_0()
    this$downGameKeyEventHandler <- DownGameKeyEventHandler.jm_getInstance_0()
    this$lastPressedTouchButtonInput <- JR.get(BasicTouchInputFactory.jm_getInstance_0(), "NONE")
    this$currentlyPressedTouchButtonSingleton <- CurrentlyPressedTouchButtonSingleton.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TouchButtonRecognizer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonRecognizer.jfields(this)
        if (JR.send(TouchScreenFactory.jm_getInstance_0(), "jm_isMultiTouch_0")) {
            this$releaseHelper <- MultitouchReleaseHelper.jnew_1(this)
        } else {
            this$releaseHelper <- ReleaseHelper.jnew_1(this)
        }
    invisible(this)
}
TouchButtonRecognizer.jnew_0 <- function() { this <- JR.newObject(TouchButtonRecognizer.jclass); TouchButtonRecognizer.jinit_0(this); this }

TouchButtonRecognizer.jvm_processRelease_2 <- function(this, touchButtonInput, deviceId) {
        JR.send(this$releaseHelper, "jm_release_2", touchButtonInput, deviceId)
        gameKeyEvent <- JR.send(touchButtonInput, "jm_getGameKeyEvent_0")
        JR.send(this$upGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
        JR.send(JR.send(this$upGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
        JR.send(this$currentlyPressedTouchButtonSingleton, "jm_remove_1", touchButtonInput)
}
JR.defineMethod(TouchButtonRecognizer.jclass, "jm_processRelease_2", TouchButtonRecognizer.jvm_processRelease_2)

TouchButtonRecognizer.jvm_releaseTouchButtonInput_3 <- function(this, x, y, deviceId) {
        touchButtonInput <- this$lastPressedTouchButtonInput
        if (JR.send(this$currentlyPressedTouchButtonSingleton, "jm_contains_1", touchButtonInput)) {
            this$lastPressedTouchButtonInput <- JR.get(BasicTouchInputFactory.jm_getInstance_0(), "NONE")
            JR.send(this, "jm_processRelease_2", touchButtonInput, deviceId)
            return(TRUE)
        } else {
            list <- JR.send(TouchButtonFactory.jm_getInstance_0(), "jm_getList_0")
            rectangle <- NULL
            point <- NULL
            touchButton <- NULL
            {
                index <- JR.i32(JR.send(list, "jm_size_0") - 1)
                while (index >= 0) {
                touchButton <- JR.aget(JR.get(list, "objectArray"), index)
                rectangle <- JR.send(touchButton, "jm_getRectangle_0")
                point <- JR.send(rectangle, "jm_getPoint_0")
                if (JR.send(this$rectangleCollisionUtil, "jm_isInside_6", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"), JR.send(rectangle, "jm_getMaxX_0"), JR.send(rectangle, "jm_getMaxY_0"), x, y)) {
                    touchButtonInput <- JR.send(touchButton, "jm_getTouchButtonInput_0")
                    JR.send(this, "jm_processRelease_2", touchButtonInput, deviceId)
                    return(TRUE)
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
        return(FALSE)
}
JR.defineMethod(TouchButtonRecognizer.jclass, "jm_releaseTouchButtonInput_3", TouchButtonRecognizer.jvm_releaseTouchButtonInput_3)

TouchButtonRecognizer.jvm_pressTouchButtonInput_3 <- function(this, x, y, deviceId) {
        list <- JR.send(TouchButtonFactory.jm_getInstance_0(), "jm_getList_0")
        rectangle <- NULL
        point <- NULL
        touchButton <- NULL
        touchButtonInput <- NULL
        gameKeyEvent <- NULL
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            touchButton <- JR.aget(JR.get(list, "objectArray"), index)
            rectangle <- JR.send(touchButton, "jm_getRectangle_0")
            point <- JR.send(rectangle, "jm_getPoint_0")
            if (JR.send(this$rectangleCollisionUtil, "jm_isInside_6", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"), JR.send(rectangle, "jm_getMaxX_0"), JR.send(rectangle, "jm_getMaxY_0"), x, y)) {
                touchButtonInput <- JR.send(touchButton, "jm_getTouchButtonInput_0")
                if (!JR.send(this$currentlyPressedTouchButtonSingleton, "jm_contains_1", touchButtonInput)) {
                    JR.send(this$releaseHelper, "jm_release_2", touchButtonInput, deviceId)
                    this$lastPressedTouchButtonInput <- touchButtonInput
                    JR.send(this$currentlyPressedTouchButtonSingleton, "jm_add_1", touchButtonInput)
                    gameKeyEvent <- JR.send(touchButtonInput, "jm_getGameKeyEvent_0")
                    JR.send(this$downGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
                    JR.send(JR.send(this$downGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
                }
                return(TRUE)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(TouchButtonRecognizer.jclass, "jm_pressTouchButtonInput_3", TouchButtonRecognizer.jvm_pressTouchButtonInput_3)



