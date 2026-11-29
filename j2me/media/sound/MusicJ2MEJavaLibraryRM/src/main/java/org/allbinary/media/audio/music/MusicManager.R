# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

MusicManager.jclass <- JR.newClass("MusicManager", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, commonSeps = NULL, basicArrayListUtil = NULL, gameTickTimeDelayHelper = NULL, playerStateUtil = NULL, timeDelayHelper = NULL, playerListener = NULL, PLAY = NULL, SONG = NULL, NEXT_SONG = NULL, STOPPING = NULL, ENDING = NULL, WAITING_FOR_MEDIA_TO_END = NULL, ALREADY_PLAYING = NULL, ALREADY_ENDED = NULL, songList = NULL, currentSongSound = NULL, nextSongSound = NULL, reset = FALSE, noDuration = FALSE, stopped = FALSE), FALSE)
MusicManager.jclinitDone <- FALSE
MusicManager.jclinit <- function() {
    if (!MusicManager.jclinitDone) {
        MusicManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MusicManager.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$playerStateUtil <- PlayerStateUtil.jm_getInstance_0()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(0)
    this$playerListener <- MusicManager_MusicManagerPlayerListener.jnew_1(this)
    this$PLAY <- "Play "
    this$SONG <- " for: "
    this$NEXT_SONG <- JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), " Song: ")
    this$STOPPING <- "Stopping Current Song: "
    this$ENDING <- "Ending Current Song: "
    this$WAITING_FOR_MEDIA_TO_END <- "Waiting for media to end"
    this$ALREADY_PLAYING <- "Already Playing: "
    this$ALREADY_ENDED <- "Last Song already ended: "
    invisible(NULL)
    this$currentSongSound <- NoSound.jm_getInstance_0()
    this$nextSongSound <- NoSound.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$stopped <- TRUE
    invisible(NULL)
}

MusicManager.jinit_2 <- function(this, musicServiceClass, songList) {
    JObject.jinit_0(this)
    MusicManager.jfields(this)
        this$songList <- songList
    invisible(this)
}
MusicManager.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MusicManager.jclass); MusicManager.jinit_2(this, jp1, jp2); this }

MusicManager.jvm_startNewSong_0 <- function(this) {
        if (JR.same(this$nextSongSound, NoSound.jm_getInstance_0())) {
            randomSongSound <- JR.send(this$basicArrayListUtil, "jm_getRandom_1", this$songList)
            JR.send(this, "jm_nextSong_3", randomSongSound, 0, 0)
        }
        JR.send(this, "jm_process_0")
}
JR.defineMethod(MusicManager.jclass, "jm_startNewSong_0", MusicManager.jvm_startNewSong_0)

MusicManager.jvm_nextSong_3 <- function(this, nextSongSound, leftVolume, rightVolume) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$NEXT_SONG), "jm_append_1", JR.send(nextSongSound, "jm_getResource_0"))), this, JR.get(this$commonStrings, "PROCESS"))
        this$nextSongSound <- nextSongSound
        JR.send(this, "jm_reset_0")
        this$stopped <- FALSE
}
JR.defineMethod(MusicManager.jclass, "jm_nextSong_3", MusicManager.jvm_nextSong_3)

MusicManager.jvm_reset_0 <- function(this) {
        this$reset <- TRUE
}
JR.defineMethod(MusicManager.jclass, "jm_reset_0", MusicManager.jvm_reset_0)

MusicManager.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (this$stopped) {
                return(invisible(NULL))
            }
            if (JR.send(this$songList, "jm_size_0") == 0) {
                return(invisible(NULL))
            }
            if ((JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime")) && !this$noDuration) || this$reset) {
                this$reset <- FALSE
                this$noDuration <- FALSE
                endingCurrentSongSound <- this$currentSongSound
                nextSongSound <- this$nextSongSound
                this$nextSongSound <- NoSound.jm_getInstance_0()
                if (JR.same(nextSongSound, NoSound.jm_getInstance_0())) {
                    this$currentSongSound <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getRandom_1", this$songList)
                } else {
                    this$currentSongSound <- nextSongSound
                }
                startingCurrentSongSound <- this$currentSongSound
                duration <- JR.send(this$currentSongSound, "jm_getDuration_0")
                JR.set(this$timeDelayHelper, "delay", JR.i32(duration))
                if (duration <= 0) {
                    NO_DURATION_FOR <- "No Duration for: "
                    PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", NO_DURATION_FOR), "jm_append_1", JR.send(this$currentSongSound, "jm_getResource_0"))), this, JR.get(this$commonStrings, "PROCESS"))
                    JR.send(JR.send(this$currentSongSound, "jm_getPlayerP_0"), "jm_addPlayerListener_1", this$playerListener)
                    this$noDuration <- TRUE
                }
                if (!JR.same(endingCurrentSongSound, NoSound.jm_getInstance_0())) {
                    if (JR.same(endingCurrentSongSound, startingCurrentSongSound) && JR.same(JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_getState_0"), Player.jstatic_STARTED())) {
                        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$ALREADY_PLAYING), "jm_append_1", JR.send(endingCurrentSongSound, "jm_getResource_0"))), this, JR.get(this$commonStrings, "PROCESS"))
                        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$STOPPING), "jm_append_1", JR.send(endingCurrentSongSound, "jm_getResource_0")), "jm_append_1", this$SONG), "jm_appendlong_1", duration)), this, JR.get(this$commonStrings, "PROCESS"))
                        JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_stop_0")
                        JR.send(this, "jm_waitForStateChange_2", endingCurrentSongSound, startingCurrentSongSound)
                    } else {
                        if (JR.same(JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_getState_0"), Player.jstatic_STARTED())) {
                            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$STOPPING), "jm_append_1", JR.send(endingCurrentSongSound, "jm_getResource_0")), "jm_append_1", this$SONG), "jm_appendlong_1", duration)), this, JR.get(this$commonStrings, "PROCESS"))
                            JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_stop_0")
                            JR.send(this, "jm_waitForStateChange_2", endingCurrentSongSound, startingCurrentSongSound)
                        } else {
                            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$ALREADY_ENDED), "jm_append_1", this$PLAY), "jm_append_1", JR.send(startingCurrentSongSound, "jm_getResource_0"))), this, JR.get(this$commonStrings, "PROCESS"))
                            if (AvianUtil.jm_isAvian_0()) {
                                JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_stop_0")
                                JR.send(JR.send(startingCurrentSongSound, "jm_getPlayerP_0"), "jm_stop_0")
                            }
                            JR.send(JR.send(startingCurrentSongSound, "jm_getPlayerP_0"), "jm_start_0")
                        }
                    }
                } else {
                    PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$PLAY), "jm_append_1", JR.send(this$currentSongSound, "jm_getResource_0")), "jm_append_1", this$SONG), "jm_appendlong_1", duration)), this, JR.get(this$commonStrings, "PROCESS"))
                    JR.send(JR.send(this$currentSongSound, "jm_getPlayerP_0"), "jm_start_0")
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            resource <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (!JR.same(this$currentSongSound, NoSound.jm_getInstance_0())) {
                resource <- JR.send(this$currentSongSound, "jm_getResource_0")
            }
            PreLogUtil.jm_putOE_4(JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(resource)), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MusicManager.jclass, "jm_process_0", MusicManager.jvm_process_0)

MusicManager.jvm_waitForStateChange_2 <- function(this, endingCurrentSongSound, startingCurrentSongSound) {
        while (JR.same(JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_getState_0"), Player.jstatic_STARTED())) {
            PreLogUtil.jm_put_3(this$WAITING_FOR_MEDIA_TO_END, this, JR.get(this$commonStrings, "PROCESS"))
            Thread.jm_sleep_1(100)
        }
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(this$playerStateUtil, "jm_convert_1", JR.send(JR.send(endingCurrentSongSound, "jm_getPlayerP_0"), "jm_getState_0"))), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", this$PLAY), "jm_append_1", JR.send(startingCurrentSongSound, "jm_getResource_0"))), this, JR.get(this$commonStrings, "PROCESS"))
        JR.send(JR.send(startingCurrentSongSound, "jm_getPlayerP_0"), "jm_start_0")
}
JR.defineMethod(MusicManager.jclass, "jm_waitForStateChange_2", MusicManager.jvm_waitForStateChange_2)

MusicManager.jvm_stop_0 <- function(this) {
        jcaught1 <- tryCatch({
            currentSongSound <- this$currentSongSound
            if (!JR.same(currentSongSound, NoSound.jm_getInstance_0())) {
                this$stopped <- TRUE
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$ENDING), "jm_append_1", JR.send(currentSongSound, "jm_getResource_0"))), this, JR.get(this$commonStrings, "PROCESS"))
                JR.send(JR.send(currentSongSound, "jm_getPlayerP_0"), "jm_stop_0")
            }
            JR.send(this$timeDelayHelper, "jm_setStartTime_1", 0)
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "END")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", currentSongSound))), this, JR.get(this$commonStrings, "END"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            resource <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (!JR.same(currentSongSound, NoSound.jm_getInstance_0())) {
                resource <- JR.send(currentSongSound, "jm_getResource_0")
            }
            PreLogUtil.jm_putOE_4(JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(resource)), this, JR.get(this$commonStrings, "END"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MusicManager.jclass, "jm_stop_0", MusicManager.jvm_stop_0)

#Handle Media ending for Avian
MusicManager_MusicManagerPlayerListener.jclass <- JR.newClass("MusicManager_MusicManagerPlayerListener", function() JObject.jclass, function() list(PlayerListener.jclass),
    list(musicManager = NULL), FALSE)
MusicManager_MusicManagerPlayerListener.jclinitDone <- FALSE
MusicManager_MusicManagerPlayerListener.jclinit <- function() {
    if (!MusicManager_MusicManagerPlayerListener.jclinitDone) {
        MusicManager_MusicManagerPlayerListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MusicManager_MusicManagerPlayerListener.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MusicManager_MusicManagerPlayerListener.jinit_1 <- function(this, musicManager) {
        JObject.jinit_0(this)
        MusicManager_MusicManagerPlayerListener.jfields(this)
            this$musicManager <- musicManager
        invisible(this)
}
MusicManager_MusicManagerPlayerListener.jnew_1 <- function(jp1) { this <- JR.newObject(MusicManager_MusicManagerPlayerListener.jclass); MusicManager_MusicManagerPlayerListener.jinit_1(this, jp1); this }

MusicManager_MusicManagerPlayerListener.jvm_playerUpdate_3 <- function(this, player, event, eventData) {
            PreLogUtil.jm_put_3(event, this, JR.get(JR.get(this$musicManager, "commonStrings"), "PROCESS"))
            if (JR.same(event, PlayerListener.jstatic_END_OF_MEDIA()) || JR.same(event, PlayerListener.jstatic_STOPPED()) || JR.same(event, PlayerListener.jstatic_CLOSED())) {
                JR.send(this$musicManager, "jm_reset_0")
            }
}
JR.defineMethod(MusicManager_MusicManagerPlayerListener.jclass, "jm_playerUpdate_3", MusicManager_MusicManagerPlayerListener.jvm_playerUpdate_3)




