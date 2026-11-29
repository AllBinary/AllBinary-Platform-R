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

#NotDeviceSpecificMIDP2JavaLibrary
AllBinaryMediaManager.jclass <- JR.newClass("AllBinaryMediaManager", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryMediaManager.jcell_THIS <- NULL
AllBinaryMediaManager.jclinitDone <- FALSE
AllBinaryMediaManager.jclinit <- function() {
    if (!AllBinaryMediaManager.jclinitDone) {
        AllBinaryMediaManager.jclinitDone <<- TRUE
        AllBinaryMediaManager.jcell_THIS <<- "AllBinaryMediaManagerNoMIPD2"
    }
    invisible(NULL)
}
AllBinaryMediaManager.jstatic_THIS <- function() { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_THIS }
AllBinaryMediaManager.jsetstatic_THIS <- function(jvalue) { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_THIS <<- jvalue; invisible(jvalue) }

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
        JR.send(ProgressCanvasFactory.jm_getInstance_0(), "jm_addNormalPortion_2", 50, "Media Manager")
        JR.send(Sounds.jnew_1(soundsFactoryInterface), "jm_init_0")
}

AllBinaryMediaManager.jm_shutdown_1 <- function(soundsFactoryInterface) {
        JR.send(Sounds.jnew_1(soundsFactoryInterface), "jm_stopAll_0")
        JR.send(Sounds.jnew_1(soundsFactoryInterface), "jm_closeAll_0")
        JR.send(TsUtil.jm_getInstance_0(), "jm_gc_0")
}

AllBinaryMediaManager.jm_createPlayer_1 <- function(resource) {
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "SOUND"))) {
            if (JR.send(TsUtil.jm_getInstance_0(), "jm_compareTo_2", resource, Manager.jstatic_TONE_DEVICE_LOCATOR()) == 0) {
                return(Manager.jm_createPlayer_1(resource))
            } else {
                inputStream <- JR.send(ResourceUtil.jm_getInstance_0(), "jm_getResourceAsStream_1", resource)
                return(JR.send(MIDPUtil.jm_getInstance_0(), "jm_createPlayerFromInputStream_2", inputStream, JR.send(JR.get(AudioContentTypeDataFactory.jm_getInstance_0(), "MIME_AUDIO_WAV"), "jm_getName_0")))
            }
        } else {
            return(NoPlayer.jstatic_NO_PLAYER())
        }
}

AllBinaryMediaManager.jm_playTone_3 <- function(frequency, time, volume) {
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "SOUND"))) {
            Manager.jm_playTone_3(frequency, time, volume)
        }
}



