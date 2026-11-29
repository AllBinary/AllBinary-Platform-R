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

#In general allow scrolling of the menu and selection the center item
CommandFormInputProcessor.jclass <- JR.newClass("CommandFormInputProcessor", function() BasicMenuInputProcessor.jclass, function() list(),
    list(MOTION_GESTURE_SOURCE_ID = 0, CLICK_DELAY = 0, clickTimeHelper = NULL, DOUBLE_CLICK_DELAY = 0, doubleClickTimeHelper = NULL, isSingleKeyProcessing = FALSE, form = NULL, hasPressed = FALSE, PROCESS_COMMAND = NULL, NAME_LABEL = NULL), FALSE)
CommandFormInputProcessor.jclinitDone <- FALSE
CommandFormInputProcessor.jclinit <- function() {
    if (!CommandFormInputProcessor.jclinitDone) {
        CommandFormInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandFormInputProcessor.jfields <- function(this) {
    this$MOTION_GESTURE_SOURCE_ID <- JR.get(GameKeyEventFactory.jm_getInstance_0(), "MOTION_GESTURE_SOURCE_ID")
    this$CLICK_DELAY <- 150
    this$clickTimeHelper <- TimeDelayHelper.jnew_1(this$CLICK_DELAY)
    this$DOUBLE_CLICK_DELAY <- 1200
    this$doubleClickTimeHelper <- TimeDelayHelper.jnew_1(this$DOUBLE_CLICK_DELAY)
    this$isSingleKeyProcessing <- JR.send(InputFeatureFactory.jm_getInstance_0(), "jm_isSingleKeyProcessing_0")
    invisible(NULL)
    this$hasPressed <- FALSE
    this$PROCESS_COMMAND <- "processCommand"
    this$NAME_LABEL <- " ScrollSelectionForm: "
    invisible(NULL)
}

CommandFormInputProcessor.jinit_4 <- function(this, gameKeyEventList, playerInputId, gameCanvas, form) {
        BasicMenuInputProcessor.jinit_3(this, gameKeyEventList, playerInputId, gameCanvas)
        CommandFormInputProcessor.jfields(this)
        this$form <- form
    invisible(this)
}
CommandFormInputProcessor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CommandFormInputProcessor.jclass); CommandFormInputProcessor.jinit_4(this, jp1, jp2, jp3, jp4); this }

CommandFormInputProcessor.jvm_processInput_1 <- function(this, key) {
        if (JR.same(key, Canvas.jstatic_LEFT()) || JR.same(key, Canvas.jstatic_RIGHT()) || JR.same(key, Canvas.jstatic_UP()) || JR.same(key, Canvas.jstatic_DOWN())) {
            JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
            JR.send(this$form, "jm_processInputKey_1", key)
            return(1)
        } else if (key == Canvas.jstatic_FIRE()) {
            JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
            return(JR.send(this, "jm_processCommand_0"))
        }
        return(0)
}
JR.defineMethod(CommandFormInputProcessor.jclass, "jm_processInput_1", CommandFormInputProcessor.jvm_processInput_1)

CommandFormInputProcessor.jvm_processCommand_0 <- function(this) {
        commandCurrentSelectionForm <- this$form
        command <- JR.send(commandCurrentSelectionForm, "jm_getSelectedCommand_0")
        JR.send(this$logUtil, "jm_putF_3", JR.toString(command), this, this$PROCESS_COMMAND)
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (SWTUtil.jstatic_isSWT() && JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL")) && !JR.same(command, JR.get(GameCommandsFactory.jm_getInstance_0(), "EXIT_COMMAND"))) {
            JR.send(CommandRunnable.jnew_2(this, command), "jm_run_0")
        } else {
            JR.send(PrimaryThreadPool.jm_getInstance_0(), "jm_runTask_1", CommandRunnable.jnew_2(this, command))
        }
        if (JR.same(command, JR.get(GameCommandsFactory.jm_getInstance_0(), "QUIT_COMMAND"))) {
            return(JR.i32(-1))
        } else {
            return(1)
        }
}
JR.defineMethod(CommandFormInputProcessor.jclass, "jm_processCommand_0", CommandFormInputProcessor.jvm_processCommand_0)

CommandFormInputProcessor.jvm_processInputList_0 <- function(this) {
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
                key <- JR.send(gameKeyEvent, "jm_getKey_0")
                if (JR.send(gameKeyEvent, "jm_getSourceId_0") != this$MOTION_GESTURE_SOURCE_ID) {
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
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "PROCESS_INPUT"), e)
            return(JR.i32(-1))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CommandFormInputProcessor.jclass, "jm_processInputList_0", CommandFormInputProcessor.jvm_processInputList_0)

CommandFormInputProcessor.jvm_processMotionInputs_0 <- function(this) {
        lastIndex <- JR.i32(JR.send(this$motionGestureEventList, "jm_size_0") - 1)
        if (lastIndex >= 0) {
            motionGestureEvent <- JR.aget(JR.get(this$motionGestureEventList, "objectArray"), lastIndex)
            JR.send(this, "jm_processMotionInput_1", motionGestureEvent)
        }
        JR.send(this$motionGestureEventList, "jm_clear_0")
        return(lastIndex)
}
JR.defineMethod(CommandFormInputProcessor.jclass, "jm_processMotionInputs_0", CommandFormInputProcessor.jvm_processMotionInputs_0)

CommandFormInputProcessor.jvm_processMotionInput_1 <- function(this, motionGestureEvent) {
        touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
        motionGestureInput <- JR.send(motionGestureEvent, "jm_getMotionGesture_0")
        if (JR.same(motionGestureInput, JR.get(touchMotionGestureFactory, "RELEASED"))) {
            point <- JR.send(motionGestureEvent, "jm_getCurrentPoint_0")
            if (JR.send(this$form, "jm_isInForm_1", point)) {
                index <- JR.send(this$form, "jm_getSelectedIndexForPoint_1", point)
                if (index != JR.i32(-1)) {
                    JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
                    if (index == JR.send(this$form, "jm_getSelectedIndex_0")) {
                        if (JR.send(this$clickTimeHelper, "jm_isTimeTNT_0")) {
                            JR.send(this, "jm_processCommand_0")
                        }
                    } else {
                        JR.send(this$form, "jm_setSelectedIndex_1", index)
                    }
                } else {
                    invisible(NULL)
                }
            }
            if (this$hasPressed) {
                if (!JR.send(this$doubleClickTimeHelper, "jm_isTimeTNT_0")) {
                    JR.send(this$logUtil, "jm_putF_3", "Double Press", this, JR.get(this$gameInputStrings, "PROCESS_MOTION_INPUT"))
                    JR.send(this, "jm_processCommand_0")
                }
                JR.set(this$doubleClickTimeHelper, "delay", this$DOUBLE_CLICK_DELAY)
                JR.send(this$doubleClickTimeHelper, "jm_setStartTimeTNT_0")
            }
            this$hasPressed <- FALSE
        } else if (JR.same(motionGestureInput, JR.get(touchMotionGestureFactory, "PRESSED"))) {
            JR.set(this$doubleClickTimeHelper, "delay", 0)
            this$hasPressed <- TRUE
        }
}
JR.defineMethod(CommandFormInputProcessor.jclass, "jm_processMotionInput_1", CommandFormInputProcessor.jvm_processMotionInput_1)

CommandFormInputProcessor.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.sendSuper(CommandFormInputProcessor.jclass, this, "jm_toString_0")), "jm_append_1", this$NAME_LABEL), "jm_append_1", JR.toString(this$form))))
}
JR.defineMethod(CommandFormInputProcessor.jclass, "jm_toString_0", CommandFormInputProcessor.jvm_toString_0)



