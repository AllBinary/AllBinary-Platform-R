# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.media.audio

AttackSound.jclass <- JR.newClass("AttackSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
AttackSound.jcell_soundInterface <- NULL
AttackSound.jclinitDone <- FALSE
AttackSound.jclinit <- function() {
    if (!AttackSound.jclinitDone) {
        AttackSound.jclinitDone <<- TRUE
        AttackSound.jcell_soundInterface <<- AttackSound.jnew_0()
    }
    invisible(NULL)
}
AttackSound.jstatic_soundInterface <- function() { AttackSound.jclinit(); AttackSound.jcell_soundInterface }
AttackSound.jsetstatic_soundInterface <- function(jvalue) { AttackSound.jclinit(); AttackSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

AttackSound.jfields <- function(this) {
    invisible(NULL)
}

AttackSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/attack.wav")
        AttackSound.jfields(this)
    invisible(this)
}
AttackSound.jnew_0 <- function() { this <- JR.newObject(AttackSound.jclass); AttackSound.jinit_0(this); this }

AttackSound.jm_getInstance_0 <- function() {
        return(AttackSound.jstatic_soundInterface())
}



