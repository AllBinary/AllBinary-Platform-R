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
# package org.allbinary.media.audio

#BasicPlayerMIDP2
PlayerComposite.jclass <- JR.newClass("PlayerComposite", function() JObject.jclass, function() list(Controllable.jclass, Player.jclass),
    list(logUtil = NULL, commonStrings = NULL, player = NULL, timeElapsedHelper = NULL, gameTickTimeDelayHelper = NULL), FALSE)
PlayerComposite.jclinitDone <- FALSE
PlayerComposite.jclinit <- function() {
    if (!PlayerComposite.jclinitDone) {
        PlayerComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerComposite.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$timeElapsedHelper <- TimeDelayHelper.jnew_1(0)
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    invisible(NULL)
}

PlayerComposite.jinit_2 <- function(this, player, repeatTime) {
    JObject.jinit_0(this)
    PlayerComposite.jfields(this)
        this$player <- player
        JR.set(this$timeElapsedHelper, "delay", repeatTime)
    invisible(this)
}
PlayerComposite.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PlayerComposite.jclass); PlayerComposite.jinit_2(this, jp1, jp2); this }

PlayerComposite.jvm_addPlayerListener_1 <- function(this, playerListener) {
        JR.send(this$player, "jm_addPlayerListener_1", playerListener)
}
JR.defineMethod(PlayerComposite.jclass, "jm_addPlayerListener_1", PlayerComposite.jvm_addPlayerListener_1)

PlayerComposite.jvm_removePlayerListener_1 <- function(this, playerListener) {
        JR.send(this$player, "jm_removePlayerListener_1", playerListener)
}
JR.defineMethod(PlayerComposite.jclass, "jm_removePlayerListener_1", PlayerComposite.jvm_removePlayerListener_1)

PlayerComposite.jvm_close_0 <- function(this) {
        JR.send(this$player, "jm_close_0")
}
JR.defineMethod(PlayerComposite.jclass, "jm_close_0", PlayerComposite.jvm_close_0)

PlayerComposite.jvm_deallocate_0 <- function(this) {
        JR.send(this$player, "jm_deallocate_0")
}
JR.defineMethod(PlayerComposite.jclass, "jm_deallocate_0", PlayerComposite.jvm_deallocate_0)

PlayerComposite.jvm_getContentType_0 <- function(this) {
        return(JR.send(this$player, "jm_getContentType_0"))
}
JR.defineMethod(PlayerComposite.jclass, "jm_getContentType_0", PlayerComposite.jvm_getContentType_0)

PlayerComposite.jvm_getDuration_0 <- function(this) {
        return(JR.send(this$player, "jm_getDuration_0"))
}
JR.defineMethod(PlayerComposite.jclass, "jm_getDuration_0", PlayerComposite.jvm_getDuration_0)

PlayerComposite.jvm_getMediaTime_0 <- function(this) {
        return(JR.send(this$player, "jm_getMediaTime_0"))
}
JR.defineMethod(PlayerComposite.jclass, "jm_getMediaTime_0", PlayerComposite.jvm_getMediaTime_0)

PlayerComposite.jvm_getTimeBase_0 <- function(this) {
        return(JR.send((this$player), "jm_getTimeBase_0"))
}
JR.defineMethod(PlayerComposite.jclass, "jm_getTimeBase_0", PlayerComposite.jvm_getTimeBase_0)

PlayerComposite.jvm_setTimeBase_1 <- function(this, timeBase) {
        JR.send((this$player), "jm_setTimeBase_1", timeBase)
}
JR.defineMethod(PlayerComposite.jclass, "jm_setTimeBase_1", PlayerComposite.jvm_setTimeBase_1)

PlayerComposite.jvm_prefetch_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$player, "jm_prefetch_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "prefetch", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerComposite.jclass, "jm_prefetch_0", PlayerComposite.jvm_prefetch_0)

PlayerComposite.jvm_realize_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$player, "jm_realize_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "realize", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerComposite.jclass, "jm_realize_0", PlayerComposite.jvm_realize_0)

PlayerComposite.jvm_getState_0 <- function(this) {
        return(JR.send(this$player, "jm_getState_0"))
}
JR.defineMethod(PlayerComposite.jclass, "jm_getState_0", PlayerComposite.jvm_getState_0)

PlayerComposite.jvm_setLoopCount_1 <- function(this, count) {
        JR.send(this$player, "jm_setLoopCount_1", count)
}
JR.defineMethod(PlayerComposite.jclass, "jm_setLoopCount_1", PlayerComposite.jvm_setLoopCount_1)

PlayerComposite.jvm_setMediaTime_1 <- function(this, now) {
        jcaught1 <- tryCatch({
            return(JR.send(this$player, "jm_setMediaTime_1", now))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setMediaTime", e)
            return((JR.i32(-1)))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerComposite.jclass, "jm_setMediaTime_1", PlayerComposite.jvm_setMediaTime_1)

PlayerComposite.jvm_start_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this$timeElapsedHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
                JR.send(this$player, "jm_start_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "START_METHOD_NAME"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerComposite.jclass, "jm_start_0", PlayerComposite.jvm_start_0)

PlayerComposite.jvm_stop_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$player, "jm_stop_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "stop", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PlayerComposite.jclass, "jm_stop_0", PlayerComposite.jvm_stop_0)

PlayerComposite.jvm_getControl_1 <- function(this, controlType) {
        return(JR.send(this$player, "jm_getControl_1", controlType))
}
JR.defineMethod(PlayerComposite.jclass, "jm_getControl_1", PlayerComposite.jvm_getControl_1)

PlayerComposite.jvm_getControls_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PlayerComposite.jclass, "jm_getControls_0", PlayerComposite.jvm_getControls_0)

PlayerComposite.jvm_setVolume_2 <- function(this, leftVolume, rightVolume) {
        controllable2 <- (this$player)
        JR.send(controllable2, "jm_setVolume_2", leftVolume, rightVolume)
}
JR.defineMethod(PlayerComposite.jclass, "jm_setVolume_2", PlayerComposite.jvm_setVolume_2)

PlayerComposite.jvm_getPlayerP_0 <- function(this) {
        return(this$player)
}
JR.defineMethod(PlayerComposite.jclass, "jm_getPlayerP_0", PlayerComposite.jvm_getPlayerP_0)



