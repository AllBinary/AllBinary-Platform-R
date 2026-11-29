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

SoundStrings.jclass <- JR.newClass("SoundStrings", function() JObject.jclass, function() list(),
    list(STOP_ALL = NULL, CLOSE_ALL = NULL, SOUND = NULL, INIT_SOUND = NULL, STOPPING_SOUND = NULL, CLOSING_SOUND = NULL), FALSE)
SoundStrings.jcell_instance <- NULL
SoundStrings.jclinitDone <- FALSE
SoundStrings.jclinit <- function() {
    if (!SoundStrings.jclinitDone) {
        SoundStrings.jclinitDone <<- TRUE
        SoundStrings.jcell_instance <<- SoundStrings.jnew_0()
    }
    invisible(NULL)
}
SoundStrings.jstatic_instance <- function() { SoundStrings.jclinit(); SoundStrings.jcell_instance }
SoundStrings.jsetstatic_instance <- function(jvalue) { SoundStrings.jclinit(); SoundStrings.jcell_instance <<- jvalue; invisible(jvalue) }

SoundStrings.jfields <- function(this) {
    this$STOP_ALL <- "stopAll"
    this$CLOSE_ALL <- "closeAll"
    this$SOUND <- " Sound: "
    this$INIT_SOUND <- "Initializing Sound: "
    this$STOPPING_SOUND <- "Stopping Sound: "
    this$CLOSING_SOUND <- "Closing Sound: "
    invisible(NULL)
}
SoundStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SoundStrings.jfields(this)
    invisible(this)
}
SoundStrings.jnew_0 <- function() { this <- JR.newObject(SoundStrings.jclass); SoundStrings.jinit_0(this); this }

SoundStrings.jm_getInstance_0 <- function() {
        return(SoundStrings.jstatic_instance())
}



