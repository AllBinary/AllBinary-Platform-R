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
# package org.allbinary.game.input

CompleteMotionGestureInputEvent.jclass <- JR.newClass("CompleteMotionGestureInputEvent", function() AllBinaryEventObject.jclass, function() list(CompleteMotionGestureInputInterface.jclass),
    list(logUtil = NULL, name = NULL, motionGestureInput = NULL), FALSE)
CompleteMotionGestureInputEvent.jclinitDone <- FALSE
CompleteMotionGestureInputEvent.jclinit <- function() {
    if (!CompleteMotionGestureInputEvent.jclinitDone) {
        CompleteMotionGestureInputEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompleteMotionGestureInputEvent.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$motionGestureInput <- JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION")
    invisible(NULL)
}

CompleteMotionGestureInputEvent.jinit_2 <- function(this, name, motionGestureInput) {
        AllBinaryEventObject.jinit_1(this, motionGestureInput)
        CompleteMotionGestureInputEvent.jfields(this)
        JR.send(this, "jm_setName_1", name)
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setMotionGestureInput_1", motionGestureInput)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "InputToGameKeyEventAction", e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
CompleteMotionGestureInputEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompleteMotionGestureInputEvent.jclass); CompleteMotionGestureInputEvent.jinit_2(this, jp1, jp2); this }

CompleteMotionGestureInputEvent.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(CompleteMotionGestureInputEvent.jclass, "jm_setName_1", CompleteMotionGestureInputEvent.jvm_setName_1)

CompleteMotionGestureInputEvent.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(CompleteMotionGestureInputEvent.jclass, "jm_getName_0", CompleteMotionGestureInputEvent.jvm_getName_0)

CompleteMotionGestureInputEvent.jvm_setMotionGestureInput_1 <- function(this, motionGestureInput) {
        this$motionGestureInput <- motionGestureInput
}
JR.defineMethod(CompleteMotionGestureInputEvent.jclass, "jm_setMotionGestureInput_1", CompleteMotionGestureInputEvent.jvm_setMotionGestureInput_1)

CompleteMotionGestureInputEvent.jvm_getMotionGestureInput_0 <- function(this) {
        return(this$motionGestureInput)
}
JR.defineMethod(CompleteMotionGestureInputEvent.jclass, "jm_getMotionGestureInput_0", CompleteMotionGestureInputEvent.jvm_getMotionGestureInput_0)



