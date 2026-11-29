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
# package org.allbinary.ag.weapon.media.audio

ExplosionBasicSound.jclass <- JR.newClass("ExplosionBasicSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
ExplosionBasicSound.jcell_soundInterface <- NULL
ExplosionBasicSound.jclinitDone <- FALSE
ExplosionBasicSound.jclinit <- function() {
    if (!ExplosionBasicSound.jclinitDone) {
        ExplosionBasicSound.jclinitDone <<- TRUE
        ExplosionBasicSound.jcell_soundInterface <<- ExplosionBasicSound.jnew_0()
    }
    invisible(NULL)
}
ExplosionBasicSound.jstatic_soundInterface <- function() { ExplosionBasicSound.jclinit(); ExplosionBasicSound.jcell_soundInterface }
ExplosionBasicSound.jsetstatic_soundInterface <- function(jvalue) { ExplosionBasicSound.jclinit(); ExplosionBasicSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

ExplosionBasicSound.jfields <- function(this) {
    invisible(NULL)
}

ExplosionBasicSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/explosion.wav")
        ExplosionBasicSound.jfields(this)
    invisible(this)
}
ExplosionBasicSound.jnew_0 <- function() { this <- JR.newObject(ExplosionBasicSound.jclass); ExplosionBasicSound.jinit_0(this); this }

ExplosionBasicSound.jm_getInstance_0 <- function() {
        return(ExplosionBasicSound.jstatic_soundInterface())
}



