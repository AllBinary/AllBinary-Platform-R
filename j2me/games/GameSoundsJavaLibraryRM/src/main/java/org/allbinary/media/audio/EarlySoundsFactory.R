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

EarlySoundsFactory.jclass <- JR.newClass("EarlySoundsFactory", function() BaseSoundsFactory.jclass, function() list(),
    list(), FALSE)
EarlySoundsFactory.jcell_instance <- NULL
EarlySoundsFactory.jclinitDone <- FALSE
EarlySoundsFactory.jclinit <- function() {
    if (!EarlySoundsFactory.jclinitDone) {
        EarlySoundsFactory.jclinitDone <<- TRUE
        EarlySoundsFactory.jcell_instance <<- EarlySoundsFactory.jnew_0()
    }
    invisible(NULL)
}
EarlySoundsFactory.jstatic_instance <- function() { EarlySoundsFactory.jclinit(); EarlySoundsFactory.jcell_instance }
EarlySoundsFactory.jsetstatic_instance <- function(jvalue) { EarlySoundsFactory.jclinit(); EarlySoundsFactory.jcell_instance <<- jvalue; invisible(jvalue) }

EarlySoundsFactory.jfields <- function(this) {
    invisible(NULL)
}
EarlySoundsFactory.jinit_0 <- function(this) {
    BaseSoundsFactory.jinit_0(this)
    EarlySoundsFactory.jfields(this)
    invisible(this)
}
EarlySoundsFactory.jnew_0 <- function() { this <- JR.newObject(EarlySoundsFactory.jclass); EarlySoundsFactory.jinit_0(this); this }

EarlySoundsFactory.jvm_getSoundInterfaceArray_0 <- function(this) {
        soundInterfaceArray <- JR.newArray(NULL, 2)
        index <- 0
        JR.aset(soundInterfaceArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, SelectSound.jm_getInstance_0())
        JR.aset(soundInterfaceArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, ErrorSound.jm_getInstance_0())
        return(soundInterfaceArray)
}
JR.defineMethod(EarlySoundsFactory.jclass, "jm_getSoundInterfaceArray_0", EarlySoundsFactory.jvm_getSoundInterfaceArray_0)

EarlySoundsFactory.jm_getInstance_0 <- function() {
        return(EarlySoundsFactory.jstatic_instance())
}



