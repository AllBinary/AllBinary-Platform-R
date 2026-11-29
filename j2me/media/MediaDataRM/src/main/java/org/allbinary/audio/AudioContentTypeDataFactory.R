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
# package org.allbinary.audio

AudioContentTypeDataFactory.jclass <- JR.newClass("AudioContentTypeDataFactory", function() JObject.jclass, function() list(),
    list(MIME_AUDIO_TONE = NULL, MIME_AUDIO_AMR = NULL, MIME_AUDIO_AMR_WB = NULL, MIME_AUDIO_WAV = NULL, MIME_AUDIO_MIDI = NULL, MIME_AUDIO_SP_MIDI = NULL), FALSE)
AudioContentTypeDataFactory.jcell_instance <- NULL
AudioContentTypeDataFactory.jclinitDone <- FALSE
AudioContentTypeDataFactory.jclinit <- function() {
    if (!AudioContentTypeDataFactory.jclinitDone) {
        AudioContentTypeDataFactory.jclinitDone <<- TRUE
        AudioContentTypeDataFactory.jcell_instance <<- AudioContentTypeDataFactory.jnew_0()
    }
    invisible(NULL)
}
AudioContentTypeDataFactory.jstatic_instance <- function() { AudioContentTypeDataFactory.jclinit(); AudioContentTypeDataFactory.jcell_instance }
AudioContentTypeDataFactory.jsetstatic_instance <- function(jvalue) { AudioContentTypeDataFactory.jclinit(); AudioContentTypeDataFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AudioContentTypeDataFactory.jfields <- function(this) {
    this$MIME_AUDIO_TONE <- AudioContentTypeData.jnew_1("audio/x-tone-seq")
    this$MIME_AUDIO_AMR <- AudioContentTypeData.jnew_1("audio/amr")
    this$MIME_AUDIO_AMR_WB <- AudioContentTypeData.jnew_1("audio/amr-wb")
    this$MIME_AUDIO_WAV <- AudioContentTypeData.jnew_1("audio/x-wav")
    this$MIME_AUDIO_MIDI <- AudioContentTypeData.jnew_1("audio/midi")
    this$MIME_AUDIO_SP_MIDI <- AudioContentTypeData.jnew_1("audio/sp-midi")
    invisible(NULL)
}

AudioContentTypeDataFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AudioContentTypeDataFactory.jfields(this)
    invisible(this)
}
AudioContentTypeDataFactory.jnew_0 <- function() { this <- JR.newObject(AudioContentTypeDataFactory.jclass); AudioContentTypeDataFactory.jinit_0(this); this }

AudioContentTypeDataFactory.jm_getInstance_0 <- function() {
        return(AudioContentTypeDataFactory.jstatic_instance())
}



