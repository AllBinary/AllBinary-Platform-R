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
GameYouWinSound.jclass <- JR.newClass("GameYouWinSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
GameYouWinSound.jcell_soundInterface <- NULL
GameYouWinSound.jclinitDone <- FALSE
GameYouWinSound.jclinit <- function() {
    if (!GameYouWinSound.jclinitDone) {
        GameYouWinSound.jclinitDone <<- TRUE
        GameYouWinSound.jcell_soundInterface <<- GameYouWinSound.jnew_0()
    }
    invisible(NULL)
}
GameYouWinSound.jstatic_soundInterface <- function() { GameYouWinSound.jclinit(); GameYouWinSound.jcell_soundInterface }
GameYouWinSound.jsetstatic_soundInterface <- function(jvalue) { GameYouWinSound.jclinit(); GameYouWinSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

GameYouWinSound.jfields <- function(this) {
    invisible(NULL)
}

GameYouWinSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/youwin.wav")
        GameYouWinSound.jfields(this)
    invisible(this)
}
GameYouWinSound.jnew_0 <- function() { this <- JR.newObject(GameYouWinSound.jclass); GameYouWinSound.jinit_0(this); this }

GameYouWinSound.jm_getInstance_0 <- function() {
        return(GameYouWinSound.jstatic_soundInterface())
}



