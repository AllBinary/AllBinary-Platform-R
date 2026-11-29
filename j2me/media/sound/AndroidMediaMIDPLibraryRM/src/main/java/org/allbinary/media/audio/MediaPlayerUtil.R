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

MediaPlayerUtil.jclass <- JR.newClass("MediaPlayerUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
MediaPlayerUtil.jcell_instance <- NULL
MediaPlayerUtil.jclinitDone <- FALSE
MediaPlayerUtil.jclinit <- function() {
    if (!MediaPlayerUtil.jclinitDone) {
        MediaPlayerUtil.jclinitDone <<- TRUE
        MediaPlayerUtil.jcell_instance <<- MediaPlayerUtil.jnew_0()
    }
    invisible(NULL)
}
MediaPlayerUtil.jstatic_instance <- function() { MediaPlayerUtil.jclinit(); MediaPlayerUtil.jcell_instance }
MediaPlayerUtil.jsetstatic_instance <- function(jvalue) { MediaPlayerUtil.jclinit(); MediaPlayerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MediaPlayerUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
MediaPlayerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MediaPlayerUtil.jfields(this)
    invisible(this)
}
MediaPlayerUtil.jnew_0 <- function() { this <- JR.newObject(MediaPlayerUtil.jclass); MediaPlayerUtil.jinit_0(this); this }

MediaPlayerUtil.jm_getInstance_0 <- function() {
        return(MediaPlayerUtil.jstatic_instance())
}

MediaPlayerUtil.jvm_waitForMediaPlayer_1 <- function(this, mediaPlayer) {
        MESSAGE <- "Not Stopped Waiting"
        METHOD_NAME <- "wait"
        index <- 0
        while (JR.send(mediaPlayer, "jm_isPlaying_0") && index < 50) {
            JR.send(this$logUtil, "jm_putF_3", MESSAGE, this, METHOD_NAME)
            Thread.jm_sleep_1(100)
            index <- JR.i32(index + 1)
        }
}
JR.defineMethod(MediaPlayerUtil.jclass, "jm_waitForMediaPlayer_1", MediaPlayerUtil.jvm_waitForMediaPlayer_1)



