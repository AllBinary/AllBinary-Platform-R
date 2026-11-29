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

ImmediateCommandFormInputProcessor.jclass <- JR.newClass("ImmediateCommandFormInputProcessor", function() CommandFormInputProcessor.jclass, function() list(),
    list(timeHelper = NULL, gameCommandCanvas = NULL), FALSE)
ImmediateCommandFormInputProcessor.jclinitDone <- FALSE
ImmediateCommandFormInputProcessor.jclinit <- function() {
    if (!ImmediateCommandFormInputProcessor.jclinitDone) {
        ImmediateCommandFormInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImmediateCommandFormInputProcessor.jfields <- function(this) {
    this$timeHelper <- TimeDelayHelper.jnew_1(25)
    invisible(NULL)
    invisible(NULL)
}

ImmediateCommandFormInputProcessor.jinit_4 <- function(this, gameKeyEventList, playerInputId, gameCommandCanvas, form) {
        CommandFormInputProcessor.jinit_4(this, gameKeyEventList, playerInputId, gameCommandCanvas, form)
        ImmediateCommandFormInputProcessor.jfields(this)
        this$gameCommandCanvas <- gameCommandCanvas
    invisible(this)
}
ImmediateCommandFormInputProcessor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ImmediateCommandFormInputProcessor.jclass); ImmediateCommandFormInputProcessor.jinit_4(this, jp1, jp2, jp3, jp4); this }

ImmediateCommandFormInputProcessor.jvm_onPressGameKeyEvent_1 <- function(this, gameKeyEvent) {
        jcaught1 <- tryCatch({
            JR.sendSuper(ImmediateCommandFormInputProcessor.jclass, this, "jm_onPressGameKeyEvent_1", gameKeyEvent)
            if (JR.send(this$timeHelper, "jm_isTimeTNT_0")) {
                JR.send(this, "jm_processInputList_0")
                JR.send(JR.get(this$gameCommandCanvas, "repaintBehavior"), "jm_onChangeRepaint_1", JR.send(this, "jm_getCanvas_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "ON_PRESS_GAME_KEY"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImmediateCommandFormInputProcessor.jclass, "jm_onPressGameKeyEvent_1", ImmediateCommandFormInputProcessor.jvm_onPressGameKeyEvent_1)

ImmediateCommandFormInputProcessor.jvm_onDownGameKeyEvent_1 <- function(this, gameKeyEvent) {
        jcaught1 <- tryCatch({
            JR.sendSuper(ImmediateCommandFormInputProcessor.jclass, this, "jm_onDownGameKeyEvent_1", gameKeyEvent)
            if (JR.send(this$timeHelper, "jm_isTimeTNT_0")) {
                JR.send(this, "jm_processInputList_0")
                JR.send(JR.get(this$gameCommandCanvas, "repaintBehavior"), "jm_onChangeRepaint_1", JR.send(this, "jm_getCanvas_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "ON_DOWN_GAME_KEY"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImmediateCommandFormInputProcessor.jclass, "jm_onDownGameKeyEvent_1", ImmediateCommandFormInputProcessor.jvm_onDownGameKeyEvent_1)

ImmediateCommandFormInputProcessor.jvm_onUpGameKeyEvent_1 <- function(this, gameKeyEvent) {
        jcaught1 <- tryCatch({
            JR.sendSuper(ImmediateCommandFormInputProcessor.jclass, this, "jm_onUpGameKeyEvent_1", gameKeyEvent)
            if (JR.send(this$timeHelper, "jm_isTimeTNT_0")) {
                JR.send(this, "jm_processInputList_0")
                JR.send(JR.get(this$gameCommandCanvas, "repaintBehavior"), "jm_onChangeRepaint_1", JR.send(this, "jm_getCanvas_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "ON_UP_GAME_KEY"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImmediateCommandFormInputProcessor.jclass, "jm_onUpGameKeyEvent_1", ImmediateCommandFormInputProcessor.jvm_onUpGameKeyEvent_1)

ImmediateCommandFormInputProcessor.jvm_onMotionGestureEvent_1 <- function(this, motionGestureEvent) {
        jcaught1 <- tryCatch({
            JR.sendSuper(ImmediateCommandFormInputProcessor.jclass, this, "jm_onMotionGestureEvent_1", motionGestureEvent)
            if (JR.send(this$timeHelper, "jm_isTimeTNT_0")) {
                JR.send(this, "jm_processInputList_0")
                JR.send(JR.get(this$gameCommandCanvas, "repaintBehavior"), "jm_onChangeRepaint_1", JR.send(this, "jm_getCanvas_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onMotionGestureEvent", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImmediateCommandFormInputProcessor.jclass, "jm_onMotionGestureEvent_1", ImmediateCommandFormInputProcessor.jvm_onMotionGestureEvent_1)



