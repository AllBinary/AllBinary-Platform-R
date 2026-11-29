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

TouchButtonInput.jclass <- JR.newClass("TouchButtonInput", function() Input.jclass, function() list(GameKeyEventSourceInterface.jclass),
    list(logUtil = NULL, gameKeyEventFactory = NULL, TOUCH_BUTTON_SOURCE_ID = 0, gameKeyEvent = NULL), FALSE)
TouchButtonInput.jclinitDone <- FALSE
TouchButtonInput.jclinit <- function() {
    if (!TouchButtonInput.jclinitDone) {
        TouchButtonInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    this$TOUCH_BUTTON_SOURCE_ID <- JR.get(this$gameKeyEventFactory, "TOUCH_BUTTON_SOURCE_ID")
    this$gameKeyEvent <- GameKeyEvent.jstatic_NONE()
    invisible(NULL)
}

TouchButtonInput.jinit_2 <- function(this, id, name) {
        Input.jinit_2(this, id, name)
        TouchButtonInput.jfields(this)
        inputFactory <- InputFactory.jm_getInstance_0()
        JR.send(inputFactory, "jm_add_2", JR.send(this, "jm_getId_0"), this)
    invisible(this)
}
TouchButtonInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TouchButtonInput.jclass); TouchButtonInput.jinit_2(this, jp1, jp2); this }

TouchButtonInput.jvm_update_1 <- function(this, inputToGameKeyMapping) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(inputToGameKeyMapping, "jm_getInstance_1", JR.send(this, "jm_getId_0"))
            this$gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, gameKey)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchButtonInput.jclass, "jm_update_1", TouchButtonInput.jvm_update_1)

TouchButtonInput.jvm_getSourceId_0 <- function(this) {
        return(this$TOUCH_BUTTON_SOURCE_ID)
}
JR.defineMethod(TouchButtonInput.jclass, "jm_getSourceId_0", TouchButtonInput.jvm_getSourceId_0)

TouchButtonInput.jvm_getGameKeyEvent_0 <- function(this) {
        return(this$gameKeyEvent)
}
JR.defineMethod(TouchButtonInput.jclass, "jm_getGameKeyEvent_0", TouchButtonInput.jvm_getGameKeyEvent_0)



