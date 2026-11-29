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

SelectBuildingSound.jclass <- JR.newClass("SelectBuildingSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
SelectBuildingSound.jcell_soundInterface <- NULL
SelectBuildingSound.jclinitDone <- FALSE
SelectBuildingSound.jclinit <- function() {
    if (!SelectBuildingSound.jclinitDone) {
        SelectBuildingSound.jclinitDone <<- TRUE
        SelectBuildingSound.jcell_soundInterface <<- SelectBuildingSound.jnew_0()
    }
    invisible(NULL)
}
SelectBuildingSound.jstatic_soundInterface <- function() { SelectBuildingSound.jclinit(); SelectBuildingSound.jcell_soundInterface }
SelectBuildingSound.jsetstatic_soundInterface <- function(jvalue) { SelectBuildingSound.jclinit(); SelectBuildingSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

SelectBuildingSound.jfields <- function(this) {
    invisible(NULL)
}

SelectBuildingSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/select_building.wav")
        SelectBuildingSound.jfields(this)
    invisible(this)
}
SelectBuildingSound.jnew_0 <- function() { this <- JR.newObject(SelectBuildingSound.jclass); SelectBuildingSound.jinit_0(this); this }

SelectBuildingSound.jm_getInstance_0 <- function() {
        return(SelectBuildingSound.jstatic_soundInterface())
}



