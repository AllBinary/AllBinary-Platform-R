# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

MusicManager.jclass <- JR.newClass("MusicManager", function() JObject.jclass, function() list(),
    list(PLAY = NULL, FOR = NULL, commonStrings = NULL, musicStrings = NULL, commonStateStrings = NULL, basicArrayListUtil = NULL, resourceUtil = NULL, androidServicesUtil = NULL, gameTickTimeDelayHelper = NULL, timeDelayHelper = NULL, timeDelayHelper2 = NULL, songList = NULL, currentSongSound = NULL, nextSongSound = NULL, leftVolume = 0, rightVolume = 0, musicServiceClass = NULL, currentIntent = NULL), FALSE)
MusicManager.jclinitDone <- FALSE
MusicManager.jclinit <- function() {
    if (!MusicManager.jclinitDone) {
        MusicManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MusicManager.jfields <- function(this) {
    this$PLAY <- "Play "
    this$FOR <- " for: "
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$musicStrings <- MusicStrings.jm_getInstance_0()
    this$commonStateStrings <- CommonStateStrings.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    this$resourceUtil <- ResourceUtil.jm_getInstance_0()
    this$androidServicesUtil <- AndroidServicesUtil.jm_getInstance_0()
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(0)
    this$timeDelayHelper2 <- TimeDelayHelper.jnew_1(1200)
    invisible(NULL)
    this$currentSongSound <- NoSound.jm_getInstance_0()
    this$nextSongSound <- NoSound.jm_getInstance_0()
    this$leftVolume <- 100
    this$rightVolume <- 100
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MusicManager.jinit_2 <- function(this, musicServiceClass, songList) {
    JObject.jinit_0(this)
    MusicManager.jfields(this)
        PreLogUtil.jm_put_3(JR.concat(JR.str(JR.get(this$commonStateStrings, "CONTEXT")), JR.str(JR.send(this$resourceUtil, "jm_getContext_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$musicServiceClass <- musicServiceClass
        this$currentIntent <- Intent.jnew_2(JR.send(this$resourceUtil, "jm_getContext_0"), musicServiceClass)
        this$songList <- songList
    invisible(this)
}
MusicManager.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MusicManager.jclass); MusicManager.jinit_2(this, jp1, jp2); this }

MusicManager.jvm_nextSong_3 <- function(this, nextSongSound, leftVolume, rightVolume) {
        if (is.null(nextSongSound)) {
            nextSongSound <- NoSound.jm_getInstance_0()
        }
        this$nextSongSound <- nextSongSound
        this$leftVolume <- leftVolume
        this$rightVolume <- rightVolume
        JR.send(this, "jm_reset_0")
}
JR.defineMethod(MusicManager.jclass, "jm_nextSong_3", MusicManager.jvm_nextSong_3)

MusicManager.jvm_reset_0 <- function(this) {
        JR.set(this$timeDelayHelper, "delay", 0)
}
JR.defineMethod(MusicManager.jclass, "jm_reset_0", MusicManager.jvm_reset_0)

MusicManager.jvm_process_0 <- function(this) {
        if (JR.send(this$songList, "jm_size_0") == 0) {
            return(invisible(NULL))
        }
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            JR.send(this, "jm_startNewSong_0")
            return(invisible(NULL))
        }
        if (JR.send(this$timeDelayHelper2, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            if (JR.send(this$androidServicesUtil, "jm_isServiceRunning_1", JR.send(this$musicServiceClass, "jm_getName_0"))) {
                invisible(NULL)
            } else {
                JR.send(this, "jm_startNewSong_0")
            }
        }
}
JR.defineMethod(MusicManager.jclass, "jm_process_0", MusicManager.jvm_process_0)

MusicManager.jvm_show_0 <- function(this) {
        {
            index <- JR.send(this$songList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            sound <- JR.send(this$songList, "jm_get_1", index)
            duration <- JR.send(sound, "jm_getDuration_0")
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$PLAY), "jm_append_1", JR.send(sound, "jm_getResource_0")), "jm_append_1", this$FOR), "jm_appendlong_1", duration)), this, JR.get(this$commonStrings, "PROCESS"))
            }
        }
}
JR.defineMethod(MusicManager.jclass, "jm_show_0", MusicManager.jvm_show_0)

MusicManager.jvm_startNewSong_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this$resourceUtil, "jm_getContext_0"), "jm_stopService_1", this$currentIntent)
            if (JR.same(this$nextSongSound, NoSound.jm_getInstance_0())) {
                this$currentSongSound <- JR.send(this$basicArrayListUtil, "jm_getRandom_1", this$songList)
            } else {
                this$currentSongSound <- this$nextSongSound
                this$nextSongSound <- NoSound.jm_getInstance_0()
            }
            duration <- JR.send(this$currentSongSound, "jm_getDuration_0")
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$PLAY), "jm_append_1", JR.send(this$currentSongSound, "jm_getResource_0")), "jm_append_1", this$FOR), "jm_appendlong_1", duration)), this, JR.get(this$commonStrings, "PROCESS"))
            JR.set(this$timeDelayHelper, "delay", JR.i32(duration))
            JR.send(this$currentIntent, "jm_putExtra_2", JR.get(this$musicStrings, "SONG_EXTRA"), JR.send(JR.send(this$resourceUtil, "jm_getResourceId_1", JR.send(this$currentSongSound, "jm_getResource_0")), "jm_intValue_0"))
            JR.send(this$currentIntent, "jm_putExtra_2", JR.get(this$musicStrings, "LEFT_VOLUME"), this$leftVolume)
            JR.send(this$currentIntent, "jm_putExtra_2", JR.get(this$musicStrings, "RIGHT_VOLUME"), this$rightVolume)
            JR.send(JR.send(this$resourceUtil, "jm_getContext_0"), "jm_startService_1", this$currentIntent)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            resource <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (!is.null(this$currentSongSound)) {
                resource <- JR.send(this$currentSongSound, "jm_getResource_0")
            }
            PreLogUtil.jm_putOE_4(JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(resource)), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MusicManager.jclass, "jm_startNewSong_0", MusicManager.jvm_startNewSong_0)

MusicManager.jvm_stop_0 <- function(this) {
        JR.send(JR.send(this$resourceUtil, "jm_getContext_0"), "jm_stopService_1", this$currentIntent)
}
JR.defineMethod(MusicManager.jclass, "jm_stop_0", MusicManager.jvm_stop_0)

MusicManager.jm_pause_2 <- function(activity, musicServiceClass) {
        commonStateStrings <- CommonStateStrings.jm_getInstance_0()
        musicPauseIntent <- Intent.jnew_2(activity, musicServiceClass)
        JR.send(musicPauseIntent, "jm_putExtra_2", JR.get(commonStateStrings, "ON_START_COMMAND"), 1)
        JR.send(activity, "jm_startService_1", musicPauseIntent)
}

MusicManager.jm_resume_2 <- function(activity, musicServiceClass) {
        if (JR.send(AndroidServicesUtil.jm_getInstance_0(), "jm_isServiceRunning_1", JR.send(musicServiceClass, "jm_getName_0"))) {
            commonStateStrings <- CommonStateStrings.jm_getInstance_0()
            musicResumeIntent <- Intent.jnew_2(activity, musicServiceClass)
            JR.send(musicResumeIntent, "jm_putExtra_2", JR.get(commonStateStrings, "ON_START_COMMAND"), 2)
            JR.send(activity, "jm_startService_1", musicResumeIntent)
        }
}



