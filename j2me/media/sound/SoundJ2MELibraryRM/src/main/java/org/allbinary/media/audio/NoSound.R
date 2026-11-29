# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

NoSound.jclass <- JR.newClass("NoSound", function() Sound.jclass, function() list(),
    list(), FALSE)
NoSound.jcell_instance <- NULL
NoSound.jclinitDone <- FALSE
NoSound.jclinit <- function() {
    if (!NoSound.jclinitDone) {
        NoSound.jclinitDone <<- TRUE
        NoSound.jcell_instance <<- NoSound.jnew_0()
    }
    invisible(NULL)
}
NoSound.jstatic_instance <- function() { NoSound.jclinit(); NoSound.jcell_instance }
NoSound.jsetstatic_instance <- function(jvalue) { NoSound.jclinit(); NoSound.jcell_instance <<- jvalue; invisible(jvalue) }

NoSound.jfields <- function(this) {
    invisible(NULL)
}

NoSound.jinit_0 <- function(this) {
        Sound.jinit_1(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        NoSound.jfields(this)
        JR.send(this, "jm_setPlayerP_1", NoPlayer.jstatic_NO_PLAYER())
    invisible(this)
}
NoSound.jnew_0 <- function() { this <- JR.newObject(NoSound.jclass); NoSound.jinit_0(this); this }

NoSound.jm_getInstance_0 <- function() {
        return(NoSound.jstatic_instance())
}



