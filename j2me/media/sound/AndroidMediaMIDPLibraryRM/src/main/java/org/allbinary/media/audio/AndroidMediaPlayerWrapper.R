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

AndroidMediaPlayerWrapper.jclass <- JR.newClass("AndroidMediaPlayerWrapper", function() BasicPlayer.jclass, function() list(),
    list(logUtil = NULL, mediaPlayer = NULL), FALSE)
AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER <- NULL
AndroidMediaPlayerWrapper.jclinitDone <- FALSE
AndroidMediaPlayerWrapper.jclinit <- function() {
    if (!AndroidMediaPlayerWrapper.jclinitDone) {
        AndroidMediaPlayerWrapper.jclinitDone <<- TRUE
        AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER <<- AndroidMediaPlayerWrapper.jm_createPlayerWrapper_0()
    }
    invisible(NULL)
}
AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER <- function() { AndroidMediaPlayerWrapper.jclinit(); AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER }
AndroidMediaPlayerWrapper.jsetstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER <- function(jvalue) { AndroidMediaPlayerWrapper.jclinit(); AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER <<- jvalue; invisible(jvalue) }

AndroidMediaPlayerWrapper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$mediaPlayer <- NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()
    invisible(NULL)
}

AndroidMediaPlayerWrapper.jinit_1 <- function(this, resource) {
    BasicPlayer.jinit_0(this)
    AndroidMediaPlayerWrapper.jfields(this)
        jcaught1 <- tryCatch({
            if (JR.same(resource, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))) {
                invisible(NULL)
            } else {
                resourceUtil <- ResourceUtil.jm_getInstance_0()
                mediaPlayer <- MediaPlayer.jm_create_2(JR.send(resourceUtil, "jm_getContext_0"), JR.send(JR.send(resourceUtil, "jm_getResourceId_1", resource), "jm_intValue_0"))
                if (is.null(mediaPlayer)) {
                    JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Failed to create media player for: "), "jm_append_1", resource), "jm_append_1", " with id: "), "jm_append_1", JR.toString(JR.send(resourceUtil, "jm_getResourceId_1", resource))))))
                }
                JR.send(this, "jm_setMediaPlayer_1", mediaPlayer)
                JR.send(this$mediaPlayer, "jm_setLooping_1", FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(resource)), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
AndroidMediaPlayerWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidMediaPlayerWrapper.jclass); AndroidMediaPlayerWrapper.jinit_1(this, jp1); this }

AndroidMediaPlayerWrapper.jm_createPlayerWrapper_0 <- function() {
        jcaught1 <- tryCatch({
            return(AndroidMediaPlayerWrapper.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

AndroidMediaPlayerWrapper.jvm_setLoopCount_1 <- function(this, count) {
        JR.sendSuper(AndroidMediaPlayerWrapper.jclass, this, "jm_setLoopCount_1", count)
        if (!JR.same(this$mediaPlayer, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) && !is.null(this$mediaPlayer)) {
            if (count == 0) {
                JR.send(this$mediaPlayer, "jm_setLooping_1", FALSE)
            } else {
                invisible(NULL)
            }
        }
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_setLoopCount_1", AndroidMediaPlayerWrapper.jvm_setLoopCount_1)

AndroidMediaPlayerWrapper.jvm_addPlayerListener_1 <- function(this, playerListener) {
        JR.sendSuper(AndroidMediaPlayerWrapper.jclass, this, "jm_addPlayerListener_1", playerListener)
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_addPlayerListener_1", AndroidMediaPlayerWrapper.jvm_addPlayerListener_1)

AndroidMediaPlayerWrapper.jvm_removePlayerListener_1 <- function(this, playerListener) {
        JR.sendSuper(AndroidMediaPlayerWrapper.jclass, this, "jm_removePlayerListener_1", playerListener)
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_removePlayerListener_1", AndroidMediaPlayerWrapper.jvm_removePlayerListener_1)

AndroidMediaPlayerWrapper.jvm_getState_0 <- function(this) {
        if (JR.send(this$mediaPlayer, "jm_isPlaying_0")) {
            return(Player.jstatic_STARTED())
        } else {
            return(Player.jstatic_PREFETCHED())
        }
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_getState_0", AndroidMediaPlayerWrapper.jvm_getState_0)

AndroidMediaPlayerWrapper.jvm_close_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$mediaPlayer, "jm_release_0")
            this$mediaPlayer <- NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CLOSE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_close_0", AndroidMediaPlayerWrapper.jvm_close_0)

AndroidMediaPlayerWrapper.jvm_start_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this$mediaPlayer, "jm_isPlaying_0")) {
                JR.send(this$mediaPlayer, "jm_pause_0")
                JR.send(this$mediaPlayer, "jm_seekTo_1", 0)
            }
            JR.send(this$mediaPlayer, "jm_start_0")
            JR.sendSuper(AndroidMediaPlayerWrapper.jclass, this, "jm_start_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "START_METHOD_NAME"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_start_0", AndroidMediaPlayerWrapper.jvm_start_0)

AndroidMediaPlayerWrapper.jvm_stop_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$mediaPlayer, "jm_stop_0")
            JR.send(this$mediaPlayer, "jm_prepare_0")
            JR.sendSuper(AndroidMediaPlayerWrapper.jclass, this, "jm_stop_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "stop", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_stop_0", AndroidMediaPlayerWrapper.jvm_stop_0)

AndroidMediaPlayerWrapper.jvm_update_1 <- function(this, event) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("LineEvent: ", JR.str(event)), this, JR.get(this$commonStrings, "UPDATE"))
        size <- JR.send(this$listenersList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            listener <- JR.aget(JR.get(this$listenersList, "objectArray"), index)
            JR.send(listener, "jm_playerUpdate_3", this, event, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_update_1", AndroidMediaPlayerWrapper.jvm_update_1)

AndroidMediaPlayerWrapper.jvm_setVolume_2 <- function(this, leftVolume, rightVolume) {
        JR.send(this$mediaPlayer, "jm_setVolume_2", (leftVolume) / 100.0, (rightVolume) / 100.0)
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_setVolume_2", AndroidMediaPlayerWrapper.jvm_setVolume_2)

AndroidMediaPlayerWrapper.jvm_getDuration_0 <- function(this) {
        return(JR.send(this$mediaPlayer, "jm_getDuration_0"))
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_getDuration_0", AndroidMediaPlayerWrapper.jvm_getDuration_0)

AndroidMediaPlayerWrapper.jvm_setMediaPlayer_1 <- function(this, mediaPlayer) {
        this$mediaPlayer <- mediaPlayer
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_setMediaPlayer_1", AndroidMediaPlayerWrapper.jvm_setMediaPlayer_1)

AndroidMediaPlayerWrapper.jvm_getMediaPlayer_0 <- function(this) {
        return(this$mediaPlayer)
}
JR.defineMethod(AndroidMediaPlayerWrapper.jclass, "jm_getMediaPlayer_0", AndroidMediaPlayerWrapper.jvm_getMediaPlayer_0)



