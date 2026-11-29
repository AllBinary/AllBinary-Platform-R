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
# package org.allbinary.game.input.mapping

MotionInputMappingEventListener.jclass <- JR.newClass("MotionInputMappingEventListener", function() JObject.jclass, function() list(InputMappingEventListenerInterface.jclass),
    list(), FALSE)
MotionInputMappingEventListener.jclinitDone <- FALSE
MotionInputMappingEventListener.jclinit <- function() {
    if (!MotionInputMappingEventListener.jclinitDone) {
        MotionInputMappingEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionInputMappingEventListener.jfields <- function(this) {
    invisible(NULL)
}
MotionInputMappingEventListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionInputMappingEventListener.jfields(this)
    invisible(this)
}
MotionInputMappingEventListener.jnew_0 <- function() { this <- JR.newObject(MotionInputMappingEventListener.jclass); MotionInputMappingEventListener.jinit_0(this); this }

MotionInputMappingEventListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(MotionInputMappingEventListener.jclass, "jm_onEvent_1", MotionInputMappingEventListener.jvm_onEvent_1)

MotionInputMappingEventListener.jvm_onInputMappingEvent_1 <- function(this, inputMappingEvent) {
        JR.send(GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance_0(), "jm_updateAll_0")
        JR.send(BasicTouchInputFactory.jm_getInstance_0(), "jm_updateAll_1", JR.send(inputMappingEvent, "jm_getInputToGameKeyMapping_0"))
}
JR.defineMethod(MotionInputMappingEventListener.jclass, "jm_onInputMappingEvent_1", MotionInputMappingEventListener.jvm_onInputMappingEvent_1)



