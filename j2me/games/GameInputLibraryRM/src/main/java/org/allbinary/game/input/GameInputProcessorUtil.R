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

GameInputProcessorUtil.jclass <- JR.newClass("GameInputProcessorUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
GameInputProcessorUtil.jclinitDone <- FALSE
GameInputProcessorUtil.jclinit <- function() {
    if (!GameInputProcessorUtil.jclinitDone) {
        GameInputProcessorUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputProcessorUtil.jfields <- function(this) {
    invisible(NULL)
}
GameInputProcessorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInputProcessorUtil.jfields(this)
    invisible(this)
}
GameInputProcessorUtil.jnew_0 <- function() { this <- JR.newObject(GameInputProcessorUtil.jclass); GameInputProcessorUtil.jinit_0(this); this }

GameInputProcessorUtil.jm_init_1 <- function(inputProcessorArray) {
        noInputProcessor <- GameInputProcessor.jm_getInstance_0()
        total <- JR.get(InputFactory.jm_getInstance_0(), "MAX")
        {
            index <- 0
            while (index < total) {
            inputProcessorCanBeNull <- JR.aget(inputProcessorArray, index)
            if (is.null(inputProcessorCanBeNull)) {
                JR.aset(inputProcessorArray, index, noInputProcessor)
            }
                index <- JR.i32(index + 1)
            }
        }
}



