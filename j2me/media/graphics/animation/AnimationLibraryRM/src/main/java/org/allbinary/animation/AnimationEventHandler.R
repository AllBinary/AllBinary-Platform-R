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
# package org.allbinary.animation

AnimationEventHandler.jclass <- JR.newClass("AnimationEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
AnimationEventHandler.jcell_eventHandler <- NULL
AnimationEventHandler.jclinitDone <- FALSE
AnimationEventHandler.jclinit <- function() {
    if (!AnimationEventHandler.jclinitDone) {
        AnimationEventHandler.jclinitDone <<- TRUE
        AnimationEventHandler.jcell_eventHandler <<- AnimationEventHandler.jnew_0()
    }
    invisible(NULL)
}
AnimationEventHandler.jstatic_eventHandler <- function() { AnimationEventHandler.jclinit(); AnimationEventHandler.jcell_eventHandler }
AnimationEventHandler.jsetstatic_eventHandler <- function(jvalue) { AnimationEventHandler.jclinit(); AnimationEventHandler.jcell_eventHandler <<- jvalue; invisible(jvalue) }

AnimationEventHandler.jfields <- function(this) {
    invisible(NULL)
}

AnimationEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    AnimationEventHandler.jfields(this)
    invisible(this)
}
AnimationEventHandler.jnew_0 <- function() { this <- JR.newObject(AnimationEventHandler.jclass); AnimationEventHandler.jinit_0(this); this }

AnimationEventHandler.jm_getInstance_0 <- function() {
        return(AnimationEventHandler.jstatic_eventHandler())
}



