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

DropWeaponSound.jclass <- JR.newClass("DropWeaponSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
DropWeaponSound.jcell_soundInterface <- NULL
DropWeaponSound.jclinitDone <- FALSE
DropWeaponSound.jclinit <- function() {
    if (!DropWeaponSound.jclinitDone) {
        DropWeaponSound.jclinitDone <<- TRUE
        DropWeaponSound.jcell_soundInterface <<- DropWeaponSound.jnew_0()
    }
    invisible(NULL)
}
DropWeaponSound.jstatic_soundInterface <- function() { DropWeaponSound.jclinit(); DropWeaponSound.jcell_soundInterface }
DropWeaponSound.jsetstatic_soundInterface <- function(jvalue) { DropWeaponSound.jclinit(); DropWeaponSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

DropWeaponSound.jfields <- function(this) {
    invisible(NULL)
}

DropWeaponSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/mine.wav")
        DropWeaponSound.jfields(this)
    invisible(this)
}
DropWeaponSound.jnew_0 <- function() { this <- JR.newObject(DropWeaponSound.jclass); DropWeaponSound.jinit_0(this); this }

DropWeaponSound.jm_getInstance_0 <- function() {
        return(DropWeaponSound.jstatic_soundInterface())
}



