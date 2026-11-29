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

BuildingSound.jclass <- JR.newClass("BuildingSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
BuildingSound.jcell_soundInterface <- NULL
BuildingSound.jclinitDone <- FALSE
BuildingSound.jclinit <- function() {
    if (!BuildingSound.jclinitDone) {
        BuildingSound.jclinitDone <<- TRUE
        BuildingSound.jcell_soundInterface <<- BuildingSound.jnew_0()
    }
    invisible(NULL)
}
BuildingSound.jstatic_soundInterface <- function() { BuildingSound.jclinit(); BuildingSound.jcell_soundInterface }
BuildingSound.jsetstatic_soundInterface <- function(jvalue) { BuildingSound.jclinit(); BuildingSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

BuildingSound.jfields <- function(this) {
    invisible(NULL)
}

BuildingSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/building.wav")
        BuildingSound.jfields(this)
    invisible(this)
}
BuildingSound.jnew_0 <- function() { this <- JR.newObject(BuildingSound.jclass); BuildingSound.jinit_0(this); this }

BuildingSound.jm_getInstance_0 <- function() {
        return(BuildingSound.jstatic_soundInterface())
}



