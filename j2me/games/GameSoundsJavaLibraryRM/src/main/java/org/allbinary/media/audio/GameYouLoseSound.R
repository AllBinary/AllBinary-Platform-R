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
GameYouLoseSound.jclass <- JR.newClass("GameYouLoseSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
GameYouLoseSound.jcell_soundInterface <- NULL
GameYouLoseSound.jclinitDone <- FALSE
GameYouLoseSound.jclinit <- function() {
    if (!GameYouLoseSound.jclinitDone) {
        GameYouLoseSound.jclinitDone <<- TRUE
        GameYouLoseSound.jcell_soundInterface <<- GameYouLoseSound.jnew_0()
    }
    invisible(NULL)
}
GameYouLoseSound.jstatic_soundInterface <- function() { GameYouLoseSound.jclinit(); GameYouLoseSound.jcell_soundInterface }
GameYouLoseSound.jsetstatic_soundInterface <- function(jvalue) { GameYouLoseSound.jclinit(); GameYouLoseSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

GameYouLoseSound.jfields <- function(this) {
    invisible(NULL)
}

GameYouLoseSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/youlose.wav")
        GameYouLoseSound.jfields(this)
    invisible(this)
}
GameYouLoseSound.jnew_0 <- function() { this <- JR.newObject(GameYouLoseSound.jclass); GameYouLoseSound.jinit_0(this); this }

GameYouLoseSound.jm_getInstance_0 <- function() {
        return(GameYouLoseSound.jstatic_soundInterface())
}



