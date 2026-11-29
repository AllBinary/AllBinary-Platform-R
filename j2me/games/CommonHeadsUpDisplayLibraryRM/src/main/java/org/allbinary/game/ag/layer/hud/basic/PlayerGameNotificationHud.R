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
# package org.allbinary.game.ag.layer.hud.basic

PlayerGameNotificationHud.jclass <- JR.newClass("PlayerGameNotificationHud", function() GameNotificationHud.jclass, function() list(UpdateMyFontInterface.jclass),
    list(gameTickTimeDelayHelper = NULL, EMPTY_STRING = NULL, displayInfo = NULL, timeDelayHelper = NULL, circularIndexUtil = NULL, gameNotification = NULL, permanentGameNotification = NULL, setAndRemoveProcessor = NULL, nextUnremoveableProcessor = NULL, processor = NULL, PERMANENT_GAME_NOTIFICATION = NULL, lastString = NULL, string = NULL, point = NULL, width = 0), FALSE)
PlayerGameNotificationHud.jclinitDone <- FALSE
PlayerGameNotificationHud.jclinit <- function() {
    if (!PlayerGameNotificationHud.jclinitDone) {
        PlayerGameNotificationHud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerGameNotificationHud.jfields <- function(this) {
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(0)
    invisible(NULL)
    this$gameNotification <- GameNotification.jnew_0()
    this$permanentGameNotification <- GameNotification.jnew_0()
    this$setAndRemoveProcessor <- SetAndRemoveProcessor.jnew_1(this)
    this$nextUnremoveableProcessor <- NextUnremoveableProcessor.jnew_1(this)
    this$processor <- Processor.jm_getInstance_0()
    this$PERMANENT_GAME_NOTIFICATION <- "Permanent Game Notification: "
    this$lastString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$string <- this$EMPTY_STRING
    this$point <- CustomGPoint.jstatic_NULL_CUSTOM_POINT()
    invisible(NULL)
    invisible(NULL)
}

PlayerGameNotificationHud.jinit_4 <- function(this, location, direction, bufferZone, basicColor) {
        GameNotificationHud.jinit_4(this, location, direction, bufferZone, basicColor)
        PlayerGameNotificationHud.jfields(this)
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(0)
        gameNotificationEventHandler <- GameNotificationEventHandler.jm_getInstance_0()
        JR.send(gameNotificationEventHandler, "jm_removeAllListeners_0")
        JR.send(gameNotificationEventHandler, "jm_addListenerInterface_1", this)
    invisible(this)
}
PlayerGameNotificationHud.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PlayerGameNotificationHud.jclass); PlayerGameNotificationHud.jinit_4(this, jp1, jp2, jp3, jp4); this }

PlayerGameNotificationHud.jvm_updateMeasurement_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            JR.sendSuper(PlayerGameNotificationHud.jclass, this, "jm_updateMeasurement_1", graphics)
            font <- JR.send(graphics, "jm_getFont_0")
            this$width <- JR.send(font, "jm_stringWidth_1", this$string)
            JR.send(this$processor, "jm_process_0")
            this$processor <- Processor.jm_getInstance_0()
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_updateMeasurement_1", PlayerGameNotificationHud.jvm_updateMeasurement_1)

PlayerGameNotificationHud.jvm_getPoint_2 <- function(this, x, y) {
        this$point <- CustomGPoint.jm_getInstance3_2(0, 0)
        JR.send(this$point, "jm_setX_1", x)
        JR.send(this$point, "jm_setY_1", y)
        return(this$point)
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_getPoint_2", PlayerGameNotificationHud.jvm_getPoint_2)

PlayerGameNotificationHud.jvm_add_4 <- function(this, string, seconds, basicColor, permanent) {
        if (JR.send(permanent, "jm_booleanValue_0")) {
            if (!JR.same(this$lastString, string)) {
                this$lastString <- string
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$PERMANENT_GAME_NOTIFICATION), "jm_append_1", string)), this, JR.get(this$commonStrings, "ADD"))
            }
            JR.send(this$permanentGameNotification, "jm_add_3", string, seconds, basicColor)
            JR.send(this$circularIndexUtil, "jm_setSize_1", JR.send(this$permanentGameNotification, "jm_getSize_0"))
        } else {
            JR.send(this$gameNotification, "jm_add_3", string, seconds, basicColor)
        }
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_add_4", PlayerGameNotificationHud.jvm_add_4)

PlayerGameNotificationHud.jvm_processTick_0 <- function(this) {
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            gameAdState <- JR.send(GameAdStateFactory.jm_getInstance_0(), "jm_getCurrentInstance_0")
            if (JR.send(gameAdState, "jm_isShowingAtLocation_1", JR.send(this, "jm_getLocation_0"))) {
                this$offsetY <- JR.i32(-54)
            } else {
                this$offsetY <- 0
            }
            if (JR.send(this$gameNotification, "jm_getSize_0") > 0) {
                JR.send(this, "jm_setAndRemove_0")
            } else if (JR.send(this$permanentGameNotification, "jm_getSize_0") > 0) {
                JR.send(this, "jm_setNextUnremoveable_0")
            } else {
                this$string <- this$EMPTY_STRING
            }
        }
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_processTick_0", PlayerGameNotificationHud.jvm_processTick_0)

PlayerGameNotificationHud.jvm_setAndRemove_0 <- function(this) {
        this$string <- JR.send(JR.get(this$gameNotification, "stringList"), "jm_removeAt_1", 0)
        this$processor <- this$setAndRemoveProcessor
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_setAndRemove_0", PlayerGameNotificationHud.jvm_setAndRemove_0)

PlayerGameNotificationHud.jvm_setAndRemoveProcess_0 <- function(this) {
        JR.send(this, "jm_setX_1", JR.shr((JR.i32(JR.send(this$displayInfo, "jm_getLastWidth_0") - this$width)), 1))
        JR.send(this$point, "jm_setX_1", JR.send(this, "jm_getX_0"))
        JR.send(this$point, "jm_setY_1", JR.send(this, "jm_getY_0"))
        time <- JR.send(JR.get(this$gameNotification, "timeList"), "jm_removeAt_1", 0)
        iTime <- JR.imul(JR.send(time, "jm_intValue_0"), 1000)
        if (iTime == 0) {
            iTime <- 500
        }
        JR.set(this$timeDelayHelper, "delay", iTime)
        JR.send(this, "jm_setBasicColorP_1", JR.send(JR.get(this$gameNotification, "colorList"), "jm_removeAt_1", 0))
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_setAndRemoveProcess_0", PlayerGameNotificationHud.jvm_setAndRemoveProcess_0)

PlayerGameNotificationHud.jvm_setNextUnremoveable_0 <- function(this) {
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        this$string <- JR.aget(JR.get(JR.get(this$permanentGameNotification, "stringList"), "objectArray"), index)
        this$processor <- this$nextUnremoveableProcessor
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_setNextUnremoveable_0", PlayerGameNotificationHud.jvm_setNextUnremoveable_0)

PlayerGameNotificationHud.jvm_setNextUnremoveableProcess_0 <- function(this) {
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this, "jm_setX_1", JR.shr((JR.i32(JR.send(this$displayInfo, "jm_getLastWidth_0") - this$width)), 1))
        JR.send(this$point, "jm_setX_1", JR.send(this, "jm_getX_0"))
        JR.send(this$point, "jm_setY_1", JR.send(this, "jm_getY_0"))
        time <- JR.aget(JR.get(JR.get(this$permanentGameNotification, "timeList"), "objectArray"), index)
        JR.set(this$timeDelayHelper, "delay", JR.imul(JR.send(time, "jm_intValue_0"), 1000))
        JR.send(this, "jm_setBasicColorP_1", JR.aget(JR.get(JR.get(this$permanentGameNotification, "colorList"), "objectArray"), index))
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_setNextUnremoveableProcess_0", PlayerGameNotificationHud.jvm_setNextUnremoveableProcess_0)

PlayerGameNotificationHud.jvm_clear_0 <- function(this) {
        JR.send(this$gameNotification, "jm_clear_0")
        JR.send(this$permanentGameNotification, "jm_clear_0")
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_clear_0", PlayerGameNotificationHud.jvm_clear_0)

PlayerGameNotificationHud.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.sendSuper(PlayerGameNotificationHud.jclass, this, "jm_paintString_2", graphics, this$string)
}
JR.defineMethod(PlayerGameNotificationHud.jclass, "jm_paint_1", PlayerGameNotificationHud.jvm_paint_1)



