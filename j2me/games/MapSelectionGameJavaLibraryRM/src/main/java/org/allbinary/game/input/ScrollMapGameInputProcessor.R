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

ScrollMapGameInputProcessor.jclass <- JR.newClass("ScrollMapGameInputProcessor", function() GameInputProcessor.jclass, function() list(),
    list(scrollMapPlayerGameInput = NULL), FALSE)
ScrollMapGameInputProcessor.jclinitDone <- FALSE
ScrollMapGameInputProcessor.jclinit <- function() {
    if (!ScrollMapGameInputProcessor.jclinitDone) {
        ScrollMapGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollMapGameInputProcessor.jinit_1 <- function(this, scrollMapPlayerGameInput) {
    GameInputProcessor.jinit_0(this)
    ScrollMapGameInputProcessor.jfields(this)
        this$scrollMapPlayerGameInput <- scrollMapPlayerGameInput
    invisible(this)
}
ScrollMapGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollMapGameInputProcessor.jclass); ScrollMapGameInputProcessor.jinit_1(this, jp1); this }



