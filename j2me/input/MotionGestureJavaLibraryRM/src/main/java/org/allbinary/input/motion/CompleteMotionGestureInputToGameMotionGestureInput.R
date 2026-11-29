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
# package org.allbinary.input.motion

CompleteMotionGestureInputToGameMotionGestureInput.jclass <- JR.newClass("CompleteMotionGestureInputToGameMotionGestureInput", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance <- NULL
CompleteMotionGestureInputToGameMotionGestureInput.jclinitDone <- FALSE
CompleteMotionGestureInputToGameMotionGestureInput.jclinit <- function() {
    if (!CompleteMotionGestureInputToGameMotionGestureInput.jclinitDone) {
        CompleteMotionGestureInputToGameMotionGestureInput.jclinitDone <<- TRUE
        CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance <<- CompleteMotionGestureInputToGameMotionGestureInput.jnew_0()
    }
    invisible(NULL)
}
CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance <- function() { CompleteMotionGestureInputToGameMotionGestureInput.jclinit(); CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance }
CompleteMotionGestureInputToGameMotionGestureInput.jsetstatic_instance <- function(jvalue) { CompleteMotionGestureInputToGameMotionGestureInput.jclinit(); CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance <<- jvalue; invisible(jvalue) }

CompleteMotionGestureInputToGameMotionGestureInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
CompleteMotionGestureInputToGameMotionGestureInput.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CompleteMotionGestureInputToGameMotionGestureInput.jfields(this)
    invisible(this)
}
CompleteMotionGestureInputToGameMotionGestureInput.jnew_0 <- function() { this <- JR.newObject(CompleteMotionGestureInputToGameMotionGestureInput.jclass); CompleteMotionGestureInputToGameMotionGestureInput.jinit_0(this); this }

CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance_0 <- function() {
        return(CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance())
}

CompleteMotionGestureInputToGameMotionGestureInput.jvm_init_0 <- function(this) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            PreLogUtil.jm_put_3("Compound Motion Gestures", this, JR.get(commonStrings, "INIT"))
            motionGestureConfiguration <- MotionGestureConfigurationFactory.jm_getInstance_0()
            touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "DIAGONAL_DOWN_LEFT"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, DiagonalDownLeftTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "DIAGONAL_DOWN_RIGHT"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, DiagonalDownRightTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "DIAGONAL_UP_LEFT"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, DiagonalUpLeftTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "DIAGONAL_UP_RIGHT"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, DiagonalUpRightTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "LEFT"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, LeftTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "RIGHT"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, RightTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "DOWN"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, DownTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "UP"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, UpTouchInputToGameKeyEventAction.jm_getInstance_0())
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_add_1", JR.get(touchMotionGestureFactory, "RELEASED"))
            JR.send(motionGestureConfiguration, "jm_addMotionGestureAction_2", list, ReleaseTouchInputToGameKeyEventAction.jm_getInstance_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CompleteMotionGestureInputToGameMotionGestureInput.jclass, "jm_init_0", CompleteMotionGestureInputToGameMotionGestureInput.jvm_init_0)



