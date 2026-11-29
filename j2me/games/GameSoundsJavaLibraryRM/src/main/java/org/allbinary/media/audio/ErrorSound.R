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

ErrorSound.jclass <- JR.newClass("ErrorSound", function() CompositeSound.jclass, function() list(),
    list(), FALSE)
ErrorSound.jcell_soundInterface <- NULL
ErrorSound.jclinitDone <- FALSE
ErrorSound.jclinit <- function() {
    if (!ErrorSound.jclinitDone) {
        ErrorSound.jclinitDone <<- TRUE
        ErrorSound.jcell_soundInterface <<- ErrorSound.jnew_0()
    }
    invisible(NULL)
}
ErrorSound.jstatic_soundInterface <- function() { ErrorSound.jclinit(); ErrorSound.jcell_soundInterface }
ErrorSound.jsetstatic_soundInterface <- function(jvalue) { ErrorSound.jclinit(); ErrorSound.jcell_soundInterface <<- jvalue; invisible(jvalue) }

ErrorSound.jfields <- function(this) {
    invisible(NULL)
}

ErrorSound.jinit_0 <- function(this) {
        CompositeSound.jinit_1(this, "resource:/wav/error.wav")
        ErrorSound.jfields(this)
    invisible(this)
}
ErrorSound.jnew_0 <- function() { this <- JR.newObject(ErrorSound.jclass); ErrorSound.jinit_0(this); this }

ErrorSound.jm_getInstance_0 <- function() {
        return(ErrorSound.jstatic_soundInterface())
}



