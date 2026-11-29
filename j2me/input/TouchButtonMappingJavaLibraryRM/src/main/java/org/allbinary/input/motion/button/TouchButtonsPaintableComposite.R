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

TouchButtonsPaintableComposite.jclass <- JR.newClass("TouchButtonsPaintableComposite", function() ProcessPaintable.jclass, function() list(CompleteMotionGestureInputEventListenerInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, inputMappingInterface = NULL, touchButtonsPaintable = NULL, timeHelper = NULL, released = FALSE, METHOD_NAME = NULL, RELEASE = NULL, FAST_REPEAT = NULL, IGNORE = NULL), FALSE)
TouchButtonsPaintableComposite.jclinitDone <- FALSE
TouchButtonsPaintableComposite.jclinit <- function() {
    if (!TouchButtonsPaintableComposite.jclinitDone) {
        TouchButtonsPaintableComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonsPaintableComposite.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$timeHelper <- TimeDelayHelper.jnew_1(250)
    this$released <- TRUE
    this$METHOD_NAME <- "onCompleteMotionGestureInputEvent"
    this$RELEASE <- "Ignoring: MotionGestureInput Release"
    this$FAST_REPEAT <- "Ignoring: MotionGestureInput Repeated To Quickly"
    this$IGNORE <- "Ignoring: Until Released"
    invisible(NULL)
}

TouchButtonsPaintableComposite.jinit_2 <- function(this, inputMappingInterface, basicColor) {
    ProcessPaintable.jinit_0(this)
    TouchButtonsPaintableComposite.jfields(this)
        this$inputMappingInterface <- inputMappingInterface
        JR.send(CompleteMotionGestureInputEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        this$touchButtonsPaintable <- TouchButtonsMappingPaintable.jnew_1(basicColor)
    invisible(this)
}
TouchButtonsPaintableComposite.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TouchButtonsPaintableComposite.jclass); TouchButtonsPaintableComposite.jinit_2(this, jp1, jp2); this }

TouchButtonsPaintableComposite.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(TouchButtonsPaintableComposite.jclass, "jm_onEvent_1", TouchButtonsPaintableComposite.jvm_onEvent_1)

TouchButtonsPaintableComposite.jvm_onCompleteMotionGestureInputEvent_1 <- function(this, completeMotionGestureInputEvent) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "onCompleteMotionGestureInputEvent")
            touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
            gameKeyCompleteMotionGestureInputEvent <- completeMotionGestureInputEvent
            gameKey <- JR.send(gameKeyCompleteMotionGestureInputEvent, "jm_getGameKey_0")
            motionGestureInput <- JR.send(completeMotionGestureInputEvent, "jm_getMotionGestureInput_0")
            if (JR.same(motionGestureInput, JR.get(touchMotionGestureFactory, "RELEASED"))) {
                JR.send(this$logUtil, "jm_putF_3", this$RELEASE, this, this$METHOD_NAME)
                this$released <- TRUE
                return(invisible(NULL))
            }
            if (JR.same(motionGestureInput, JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION")) && !JR.send(this$timeHelper, "jm_isTimeTNT_0")) {
                JR.send(this$logUtil, "jm_putF_3", this$FAST_REPEAT, this, this$METHOD_NAME)
                return(invisible(NULL))
            }
            if (!this$released) {
                JR.send(this$logUtil, "jm_putF_3", this$IGNORE, this, this$METHOD_NAME)
                return(invisible(NULL))
            }
            this$released <- FALSE
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "GameKey: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", gameKey)), "jm_append_1", " MotionGestureInput: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", motionGestureInput))), this, this$METHOD_NAME)
            JR.send(this$inputMappingInterface, "jm_processInputMapping_2", gameKey, motionGestureInput)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$METHOD_NAME, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchButtonsPaintableComposite.jclass, "jm_onCompleteMotionGestureInputEvent_1", TouchButtonsPaintableComposite.jvm_onCompleteMotionGestureInputEvent_1)

TouchButtonsPaintableComposite.jvm_process_0 <- function(this) {
        JR.send(CompleteMotionGestureInputEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
}
JR.defineMethod(TouchButtonsPaintableComposite.jclass, "jm_process_0", TouchButtonsPaintableComposite.jvm_process_0)



