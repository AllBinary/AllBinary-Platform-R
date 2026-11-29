# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

NullAudioFormat.jclass <- JR.newClass("NullAudioFormat", function() JObject.jclass, function() list(),
    list(), FALSE)
NullAudioFormat.jcell_NULL_AUDIO_FORMAT <- NULL
NullAudioFormat.jclinitDone <- FALSE
NullAudioFormat.jclinit <- function() {
    if (!NullAudioFormat.jclinitDone) {
        NullAudioFormat.jclinitDone <<- TRUE
        NullAudioFormat.jcell_NULL_AUDIO_FORMAT <<- AudioFormat.jnew_7(JR.get(AudioFormat.jstatic_Encoding(), "PCM_UNSIGNED"), 0.0, 0, 0, 0, 0.0, FALSE)
    }
    invisible(NULL)
}
NullAudioFormat.jstatic_NULL_AUDIO_FORMAT <- function() { NullAudioFormat.jclinit(); NullAudioFormat.jcell_NULL_AUDIO_FORMAT }
NullAudioFormat.jsetstatic_NULL_AUDIO_FORMAT <- function(jvalue) { NullAudioFormat.jclinit(); NullAudioFormat.jcell_NULL_AUDIO_FORMAT <<- jvalue; invisible(jvalue) }

NullAudioFormat.jfields <- function(this) {
    invisible(NULL)
}
NullAudioFormat.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullAudioFormat.jfields(this)
    invisible(this)
}
NullAudioFormat.jnew_0 <- function() { this <- JR.newObject(NullAudioFormat.jclass); NullAudioFormat.jinit_0(this); this }



