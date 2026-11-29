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

BasicMenuInputProcessor.jclass <- JR.newClass("BasicMenuInputProcessor", function() PlayerGameInput.jclass, function() list(BaseMotionGestureEventListener.jclass),
    list(motionGestureEventList = NULL, canvas = NULL), FALSE)
BasicMenuInputProcessor.jclinitDone <- FALSE
BasicMenuInputProcessor.jclinit <- function() {
    if (!BasicMenuInputProcessor.jclinitDone) {
        BasicMenuInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicMenuInputProcessor.jfields <- function(this) {
    this$motionGestureEventList <- BasicArrayListD.jnew_0()
    this$canvas <- NullCanvas.jstatic_NULL_CANVAS()
    invisible(NULL)
}

BasicMenuInputProcessor.jinit_3 <- function(this, gameKeyEventList, playerInputId, gameCanvas) {
        PlayerGameInput.jinit_3(this, gameKeyEventList, BasicArrayListD.jnew_0(), playerInputId)
        BasicMenuInputProcessor.jfields(this)
        this$canvas <- gameCanvas
    invisible(this)
}
BasicMenuInputProcessor.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicMenuInputProcessor.jclass); BasicMenuInputProcessor.jinit_3(this, jp1, jp2, jp3); this }

BasicMenuInputProcessor.jvm_onMotionGestureEvent_1 <- function(this, motionGestureEvent) {
        JR.send(this$motionGestureEventList, "jm_add_1", motionGestureEvent)
}
JR.defineMethod(BasicMenuInputProcessor.jclass, "jm_onMotionGestureEvent_1", BasicMenuInputProcessor.jvm_onMotionGestureEvent_1)

BasicMenuInputProcessor.jvm_onScrolledMotionGestureEvent_1 <- function(this, motionGestureEvent) {
}
JR.defineMethod(BasicMenuInputProcessor.jclass, "jm_onScrolledMotionGestureEvent_1", BasicMenuInputProcessor.jvm_onScrolledMotionGestureEvent_1)

BasicMenuInputProcessor.jvm_setCanvas_1 <- function(this, canvas) {
        this$canvas <- canvas
}
JR.defineMethod(BasicMenuInputProcessor.jclass, "jm_setCanvas_1", BasicMenuInputProcessor.jvm_setCanvas_1)

BasicMenuInputProcessor.jvm_getCanvas_0 <- function(this) {
        return(this$canvas)
}
JR.defineMethod(BasicMenuInputProcessor.jclass, "jm_getCanvas_0", BasicMenuInputProcessor.jvm_getCanvas_0)

BasicMenuInputProcessor.jvm_processInputList_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(BasicMenuInputProcessor.jclass, "jm_processInputList_0", BasicMenuInputProcessor.jvm_processInputList_0)



