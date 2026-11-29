# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.displayable.canvas

NullWaitGameRunnable.jclass <- JR.newClass("NullWaitGameRunnable", function() GameRunnable.jclass, function() list(),
    list(), FALSE)
NullWaitGameRunnable.jcell_instance <- NULL
NullWaitGameRunnable.jclinitDone <- FALSE
NullWaitGameRunnable.jclinit <- function() {
    if (!NullWaitGameRunnable.jclinitDone) {
        NullWaitGameRunnable.jclinitDone <<- TRUE
        NullWaitGameRunnable.jcell_instance <<- NullWaitGameRunnable.jnew_0()
    }
    invisible(NULL)
}
NullWaitGameRunnable.jstatic_instance <- function() { NullWaitGameRunnable.jclinit(); NullWaitGameRunnable.jcell_instance }
NullWaitGameRunnable.jsetstatic_instance <- function(jvalue) { NullWaitGameRunnable.jclinit(); NullWaitGameRunnable.jcell_instance <<- jvalue; invisible(jvalue) }

NullWaitGameRunnable.jfields <- function(this) {
    invisible(NULL)
}
NullWaitGameRunnable.jinit_0 <- function(this) {
    GameRunnable.jinit_0(this)
    NullWaitGameRunnable.jfields(this)
    invisible(this)
}
NullWaitGameRunnable.jnew_0 <- function() { this <- JR.newObject(NullWaitGameRunnable.jclass); NullWaitGameRunnable.jinit_0(this); this }

NullWaitGameRunnable.jm_getInstance_0 <- function() {
        return(NullWaitGameRunnable.jstatic_instance())
}



