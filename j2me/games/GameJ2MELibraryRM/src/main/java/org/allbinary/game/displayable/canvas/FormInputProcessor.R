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

FormInputProcessor.jclass <- JR.newClass("FormInputProcessor", function() InputProcessor.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, gameKeyEventFactory = NULL, downKeyEventHandler = NULL, upGameKeyEventHandler = NULL, inputFactory = NULL, platformKeyFactory = NULL, allBinaryGameCanvas = NULL), FALSE)
FormInputProcessor.jclinitDone <- FALSE
FormInputProcessor.jclinit <- function() {
    if (!FormInputProcessor.jclinitDone) {
        FormInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FormInputProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    this$downKeyEventHandler <- DownKeyEventHandler.jm_getInstance_0()
    this$upGameKeyEventHandler <- UpGameKeyEventHandler.jm_getInstance_0()
    this$inputFactory <- InputFactory.jm_getInstance_0()
    this$platformKeyFactory <- PlatformKeyFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

FormInputProcessor.jinit_1 <- function(this, allBinaryGameCanvas) {
    InputProcessor.jinit_0(this)
    FormInputProcessor.jfields(this)
        this$allBinaryGameCanvas <- allBinaryGameCanvas
    invisible(this)
}
FormInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(FormInputProcessor.jclass); FormInputProcessor.jinit_1(this, jp1); this }

FormInputProcessor.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        jcaught1 <- tryCatch({
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$inputFactory, "KEY_CODE_LABEL")), "jm_appendint_1", keyCode), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", JR.get(this$inputFactory, "DEVICE_ID_LABEL")), "jm_appendint_1", deviceId)), this, JR.get(this$gameInputStrings, "KEY_PRESSED"))
            input <- JR.send(this$inputFactory, "jm_getInstanceById_1", keyCode)
            gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this$allBinaryGameCanvas, input)
            JR.send(this$downKeyEventHandler, "jm_fireEventForGameKeyEvent_1", gameKeyEvent)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FormInputProcessor.jclass, "jm_keyPressedByDevice_2", FormInputProcessor.jvm_keyPressedByDevice_2)

FormInputProcessor.jvm_keyReleasedByDevice_3 <- function(this, canvas, keyCode, deviceId) {
        jcaught1 <- tryCatch({
            input <- JR.send(this$inputFactory, "jm_getInstanceById_1", keyCode)
            if (JR.send(this$platformKeyFactory, "jm_isEnter_1", input)) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$inputFactory, "KEY_CODE_LABEL")), "jm_appendint_1", keyCode), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", JR.get(this$inputFactory, "DEVICE_ID_LABEL")), "jm_appendint_1", deviceId)), this, JR.get(this$gameInputStrings, "KEY_RELEASED"))
                gameKey <- JR.get(GameKeyFactory.jm_getInstance_0(), "KEY_NUM0")
                gameKeyEventSourceInterface <- canvas
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", gameKeyEventSourceInterface, gameKey)
                JR.send(this$upGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.send(this$upGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FormInputProcessor.jclass, "jm_keyReleasedByDevice_3", FormInputProcessor.jvm_keyReleasedByDevice_3)



