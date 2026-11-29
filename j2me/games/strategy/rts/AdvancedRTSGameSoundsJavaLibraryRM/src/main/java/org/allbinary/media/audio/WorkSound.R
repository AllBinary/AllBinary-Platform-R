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

WorkSound.jclass <- JR.newClass("WorkSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
WorkSound.jcell_soundInterface <- NULL
WorkSound.jclinitDone <- FALSE
WorkSound.jclinit <- function() {
    if (!WorkSound.jclinitDone) {
        WorkSound.jclinitDone <<- TRUE
        WorkSound.jcell_soundInterface <<- WorkSound.jnew_0()
    }
    invisible(NULL)
}
WorkSound.jstatic_soundInterface <- function() { WorkSound.jclinit(); WorkSound.jcell_soundInterface }
WorkSound.jsetstatic_soundInterface <- function(jvalue) { WorkSound.jclinit(); WorkSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

WorkSound.jfields <- function(this) {
    invisible(NULL)
}

WorkSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/work.wav")
        WorkSound.jfields(this)
    invisible(this)
}
WorkSound.jnew_0 <- function() { this <- JR.newObject(WorkSound.jclass); WorkSound.jinit_0(this); this }

WorkSound.jm_getInstance_0 <- function() {
        return(WorkSound.jstatic_soundInterface())
}



