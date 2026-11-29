# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

BaseMusicService.jclass <- JR.newClass("BaseMusicService", function() Service.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, commonStateStrings = NULL, ALREADY_PLAYING = NULL, WAITING_FOR_MUSIC_TO_END = NULL, player = NULL, songId = 0, leftVolume = 0, rightVolume = 0), FALSE)
BaseMusicService.jclinitDone <- FALSE
BaseMusicService.jclinit <- function() {
    if (!BaseMusicService.jclinitDone) {
        BaseMusicService.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseMusicService.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonStateStrings <- CommonStateStrings.jm_getInstance_0()
    this$ALREADY_PLAYING <- "This is one song per music service"
    this$WAITING_FOR_MUSIC_TO_END <- "Waiting for music to end"
    this$player <- NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()
    this$songId <- JR.i32(-1)
    this$leftVolume <- JR.i32(-1)
    this$rightVolume <- JR.i32(-1)
    invisible(NULL)
}
BaseMusicService.jinit_0 <- function(this) {
    Service.jinit_0(this)
    BaseMusicService.jfields(this)
    invisible(this)
}
BaseMusicService.jnew_0 <- function() { this <- JR.newObject(BaseMusicService.jclass); BaseMusicService.jinit_0(this); this }

BaseMusicService.jvm_onBind_1 <- function(this, intent) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "BIND"))
        return(NULL)
}
JR.defineMethod(BaseMusicService.jclass, "jm_onBind_1", BaseMusicService.jvm_onBind_1)

BaseMusicService.jvm_onCreate_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "CREATE"))
}
JR.defineMethod(BaseMusicService.jclass, "jm_onCreate_0", BaseMusicService.jvm_onCreate_0)

BaseMusicService.jvm_onDestroy_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "DESTROY"))
        if (!JR.same(this$player, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER())) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "PAUSE"))
            JR.send(this$player, "jm_stop_0")
            JR.send(this$player, "jm_reset_0")
            JR.send(this$player, "jm_release_0")
        }
}
JR.defineMethod(BaseMusicService.jclass, "jm_onDestroy_0", BaseMusicService.jvm_onDestroy_0)

BaseMusicService.jvm_pause_0 <- function(this) {
        if (!JR.same(this$player, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER())) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "PAUSE"))
            JR.send(this$player, "jm_pause_0")
        }
}
JR.defineMethod(BaseMusicService.jclass, "jm_pause_0", BaseMusicService.jvm_pause_0)

BaseMusicService.jvm_resume_0 <- function(this) {
        if (!JR.same(this$player, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) && !JR.send(this$player, "jm_isPlaying_0")) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "RESUME"))
            JR.send(this$player, "jm_start_0")
        }
}
JR.defineMethod(BaseMusicService.jclass, "jm_resume_0", BaseMusicService.jvm_resume_0)

BaseMusicService.jvm_start_0 <- function(this) {
        this$player <- MediaPlayer.jm_create_2(this, this$songId)
        JR.send(this$player, "jm_setVolume_2", (this$leftVolume) / 100.0, (this$rightVolume) / 100.0)
        JR.send(this$player, "jm_setLooping_1", FALSE)
        JR.send(this$player, "jm_start_0")
}
JR.defineMethod(BaseMusicService.jclass, "jm_start_0", BaseMusicService.jvm_start_0)

BaseMusicService.jvm_onStart_2 <- function(this, intent, startid) {
        JR.send(this, "jm_onStartCommandIntent_1", intent)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "START"))
}
JR.defineMethod(BaseMusicService.jclass, "jm_onStart_2", BaseMusicService.jvm_onStart_2)

BaseMusicService.jvm_onStartCommand_3 <- function(this, intent, flags, startId) {
        JR.send(this, "jm_onStartCommandIntent_1", intent)
        return(Service.jstatic_START_STICKY())
}
JR.defineMethod(BaseMusicService.jclass, "jm_onStartCommand_3", BaseMusicService.jvm_onStartCommand_3)

BaseMusicService.jvm_onStartCommandIntent_1 <- function(this, intent) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStateStrings, "ON_START_COMMAND"))
        musicStrings <- MusicStrings.jm_getInstance_0()
        if (!is.null(intent)) {
            command <- JR.send(intent, "jm_getIntExtra_2", JR.get(this$commonStateStrings, "ON_START_COMMAND"), JR.i32(-1))
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "COMMAND_LABEL")), JR.str(command)), this, JR.get(this$commonStateStrings, "ON_START_COMMAND"))
            if (command == 1) {
                JR.send(this, "jm_pause_0")
                return(invisible(NULL))
            } else if (command == 2) {
                JR.send(this, "jm_resume_0")
                return(invisible(NULL))
            } else {
                this$songId <- JR.send(intent, "jm_getIntExtra_2", JR.get(musicStrings, "SONG_EXTRA"), JR.i32(-1))
                this$leftVolume <- JR.send(intent, "jm_getIntExtra_2", JR.get(musicStrings, "LEFT_VOLUME"), JR.i32(-1))
                this$rightVolume <- JR.send(intent, "jm_getIntExtra_2", JR.get(musicStrings, "RIGHT_VOLUME"), JR.i32(-1))
            }
        } else {
            JR.throw(RuntimeException.jnew_1("Started service without intent"))
        }
        if (this$songId != JR.i32(-1)) {
            System.jm_gc_0()
            if (!JR.same(this$player, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) && JR.send(this$player, "jm_isPlaying_0")) {
                player <- this$player
                JR.send(this$logUtil, "jm_putF_3", this$ALREADY_PLAYING, this, JR.get(this$commonStateStrings, "ON_START_COMMAND"))
                runnable <- BaseMusicService_MusicRunnable.jnew_3(this, player, intent)
                thread <- Thread.jnew_1(runnable)
                JR.send(thread, "jm_start_0")
                return(invisible(NULL))
            }
            JR.send(this, "jm_start_0")
        }
}
JR.defineMethod(BaseMusicService.jclass, "jm_onStartCommandIntent_1", BaseMusicService.jvm_onStartCommandIntent_1)

#A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
BaseMusicService_MusicRunnable.jclass <- JR.newClass("BaseMusicService_MusicRunnable", function() ARunnable.jclass, function() list(),
    list(baseMusicService = NULL, player = NULL, intent = NULL), FALSE)
BaseMusicService_MusicRunnable.jclinitDone <- FALSE
BaseMusicService_MusicRunnable.jclinit <- function() {
    if (!BaseMusicService_MusicRunnable.jclinitDone) {
        BaseMusicService_MusicRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseMusicService_MusicRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BaseMusicService_MusicRunnable.jinit_3 <- function(this, baseMusicService, player, intent) {
        ARunnable.jinit_0(this)
        BaseMusicService_MusicRunnable.jfields(this)
            this$baseMusicService <- baseMusicService
            this$player <- player
            this$intent <- intent
        invisible(this)
}
BaseMusicService_MusicRunnable.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BaseMusicService_MusicRunnable.jclass); BaseMusicService_MusicRunnable.jinit_3(this, jp1, jp2, jp3); this }

BaseMusicService_MusicRunnable.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            commonStateStrings <- CommonStateStrings.jm_getInstance_0()
            jcaught1 <- tryCatch({
                while (JR.send(this$player, "jm_isPlaying_0")) {
                    JR.send(logUtil, "jm_putF_3", JR.get(this$baseMusicService, "WAITING_FOR_MUSIC_TO_END"), this, JR.get(commonStateStrings, "ON_START_COMMAND"))
                    Thread.jm_sleep_1(1200)
                }
                JR.send(this$baseMusicService, "jm_onStartCommandIntent_1", this$intent)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStateStrings, "ON_START_COMMAND"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(BaseMusicService_MusicRunnable.jclass, "jm_run_0", BaseMusicService_MusicRunnable.jvm_run_0)




