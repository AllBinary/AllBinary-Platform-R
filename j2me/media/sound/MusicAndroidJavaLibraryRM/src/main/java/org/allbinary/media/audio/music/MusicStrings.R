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
# package org.allbinary.media.audio.music

MusicStrings.jclass <- JR.newClass("MusicStrings", function() JObject.jclass, function() list(),
    list(SONG_EXTRA = NULL, LEFT_VOLUME = NULL, RIGHT_VOLUME = NULL), FALSE)
MusicStrings.jcell_instance <- NULL
MusicStrings.jclinitDone <- FALSE
MusicStrings.jclinit <- function() {
    if (!MusicStrings.jclinitDone) {
        MusicStrings.jclinitDone <<- TRUE
        MusicStrings.jcell_instance <<- MusicStrings.jnew_0()
    }
    invisible(NULL)
}
MusicStrings.jstatic_instance <- function() { MusicStrings.jclinit(); MusicStrings.jcell_instance }
MusicStrings.jsetstatic_instance <- function(jvalue) { MusicStrings.jclinit(); MusicStrings.jcell_instance <<- jvalue; invisible(jvalue) }

MusicStrings.jfields <- function(this) {
    this$SONG_EXTRA <- "SONG"
    this$LEFT_VOLUME <- "LEFT_VOLUME"
    this$RIGHT_VOLUME <- "RIGHT_VOLUME"
    invisible(NULL)
}
MusicStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MusicStrings.jfields(this)
    invisible(this)
}
MusicStrings.jnew_0 <- function() { this <- JR.newObject(MusicStrings.jclass); MusicStrings.jinit_0(this); this }

MusicStrings.jm_getInstance_0 <- function() {
        return(MusicStrings.jstatic_instance())
}



