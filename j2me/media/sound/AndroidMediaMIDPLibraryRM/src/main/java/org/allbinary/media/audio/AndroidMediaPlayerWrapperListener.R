# Generated Code Do Not Modify
# package org.allbinary.media.audio

AndroidMediaPlayerWrapperListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, androidMediaPlayerWrapper = NULL, mOnBufferingUpdateListener = NULL, mOnPreparedListener = NULL, mOnErrorListener = NULL, mOnCompletionListener = NULL), FALSE)
AndroidMediaPlayerWrapperListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$androidMediaPlayerWrapper <- AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER()
    this$mOnBufferingUpdateListener <- AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jnew_1(this)
    this$mOnPreparedListener <- AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jnew_1(this)
    this$mOnErrorListener <- AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jnew_1(this)
    this$mOnCompletionListener <- AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jnew_1(this)
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener.jinit_1 <- function(this, androidMediaPlayerWrapper) {
    JObject.jinit_0(this)
    AndroidMediaPlayerWrapperListener.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            this$androidMediaPlayerWrapper <- androidMediaPlayerWrapper
            mediaPlayer <- JR.send(androidMediaPlayerWrapper, "jm_getMediaPlayer_0")
            JR.send(mediaPlayer, "jm_setOnCompletionListener_1", this$mOnCompletionListener)
            JR.send(mediaPlayer, "jm_setOnBufferingUpdateListener_1", this$mOnBufferingUpdateListener)
            JR.send(mediaPlayer, "jm_setOnPreparedListener_1", this$mOnPreparedListener)
            JR.send(mediaPlayer, "jm_setOnErrorListener_1", this$mOnErrorListener)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
AndroidMediaPlayerWrapperListener.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidMediaPlayerWrapperListener.jclass); AndroidMediaPlayerWrapperListener.jinit_1(this, jp1); this }

AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener", function() JObject.jclass, function() list(MediaPlayer_OnBufferingUpdateListener.jclass),
    list(), FALSE)
AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jfields <- function(this) {
    invisible(NULL)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jfields(this)
    invisible(this)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jnew_0 <- function() { this <- JR.newObject(AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclass); AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_0(this); this }

AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jvm_onBufferingUpdate_2 <- function(this, mediaPlayer, i) {
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclass, "jm_onBufferingUpdate_2", AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jvm_onBufferingUpdate_2)


AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener", function() JObject.jclass, function() list(MediaPlayer_OnPreparedListener.jclass),
    list(), FALSE)
AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jfields <- function(this) {
    invisible(NULL)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jfields(this)
    invisible(this)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jnew_0 <- function() { this <- JR.newObject(AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclass); AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_0(this); this }

AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jvm_onPrepared_1 <- function(this, mp) {
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclass, "jm_onPrepared_1", AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jvm_onPrepared_1)


AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener", function() JObject.jclass, function() list(MediaPlayer_OnErrorListener.jclass),
    list(), FALSE)
AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jfields <- function(this) {
    invisible(NULL)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jfields(this)
    invisible(this)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jnew_0 <- function() { this <- JR.newObject(AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclass); AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_0(this); this }

AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jvm_onError_3 <- function(this, mp, what, extra) {
            return(FALSE)
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclass, "jm_onError_3", AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jvm_onError_3)


AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener", function() JObject.jclass, function() list(MediaPlayer_OnCompletionListener.jclass),
    list(), FALSE)
AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jfields <- function(this) {
    invisible(NULL)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jfields(this)
    invisible(this)
}
AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jnew_0 <- function() { this <- JR.newObject(AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclass); AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_0(this); this }

AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jvm_onCompletion_1 <- function(this, mp) {
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclass, "jm_onCompletion_1", AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jvm_onCompletion_1)


AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener", function() AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclass, function() list(),
    list(ON_BUFFERING_UPDATE = NULL, androidMediaPlayerWrapperListener = NULL), FALSE)
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jfields <- function(this) {
    this$ON_BUFFERING_UPDATE <- "onBufferingUpdate()"
    invisible(NULL)
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_1 <- function(this, androidMediaPlayerWrapperListener) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_0(this)
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jfields(this)
            this$androidMediaPlayerWrapperListener <- androidMediaPlayerWrapperListener
        invisible(this)
}
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclass); AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_1(this, jp1); this }

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jvm_onBufferingUpdate_2 <- function(this, mediaPlayer, i) {
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Update buffer: "), "jm_appendint_1", i), "jm_append_1", "%")), this, this$ON_BUFFERING_UPDATE)
            JR.send(JR.get(this$androidMediaPlayerWrapperListener, "androidMediaPlayerWrapper"), "jm_update_1", PlayerListener.jstatic_DEVICE_UNAVAILABLE())
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclass, "jm_onBufferingUpdate_2", AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jvm_onBufferingUpdate_2)


AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener", function() AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclass, function() list(),
    list(ON_PREPARE = NULL, androidMediaPlayerWrapperListener = NULL), FALSE)
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jfields <- function(this) {
    this$ON_PREPARE <- "onPrepare()"
    invisible(NULL)
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_1 <- function(this, androidMediaPlayerWrapperListener) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_0(this)
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jfields(this)
            this$androidMediaPlayerWrapperListener <- androidMediaPlayerWrapperListener
        invisible(this)
}
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclass); AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_1(this, jp1); this }

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jvm_onPrepared_1 <- function(this, mp) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, this$ON_PREPARE)
            JR.send(JR.get(this$androidMediaPlayerWrapperListener, "androidMediaPlayerWrapper"), "jm_update_1", PlayerListener.jstatic_DEVICE_AVAILABLE())
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclass, "jm_onPrepared_1", AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jvm_onPrepared_1)


AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener", function() AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclass, function() list(),
    list(ON_ERROR = NULL, androidMediaPlayerWrapperListener = NULL), FALSE)
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jfields <- function(this) {
    this$ON_ERROR <- "onError()"
    invisible(NULL)
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_1 <- function(this, androidMediaPlayerWrapperListener) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_0(this)
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jfields(this)
            this$androidMediaPlayerWrapperListener <- androidMediaPlayerWrapperListener
        invisible(this)
}
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclass); AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_1(this, jp1); this }

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jvm_onError_3 <- function(this, mp, what, extra) {
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", "What: "), "jm_appendint_1", what), "jm_append_1", " Extra: "), "jm_appendint_1", extra)), this, this$ON_ERROR)
            JR.send(JR.get(this$androidMediaPlayerWrapperListener, "androidMediaPlayerWrapper"), "jm_update_1", PlayerListener.jstatic_ERROR())
            return(TRUE)
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclass, "jm_onError_3", AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jvm_onError_3)


AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclass <- JR.newClass("AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener", function() AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclass, function() list(),
    list(ON_COMPLETE = NULL, androidMediaPlayerWrapperListener = NULL), FALSE)
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclinitDone <- FALSE
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclinit <- function() {
    if (!AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclinitDone) {
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jfields <- function(this) {
    this$ON_COMPLETE <- "onComplete()"
    invisible(NULL)
    invisible(NULL)
}

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_1 <- function(this, androidMediaPlayerWrapperListener) {
        AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_0(this)
        AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jfields(this)
            this$androidMediaPlayerWrapperListener <- androidMediaPlayerWrapperListener
        invisible(this)
}
AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclass); AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_1(this, jp1); this }

AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jvm_onCompletion_1 <- function(this, mp) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, this$ON_COMPLETE)
            JR.send(JR.get(this$androidMediaPlayerWrapperListener, "androidMediaPlayerWrapper"), "jm_update_1", PlayerListener.jstatic_END_OF_MEDIA())
}
JR.defineMethod(AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclass, "jm_onCompletion_1", AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jvm_onCompletion_1)




