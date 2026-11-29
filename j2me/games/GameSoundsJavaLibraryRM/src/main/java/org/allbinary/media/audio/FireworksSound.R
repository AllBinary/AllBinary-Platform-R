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
FireworksSound.jclass <- JR.newClass("FireworksSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
FireworksSound.jcell_soundInterface <- NULL
FireworksSound.jclinitDone <- FALSE
FireworksSound.jclinit <- function() {
    if (!FireworksSound.jclinitDone) {
        FireworksSound.jclinitDone <<- TRUE
        FireworksSound.jcell_soundInterface <<- FireworksSound.jnew_0()
    }
    invisible(NULL)
}
FireworksSound.jstatic_soundInterface <- function() { FireworksSound.jclinit(); FireworksSound.jcell_soundInterface }
FireworksSound.jsetstatic_soundInterface <- function(jvalue) { FireworksSound.jclinit(); FireworksSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

FireworksSound.jfields <- function(this) {
    invisible(NULL)
}

FireworksSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/fireworks.wav")
        FireworksSound.jfields(this)
    invisible(this)
}
FireworksSound.jnew_0 <- function() { this <- JR.newObject(FireworksSound.jclass); FireworksSound.jinit_0(this); this }

FireworksSound.jm_getInstance_0 <- function() {
        return(FireworksSound.jstatic_soundInterface())
}



