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

PCClipWavPlayer.jclass <- JR.newClass("PCClipWavPlayer", function() BasicPlayer.jclass, function() list(LineListener.jclass),
    list(logUtil = NULL, audioInputStream = NULL, clip = NULL), FALSE)
PCClipWavPlayer.jclinitDone <- FALSE
PCClipWavPlayer.jclinit <- function() {
    if (!PCClipWavPlayer.jclinitDone) {
        PCClipWavPlayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PCClipWavPlayer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PCClipWavPlayer.jinit_1 <- function(this, inputStream) {
    BasicPlayer.jinit_0(this)
    PCClipWavPlayer.jfields(this)
        audioInputStream <- AudioInputStream.jnew_3(ByteArrayInputStream.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY")), NullAudioFormat.jstatic_NULL_AUDIO_FORMAT(), 0)
        clip <- NullClip.jnew_0()
        jcaught1 <- tryCatch({
            audioInputStream <- AudioSystem.jm_getAudioInputStream_1(inputStream)
            clip <- JR.send(this, "jm_create_1", audioInputStream)
            if (is.null(clip)) {
                JR.send(this$logUtil, "jm_put_4", "Clip was null", this, JR.get(this$commonStrings, "CONSTRUCTOR"), Exception.jnew_0())
                JR.throw(RuntimeException.jnew_0())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
        this$audioInputStream <- audioInputStream
        this$clip <- clip
    invisible(this)
}
PCClipWavPlayer.jnew_1 <- function(jp1) { this <- JR.newObject(PCClipWavPlayer.jclass); PCClipWavPlayer.jinit_1(this, jp1); this }

PCClipWavPlayer.jvm_close_0 <- function(this) {
        JR.send(MusicThreadPool.jm_getInstance_0(), "jm_runTask_1", local({
            jaclass <- JR.newClass("PCClipWavPlayer$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                jcaught1 <- tryCatch({
                    JR.send(this, "jm_close2_0")
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    PreLogUtil.jm_putOE_4(JR.get(JR.get(this, "commonStrings"), "EXCEPTION"), this, JR.get(JR.get(this, "commonStrings"), "PROCESS"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ARunnable.jinit_0(jself)
            jself
        }))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_close_0", PCClipWavPlayer.jvm_close_0)

PCClipWavPlayer.jvm_close2_0 <- function(this) {
        JR.send(this$clip, "jm_drain_0")
        JR.send(this$clip, "jm_flush_0")
        JR.send(this$clip, "jm_close_0")
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_close2_0", PCClipWavPlayer.jvm_close2_0)

PCClipWavPlayer.jvm_getContentType_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_getContentType_0", PCClipWavPlayer.jvm_getContentType_0)

PCClipWavPlayer.jvm_start_0 <- function(this) {
        JR.send(MusicThreadPool.jm_getInstance_0(), "jm_runTask_1", local({
            jaclass <- JR.newClass("PCClipWavPlayer$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                jcaught1 <- tryCatch({
                    JR.send(this, "jm_start2_0")
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    PreLogUtil.jm_putOE_4(JR.get(JR.get(this, "commonStrings"), "EXCEPTION"), this, JR.get(JR.get(this, "commonStrings"), "PROCESS"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ARunnable.jinit_0(jself)
            jself
        }))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_start_0", PCClipWavPlayer.jvm_start_0)

PCClipWavPlayer.jvm_start2_0 <- function(this) {
        JR.send(this$clip, "jm_setFramePosition_1", 0)
        JR.send(this$clip, "jm_loop_1", JR.send(this, "jm_getLoopCount_0"))
        JR.send(this$clip, "jm_start_0")
        JR.sendSuper(PCClipWavPlayer.jclass, this, "jm_start_0")
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_start2_0", PCClipWavPlayer.jvm_start2_0)

PCClipWavPlayer.jvm_create_1 <- function(this, audioInputStream) {
        clip <- AudioSystem.jm_getClip_0()
        JR.send(clip, "jm_addLineListener_1", this)
        JR.send(clip, "jm_open_1", audioInputStream)
        return(clip)
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_create_1", PCClipWavPlayer.jvm_create_1)

PCClipWavPlayer.jvm_stop_0 <- function(this) {
        JR.send(MusicThreadPool.jm_getInstance_0(), "jm_runTask_1", local({
            jaclass <- JR.newClass("PCClipWavPlayer$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                jcaught1 <- tryCatch({
                    JR.send(this, "jm_stop2_0")
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    PreLogUtil.jm_putOE_4(JR.get(JR.get(this, "commonStrings"), "EXCEPTION"), this, JR.get(JR.get(this, "commonStrings"), "PROCESS"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ARunnable.jinit_0(jself)
            jself
        }))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_stop_0", PCClipWavPlayer.jvm_stop_0)

PCClipWavPlayer.jvm_stop2_0 <- function(this) {
        JR.send(this$clip, "jm_stop_0")
        JR.sendSuper(PCClipWavPlayer.jclass, this, "jm_stop_0")
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_stop2_0", PCClipWavPlayer.jvm_stop2_0)

PCClipWavPlayer.jvm_getControl_1 <- function(this, controlType) {
        return(NullControl.jnew_0())
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_getControl_1", PCClipWavPlayer.jvm_getControl_1)

PCClipWavPlayer.jvm_getControls_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_getControls_0", PCClipWavPlayer.jvm_getControls_0)

PCClipWavPlayer.jvm_setVolume_2 <- function(this, leftVolume, rightVolume) {
        JR.send(this, "jm_setVolumeF_1", (leftVolume) / 100.0)
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_setVolume_2", PCClipWavPlayer.jvm_setVolume_2)

PCClipWavPlayer.jvm_getVolume_0 <- function(this) {
        masterGainFloatControl <- JR.send(this$clip, "jm_getControl_1", JR.get(FloatControl.jstatic_Type(), "MASTER_GAIN"))
        return(JR.f32(Math.jm_pow_2(10, JR.send(masterGainFloatControl, "jm_getValue_0") / 20)))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_getVolume_0", PCClipWavPlayer.jvm_getVolume_0)

PCClipWavPlayer.jvm_setVolumeF_1 <- function(this, volume) {
        if (volume < 0 || volume > 1) {
            JR.throw(IllegalArgumentException.jnew_1(JR.concat("Volume: ", JR.float(volume))))
        }
        masterGainFloatControl <- JR.send(this$clip, "jm_getControl_1", JR.get(FloatControl.jstatic_Type(), "MASTER_GAIN"))
        JR.send(masterGainFloatControl, "jm_setValue_1", 20 * JR.f32(Math.jm_log10_1(volume)))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_setVolumeF_1", PCClipWavPlayer.jvm_setVolumeF_1)

PCClipWavPlayer.jvm_getDuration_0 <- function(this) {
        return(JR.ldiv(JR.send(this$clip, "jm_getMicrosecondLength_0"), 1000))
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_getDuration_0", PCClipWavPlayer.jvm_getDuration_0)

PCClipWavPlayer.jvm_update_1 <- function(this, event) {
        if (JR.equals(JR.send(event, "jm_getType_0"), JR.get(LineEvent.jstatic_Type(), "STOP"))) {
            size <- JR.send(this$listenersList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                listener <- JR.send(this$listenersList, "jm_get_1", size)
                JR.send(listener, "jm_playerUpdate_3", this, PlayerListener.jstatic_END_OF_MEDIA(), NULL)
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(PCClipWavPlayer.jclass, "jm_update_1", PCClipWavPlayer.jvm_update_1)



