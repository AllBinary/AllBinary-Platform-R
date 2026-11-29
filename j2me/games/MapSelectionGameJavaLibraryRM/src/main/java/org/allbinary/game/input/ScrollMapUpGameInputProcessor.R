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

ScrollMapUpGameInputProcessor.jclass <- JR.newClass("ScrollMapUpGameInputProcessor", function() ScrollMapGameInputProcessor.jclass, function() list(),
    list(), FALSE)
ScrollMapUpGameInputProcessor.jclinitDone <- FALSE
ScrollMapUpGameInputProcessor.jclinit <- function() {
    if (!ScrollMapUpGameInputProcessor.jclinitDone) {
        ScrollMapUpGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapUpGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

ScrollMapUpGameInputProcessor.jinit_1 <- function(this, scrollMapPlayerGameInput) {
        ScrollMapGameInputProcessor.jinit_1(this, scrollMapPlayerGameInput)
        ScrollMapUpGameInputProcessor.jfields(this)
    invisible(this)
}
ScrollMapUpGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollMapUpGameInputProcessor.jclass); ScrollMapUpGameInputProcessor.jinit_1(this, jp1); this }

ScrollMapUpGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$scrollMapPlayerGameInput, "jm_up_0")
}
JR.defineMethod(ScrollMapUpGameInputProcessor.jclass, "jm_processEvent_2", ScrollMapUpGameInputProcessor.jvm_processEvent_2)



