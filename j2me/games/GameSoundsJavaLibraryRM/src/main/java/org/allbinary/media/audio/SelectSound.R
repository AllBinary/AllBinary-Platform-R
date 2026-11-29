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
SelectSound.jclass <- JR.newClass("SelectSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
SelectSound.jcell_soundInterface <- NULL
SelectSound.jclinitDone <- FALSE
SelectSound.jclinit <- function() {
    if (!SelectSound.jclinitDone) {
        SelectSound.jclinitDone <<- TRUE
        SelectSound.jcell_soundInterface <<- SelectSound.jnew_0()
    }
    invisible(NULL)
}
SelectSound.jstatic_soundInterface <- function() { SelectSound.jclinit(); SelectSound.jcell_soundInterface }
SelectSound.jsetstatic_soundInterface <- function(jvalue) { SelectSound.jclinit(); SelectSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

SelectSound.jfields <- function(this) {
    invisible(NULL)
}

SelectSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/select.wav")
        SelectSound.jfields(this)
    invisible(this)
}
SelectSound.jnew_0 <- function() { this <- JR.newObject(SelectSound.jclass); SelectSound.jinit_0(this); this }

SelectSound.jm_getInstance_0 <- function() {
        return(SelectSound.jstatic_soundInterface())
}



