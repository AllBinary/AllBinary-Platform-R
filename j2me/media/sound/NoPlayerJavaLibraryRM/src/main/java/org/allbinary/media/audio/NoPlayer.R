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

NoPlayer.jclass <- JR.newClass("NoPlayer", function() BasicPlayer.jclass, function() list(),
    list(), FALSE)
NoPlayer.jcell_NO_PLAYER <- NULL
NoPlayer.jclinitDone <- FALSE
NoPlayer.jclinit <- function() {
    if (!NoPlayer.jclinitDone) {
        NoPlayer.jclinitDone <<- TRUE
        NoPlayer.jcell_NO_PLAYER <<- NoPlayer.jnew_0()
    }
    invisible(NULL)
}
NoPlayer.jstatic_NO_PLAYER <- function() { NoPlayer.jclinit(); NoPlayer.jcell_NO_PLAYER }
NoPlayer.jsetstatic_NO_PLAYER <- function(jvalue) { NoPlayer.jclinit(); NoPlayer.jcell_NO_PLAYER <<- jvalue; invisible(jvalue) }

NoPlayer.jfields <- function(this) {
    invisible(NULL)
}

NoPlayer.jinit_0 <- function(this) {
    BasicPlayer.jinit_0(this)
    NoPlayer.jfields(this)
    invisible(this)
}
NoPlayer.jnew_0 <- function() { this <- JR.newObject(NoPlayer.jclass); NoPlayer.jinit_0(this); this }

NoPlayer.jvm_close_0 <- function(this) {
}
JR.defineMethod(NoPlayer.jclass, "jm_close_0", NoPlayer.jvm_close_0)

NoPlayer.jvm_getContentType_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
}
JR.defineMethod(NoPlayer.jclass, "jm_getContentType_0", NoPlayer.jvm_getContentType_0)

NoPlayer.jvm_getControl_1 <- function(this, controlType) {
        return(NullControl.jnew_0())
}
JR.defineMethod(NoPlayer.jclass, "jm_getControl_1", NoPlayer.jvm_getControl_1)

NoPlayer.jvm_getControls_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(NoPlayer.jclass, "jm_getControls_0", NoPlayer.jvm_getControls_0)



