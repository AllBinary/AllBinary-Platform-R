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

#J2SEMediaMIDPMinimalJavaLibrary
AllBinaryMediaManager.jclass <- JR.newClass("AllBinaryMediaManager", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryMediaManager.jcell_THIS <- NULL
AllBinaryMediaManager.jcell_CREATE_PLAYER <- NULL
AllBinaryMediaManager.jclinitDone <- FALSE
AllBinaryMediaManager.jclinit <- function() {
    if (!AllBinaryMediaManager.jclinitDone) {
        AllBinaryMediaManager.jclinitDone <<- TRUE
        AllBinaryMediaManager.jcell_THIS <<- "AllBinaryMediaManagerPC"
        AllBinaryMediaManager.jcell_CREATE_PLAYER <<- "createPlayer"
    }
    invisible(NULL)
}
AllBinaryMediaManager.jstatic_THIS <- function() { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_THIS }
AllBinaryMediaManager.jsetstatic_THIS <- function(jvalue) { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_THIS <<- jvalue; invisible(jvalue) }
AllBinaryMediaManager.jstatic_CREATE_PLAYER <- function() { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_CREATE_PLAYER }
AllBinaryMediaManager.jsetstatic_CREATE_PLAYER <- function(jvalue) { AllBinaryMediaManager.jclinit(); AllBinaryMediaManager.jcell_CREATE_PLAYER <<- jvalue; invisible(jvalue) }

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
        if (JR.startsWith(resource, Manager.jstatic_TONE_DEVICE_LOCATOR())) {
            return(AllBinaryMediaManager.jm_createPlayerFromInputStream_2(ByteArrayInputStream.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY")), JR.send(JR.get(AudioContentTypeDataFactory.jm_getInstance_0(), "MIME_AUDIO_TONE"), "jm_getName_0")))
        } else if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "SOUND"))) {
            jcaught1 <- tryCatch({
                inputStream <- JR.send(ResourceUtil.jm_getInstance_0(), "jm_getResourceAsStream_1", resource)
                bufferedInputStream <- BufferedInputStream.jnew_1(inputStream)
                return(PCClipWavPlayer.jnew_1(bufferedInputStream))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                logUtil <- LogUtil.jm_getInstance_0()
                commonString <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonString, "EXCEPTION"), AllBinaryMediaManager.jstatic_THIS(), AllBinaryMediaManager.jstatic_CREATE_PLAYER(), e)
                return(NoPlayer.jstatic_NO_PLAYER())
                } else JR.throw(jcaught1)
            }
        } else {
            return(NoPlayer.jstatic_NO_PLAYER())
        }
}

AllBinaryMediaManager.jm_createPlayerFromInputStream_2 <- function(stream, type) {
        JR.throw(MediaException.jnew_1("No Impl"))
}

AllBinaryMediaManager.jm_playTone_3 <- function(frequency, time, volume) {
        JR.throw(MediaException.jnew_1("No Impl"))
}

AllBinaryMediaManager.jm_isInitialized_0 <- function() {
        return(TRUE)
}



