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
# package org.allbinary.game.input

NoPlayerGameInput.jclass <- JR.newClass("NoPlayerGameInput", function() PlayerGameInput.jclass, function() list(),
    list(), FALSE)
NoPlayerGameInput.jcell_SINGLETON <- NULL
NoPlayerGameInput.jclinitDone <- FALSE
NoPlayerGameInput.jclinit <- function() {
    if (!NoPlayerGameInput.jclinitDone) {
        NoPlayerGameInput.jclinitDone <<- TRUE
        NoPlayerGameInput.jcell_SINGLETON <<- NoPlayerGameInput.jnew_0()
    }
    invisible(NULL)
}
NoPlayerGameInput.jstatic_SINGLETON <- function() { NoPlayerGameInput.jclinit(); NoPlayerGameInput.jcell_SINGLETON }
NoPlayerGameInput.jsetstatic_SINGLETON <- function(jvalue) { NoPlayerGameInput.jclinit(); NoPlayerGameInput.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NoPlayerGameInput.jfields <- function(this) {
    invisible(NULL)
}

NoPlayerGameInput.jinit_0 <- function(this) {
        PlayerGameInput.jinit_3(this, BasicArrayListD.jnew_0(), BasicArrayListD.jnew_0(), JR.i32(-1))
        NoPlayerGameInput.jfields(this)
    invisible(this)
}
NoPlayerGameInput.jnew_0 <- function() { this <- JR.newObject(NoPlayerGameInput.jclass); NoPlayerGameInput.jinit_0(this); this }

NoPlayerGameInput.jm_getInstance_0 <- function() {
        return(NoPlayerGameInput.jstatic_SINGLETON())
}

NoPlayerGameInput.jvm_onDownGameKeyEvent_1 <- function(this, gameKeyEvent) {
}
JR.defineMethod(NoPlayerGameInput.jclass, "jm_onDownGameKeyEvent_1", NoPlayerGameInput.jvm_onDownGameKeyEvent_1)

NoPlayerGameInput.jvm_onUpGameKeyEvent_1 <- function(this, gameKeyEvent) {
}
JR.defineMethod(NoPlayerGameInput.jclass, "jm_onUpGameKeyEvent_1", NoPlayerGameInput.jvm_onUpGameKeyEvent_1)



