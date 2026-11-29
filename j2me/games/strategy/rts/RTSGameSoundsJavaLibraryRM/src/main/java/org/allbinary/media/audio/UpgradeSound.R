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

UpgradeSound.jclass <- JR.newClass("UpgradeSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
UpgradeSound.jcell_soundInterface <- NULL
UpgradeSound.jclinitDone <- FALSE
UpgradeSound.jclinit <- function() {
    if (!UpgradeSound.jclinitDone) {
        UpgradeSound.jclinitDone <<- TRUE
        UpgradeSound.jcell_soundInterface <<- UpgradeSound.jnew_0()
    }
    invisible(NULL)
}
UpgradeSound.jstatic_soundInterface <- function() { UpgradeSound.jclinit(); UpgradeSound.jcell_soundInterface }
UpgradeSound.jsetstatic_soundInterface <- function(jvalue) { UpgradeSound.jclinit(); UpgradeSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

UpgradeSound.jfields <- function(this) {
    invisible(NULL)
}

UpgradeSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/upgrade.wav")
        UpgradeSound.jfields(this)
    invisible(this)
}
UpgradeSound.jnew_0 <- function() { this <- JR.newObject(UpgradeSound.jclass); UpgradeSound.jinit_0(this); this }

UpgradeSound.jm_getInstance_0 <- function() {
        return(UpgradeSound.jstatic_soundInterface())
}



