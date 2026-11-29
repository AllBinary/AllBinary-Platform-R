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

#AndroidMediaMIDPLibrary
AllBinaryMediaManager.jclass <- JR.newClass("AllBinaryMediaManager", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryMediaManager.jcell_THIS <- NULL
AllBinaryMediaManager.jcell_mostUsedTotal <- 0
AllBinaryMediaManager.jclinitDone <- FALSE
AllBinaryMediaManager.jclinit <- function() {
    if (!AllBinaryMediaManager.jclinitDone) {
        AllBinaryMediaManager.jclinitDone <<- TRUE
        AllBinaryMediaManager.jcell_THIS <<- "AllBinaryMediaManagerAndroid"
        AllBinaryMediaManager.jcell_mostUsedTotal <<- 0
    }
    invisible(NULL)
}
AllBinaryMediaManager.jstatic_THIS <- function() { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_THIS }
AllBinaryMediaManager.jsetstatic_THIS <- function(jvalue) { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_THIS <<- jvalue; invisible(jvalue) }
AllBinaryMediaManager.jstatic_mostUsedTotal <- function() { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_mostUsedTotal }
AllBinaryMediaManager.jsetstatic_mostUsedTotal <- function(jvalue) { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_mostUsedTotal <<- jvalue; invisible(jvalue) }

AllBinaryMediaManager.jfields <- function(this) {
    invisible(NULL)
}

AllBinaryMediaManager.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryMediaManager.jfields(this)
    invisible(this)
}
AllBinaryMediaManager.jnew_0 <- function() { this <- JR.newObject(AllBinaryMediaManager.jclass); AllBinaryMediaManager.jinit_0(this); this }

AllBinaryMediaManager.jm_isMuted_0 <- function() {
        return(FALSE)
}

AllBinaryMediaManager.jm_setMuted_1 <- function(aMuted) {
}

AllBinaryMediaManager.jm_update_0 <- function() {
        return(TRUE)
}

AllBinaryMediaManager.jm_init_1 <- function(soundsFactoryInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonString <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.get(commonString, "START"), AllBinaryMediaManager.jstatic_THIS(), JR.get(commonString, "INIT"))
        AllBinaryMediaManager.jm_shutdown_1(soundsFactoryInterface)
        JR.send(ProgressCanvasFactory.jm_getInstance_0(), "jm_addNormalPortion_2", 50, "Media Manager")
        JR.send(TsUtil.jm_getInstance_0(), "jm_gc_0")
        JR.send(Sounds.jnew_1(soundsFactoryInterface), "jm_init_0")
        JR.send(logUtil, "jm_putF_3", JR.get(commonString, "END"), AllBinaryMediaManager.jstatic_THIS(), JR.get(commonString, "INIT"))
}

AllBinaryMediaManager.jm_shutdown_1 <- function(soundsFactoryInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonString <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.get(commonString, "START"), AllBinaryMediaManager.jstatic_THIS(), "shutdown")
        if (JR.send(soundsFactoryInterface, "jm_isInitialized_0")) {
            JR.send(Sounds.jnew_1(soundsFactoryInterface), "jm_stopAll_0")
            soundInterfaceArray <- JR.send(soundsFactoryInterface, "jm_getSoundInterfaceArray_0")
            player <- NULL
            player2 <- NULL
            androidMediaPlayerWrapper <- NULL
            {
                i <- 0
                while (i < JR.alength(soundInterfaceArray)) {
                if (!is.null(JR.aget(soundInterfaceArray, i))) {
                    player <- JR.send(JR.aget(soundInterfaceArray, i), "jm_getPlayerP_0")
                    if (!is.null(player)) {
                        player2 <- JR.send((player), "jm_getPlayerP_0")
                        if (JR.instanceOf(player2, AndroidMediaPlayerWrapper.jclass)) {
                            androidMediaPlayerWrapper <- player2
                            JR.send(MediaPlayerUtil.jm_getInstance_0(), "jm_waitForMediaPlayer_1", JR.send(androidMediaPlayerWrapper, "jm_getMediaPlayer_0"))
                        } else {
                            JR.throw(Exception.jnew_1(JR.concat("Unknown Property Player: ", JR.str(JR.className(player)))))
                        }
                    }
                }
                    i <- JR.i32(i + 1)
                }
            }
            JR.send(Sounds.jnew_1(soundsFactoryInterface), "jm_closeAll_0")
            JR.send(TsUtil.jm_getInstance_0(), "jm_gc_0")
            JR.send(soundsFactoryInterface, "jm_setInitialized_1", FALSE)
            AllBinaryMediaManager.jsetstatic_mostUsedTotal(0)
        }
        JR.send(logUtil, "jm_putF_3", JR.get(commonString, "START"), AllBinaryMediaManager.jstatic_THIS(), "shutdown")
}

AllBinaryMediaManager.jm_createPlayer_1 <- function(resource) {
        AllBinaryMediaManager.jsetstatic_mostUsedTotal(JR.i32(AllBinaryMediaManager.jstatic_mostUsedTotal() + 1))
        logUtil <- LogUtil.jm_getInstance_0()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "SOUND"))) {
            jcaught1 <- tryCatch({
                return(AndroidMediaPlayerWrapper.jnew_1(resource))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_put_4", JR.concat(JR.str(JR.concat("Could not create AndroidMediaPlayerWrapper using NoPlayer at ", JR.str(JR.get(CommonLabels.jm_getInstance_0(), "TOTAL_LABEL")))), JR.str(AllBinaryMediaManager.jstatic_mostUsedTotal())), AllBinaryMediaManager.jstatic_THIS(), "createPlayer", e)
                return(NoPlayer.jstatic_NO_PLAYER())
                } else JR.throw(jcaught1)
            }
        } else {
            return(NoPlayer.jstatic_NO_PLAYER())
        }
}

AllBinaryMediaManager.jm_createPlayerFromInputStream_2 <- function(stream, type) {
        JR.throw(MediaException.jnew_1("No Input Stream Player"))
}

AllBinaryMediaManager.jm_playTone_3 <- function(frequency, time, volume) {
        JR.throw(MediaException.jnew_1("No Tone Player"))
}

AllBinaryMediaManager.jm_isInitialized_0 <- function() {
        return(TRUE)
}



