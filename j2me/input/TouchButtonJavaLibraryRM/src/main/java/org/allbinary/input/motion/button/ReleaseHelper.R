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

ReleaseHelper.jclass <- JR.newClass("ReleaseHelper", function() JObject.jclass, function() list(),
    list(touchButtonRecognizer = NULL), FALSE)
ReleaseHelper.jclinitDone <- FALSE
ReleaseHelper.jclinit <- function() {
    if (!ReleaseHelper.jclinitDone) {
        ReleaseHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ReleaseHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ReleaseHelper.jinit_1 <- function(this, touchButtonRecognizer) {
    JObject.jinit_0(this)
    ReleaseHelper.jfields(this)
        this$touchButtonRecognizer <- touchButtonRecognizer
    invisible(this)
}
ReleaseHelper.jnew_1 <- function(jp1) { this <- JR.newObject(ReleaseHelper.jclass); ReleaseHelper.jinit_1(this, jp1); this }

ReleaseHelper.jvm_release_2 <- function(this, touchButtonInput, deviceId) {
        nextTouchButtonInput <- NULL
        gameKeyEvent <- NULL
        {
            index <- JR.i32(JR.send(JR.get(this$touchButtonRecognizer, "currentlyPressedTouchButtonSingleton"), "jm_size_0") - 1)
            while (index >= 0) {
            nextTouchButtonInput <- JR.send(JR.get(this$touchButtonRecognizer, "currentlyPressedTouchButtonSingleton"), "jm_get_1", index)
            gameKeyEvent <- JR.send(nextTouchButtonInput, "jm_getGameKeyEvent_0")
            JR.send(JR.get(this$touchButtonRecognizer, "upGameKeyEventHandler"), "jm_fireEvent_1", gameKeyEvent)
            JR.send(JR.send(JR.get(this$touchButtonRecognizer, "upGameKeyEventHandler"), "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
            JR.send(JR.get(this$touchButtonRecognizer, "currentlyPressedTouchButtonSingleton"), "jm_removeAt_1", index)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(ReleaseHelper.jclass, "jm_release_2", ReleaseHelper.jvm_release_2)



