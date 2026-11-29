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
# package org.allbinary.game.displayable.canvas

NoMenuInputProcessor.jclass <- JR.newClass("NoMenuInputProcessor", function() BasicMenuInputProcessor.jclass, function() list(),
    list(), FALSE)
NoMenuInputProcessor.jcell_SINGLETON <- NULL
NoMenuInputProcessor.jclinitDone <- FALSE
NoMenuInputProcessor.jclinit <- function() {
    if (!NoMenuInputProcessor.jclinitDone) {
        NoMenuInputProcessor.jclinitDone <<- TRUE
        NoMenuInputProcessor.jcell_SINGLETON <<- NoMenuInputProcessor.jnew_0()
    }
    invisible(NULL)
}
NoMenuInputProcessor.jstatic_SINGLETON <- function() { NoMenuInputProcessor.jclinit(); NoMenuInputProcessor.jcell_SINGLETON }
NoMenuInputProcessor.jsetstatic_SINGLETON <- function(jvalue) { NoMenuInputProcessor.jclinit(); NoMenuInputProcessor.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NoMenuInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

NoMenuInputProcessor.jinit_0 <- function(this) {
        BasicMenuInputProcessor.jinit_3(this, JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"), JR.i32(-1), NullCanvas.jstatic_NULL_CANVAS())
        NoMenuInputProcessor.jfields(this)
    invisible(this)
}
NoMenuInputProcessor.jnew_0 <- function() { this <- JR.newObject(NoMenuInputProcessor.jclass); NoMenuInputProcessor.jinit_0(this); this }

NoMenuInputProcessor.jm_getInstance_0 <- function() {
        return(NoMenuInputProcessor.jstatic_SINGLETON())
}

NoMenuInputProcessor.jvm_onDownGameKeyEvent_1 <- function(this, gameKeyEvent) {
}
JR.defineMethod(NoMenuInputProcessor.jclass, "jm_onDownGameKeyEvent_1", NoMenuInputProcessor.jvm_onDownGameKeyEvent_1)

NoMenuInputProcessor.jvm_onUpGameKeyEvent_1 <- function(this, gameKeyEvent) {
}
JR.defineMethod(NoMenuInputProcessor.jclass, "jm_onUpGameKeyEvent_1", NoMenuInputProcessor.jvm_onUpGameKeyEvent_1)

NoMenuInputProcessor.jvm_onMotionGestureEvent_1 <- function(this, motionGestureEvent) {
}
JR.defineMethod(NoMenuInputProcessor.jclass, "jm_onMotionGestureEvent_1", NoMenuInputProcessor.jvm_onMotionGestureEvent_1)



