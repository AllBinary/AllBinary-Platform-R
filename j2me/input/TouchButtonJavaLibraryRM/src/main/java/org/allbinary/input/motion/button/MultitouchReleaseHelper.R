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

MultitouchReleaseHelper.jclass <- JR.newClass("MultitouchReleaseHelper", function() ReleaseHelper.jclass, function() list(),
    list(), FALSE)
MultitouchReleaseHelper.jclinitDone <- FALSE
MultitouchReleaseHelper.jclinit <- function() {
    if (!MultitouchReleaseHelper.jclinitDone) {
        MultitouchReleaseHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultitouchReleaseHelper.jfields <- function(this) {
    invisible(NULL)
}

MultitouchReleaseHelper.jinit_1 <- function(this, touchButtonRecognizer) {
        ReleaseHelper.jinit_1(this, touchButtonRecognizer)
        MultitouchReleaseHelper.jfields(this)
    invisible(this)
}
MultitouchReleaseHelper.jnew_1 <- function(jp1) { this <- JR.newObject(MultitouchReleaseHelper.jclass); MultitouchReleaseHelper.jinit_1(this, jp1); this }

MultitouchReleaseHelper.jvm_release_2 <- function(this, touchButtonInput, deviceId) {
        cancelTouchButtonInput <- JR.send(CancelTouchButtonInputFactory.jm_getInstance_0(), "jm_getCancel_1", touchButtonInput)
        nextTouchButtonInput <- NULL
        gameKeyEvent <- NULL
        {
            index <- JR.i32(JR.send(JR.get(this$touchButtonRecognizer, "currentlyPressedTouchButtonSingleton"), "jm_size_0") - 1)
            while (index >= 0) {
            nextTouchButtonInput <- JR.send(JR.get(this$touchButtonRecognizer, "currentlyPressedTouchButtonSingleton"), "jm_get_1", index)
            if (JR.same(cancelTouchButtonInput, nextTouchButtonInput)) {
                gameKeyEvent <- JR.send(nextTouchButtonInput, "jm_getGameKeyEvent_0")
                JR.send(JR.get(this$touchButtonRecognizer, "upGameKeyEventHandler"), "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.send(JR.get(this$touchButtonRecognizer, "upGameKeyEventHandler"), "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.get(this$touchButtonRecognizer, "currentlyPressedTouchButtonSingleton"), "jm_removeAt_1", index)
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(MultitouchReleaseHelper.jclass, "jm_release_2", MultitouchReleaseHelper.jvm_release_2)



