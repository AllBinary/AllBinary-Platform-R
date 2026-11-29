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

#Use 8hz16bitmono for most J2ME
GameBeginSound.jclass <- JR.newClass("GameBeginSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
GameBeginSound.jcell_soundInterface <- NULL
GameBeginSound.jclinitDone <- FALSE
GameBeginSound.jclinit <- function() {
    if (!GameBeginSound.jclinitDone) {
        GameBeginSound.jclinitDone <<- TRUE
        GameBeginSound.jcell_soundInterface <<- GameBeginSound.jnew_0()
    }
    invisible(NULL)
}
GameBeginSound.jstatic_soundInterface <- function() { GameBeginSound.jclinit(); GameBeginSound.jcell_soundInterface }
GameBeginSound.jsetstatic_soundInterface <- function(jvalue) { GameBeginSound.jclinit(); GameBeginSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

GameBeginSound.jfields <- function(this) {
    invisible(NULL)
}

GameBeginSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/begin.wav")
        GameBeginSound.jfields(this)
    invisible(this)
}
GameBeginSound.jnew_0 <- function() { this <- JR.newObject(GameBeginSound.jclass); GameBeginSound.jinit_0(this); this }

GameBeginSound.jm_getInstance_0 <- function() {
        return(GameBeginSound.jstatic_soundInterface())
}



