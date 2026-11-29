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

ScrollMapRightGameInputProcessor.jclass <- JR.newClass("ScrollMapRightGameInputProcessor", function() ScrollMapGameInputProcessor.jclass, function() list(),
    list(), FALSE)
ScrollMapRightGameInputProcessor.jclinitDone <- FALSE
ScrollMapRightGameInputProcessor.jclinit <- function() {
    if (!ScrollMapRightGameInputProcessor.jclinitDone) {
        ScrollMapRightGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapRightGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

ScrollMapRightGameInputProcessor.jinit_1 <- function(this, scrollMapPlayerGameInput) {
        ScrollMapGameInputProcessor.jinit_1(this, scrollMapPlayerGameInput)
        ScrollMapRightGameInputProcessor.jfields(this)
    invisible(this)
}
ScrollMapRightGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollMapRightGameInputProcessor.jclass); ScrollMapRightGameInputProcessor.jinit_1(this, jp1); this }

ScrollMapRightGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$scrollMapPlayerGameInput, "jm_right_0")
}
JR.defineMethod(ScrollMapRightGameInputProcessor.jclass, "jm_processEvent_2", ScrollMapRightGameInputProcessor.jvm_processEvent_2)



