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

ScrollMapDownGameInputProcessor.jclass <- JR.newClass("ScrollMapDownGameInputProcessor", function() ScrollMapGameInputProcessor.jclass, function() list(),
    list(), FALSE)
ScrollMapDownGameInputProcessor.jclinitDone <- FALSE
ScrollMapDownGameInputProcessor.jclinit <- function() {
    if (!ScrollMapDownGameInputProcessor.jclinitDone) {
        ScrollMapDownGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapDownGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

ScrollMapDownGameInputProcessor.jinit_1 <- function(this, scrollMapPlayerGameInput) {
        ScrollMapGameInputProcessor.jinit_1(this, scrollMapPlayerGameInput)
        ScrollMapDownGameInputProcessor.jfields(this)
    invisible(this)
}
ScrollMapDownGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollMapDownGameInputProcessor.jclass); ScrollMapDownGameInputProcessor.jinit_1(this, jp1); this }

ScrollMapDownGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$scrollMapPlayerGameInput, "jm_down_0")
}
JR.defineMethod(ScrollMapDownGameInputProcessor.jclass, "jm_processEvent_2", ScrollMapDownGameInputProcessor.jvm_processEvent_2)



