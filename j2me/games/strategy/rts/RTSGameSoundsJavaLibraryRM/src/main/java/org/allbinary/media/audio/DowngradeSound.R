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

DowngradeSound.jclass <- JR.newClass("DowngradeSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
DowngradeSound.jcell_soundInterface <- NULL
DowngradeSound.jclinitDone <- FALSE
DowngradeSound.jclinit <- function() {
    if (!DowngradeSound.jclinitDone) {
        DowngradeSound.jclinitDone <<- TRUE
        DowngradeSound.jcell_soundInterface <<- DowngradeSound.jnew_0()
    }
    invisible(NULL)
}
DowngradeSound.jstatic_soundInterface <- function() { DowngradeSound.jclinit(); DowngradeSound.jcell_soundInterface }
DowngradeSound.jsetstatic_soundInterface <- function(jvalue) { DowngradeSound.jclinit(); DowngradeSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

DowngradeSound.jfields <- function(this) {
    invisible(NULL)
}

DowngradeSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/downgrade.wav")
        DowngradeSound.jfields(this)
    invisible(this)
}
DowngradeSound.jnew_0 <- function() { this <- JR.newObject(DowngradeSound.jclass); DowngradeSound.jinit_0(this); this }

DowngradeSound.jm_getInstance_0 <- function() {
        return(DowngradeSound.jstatic_soundInterface())
}



