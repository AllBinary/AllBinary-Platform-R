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

ScrollMapLeftGameInputProcessor.jclass <- JR.newClass("ScrollMapLeftGameInputProcessor", function() ScrollMapGameInputProcessor.jclass, function() list(),
    list(), FALSE)
ScrollMapLeftGameInputProcessor.jclinitDone <- FALSE
ScrollMapLeftGameInputProcessor.jclinit <- function() {
    if (!ScrollMapLeftGameInputProcessor.jclinitDone) {
        ScrollMapLeftGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapLeftGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

ScrollMapLeftGameInputProcessor.jinit_1 <- function(this, scrollMapPlayerGameInput) {
        ScrollMapGameInputProcessor.jinit_1(this, scrollMapPlayerGameInput)
        ScrollMapLeftGameInputProcessor.jfields(this)
    invisible(this)
}
ScrollMapLeftGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollMapLeftGameInputProcessor.jclass); ScrollMapLeftGameInputProcessor.jinit_1(this, jp1); this }

ScrollMapLeftGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$scrollMapPlayerGameInput, "jm_left_0")
}
JR.defineMethod(ScrollMapLeftGameInputProcessor.jclass, "jm_processEvent_2", ScrollMapLeftGameInputProcessor.jvm_processEvent_2)



