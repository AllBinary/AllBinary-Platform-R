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
# package org.allbinary.game.score

HighScoresCanvasNoInputProcessorFactory.jclass <- JR.newClass("HighScoresCanvasNoInputProcessorFactory", function() JObject.jclass, function() list(HighScoresCanvasInputProcessorFactoryInterface.jclass),
    list(), FALSE)
HighScoresCanvasNoInputProcessorFactory.jclinitDone <- FALSE
HighScoresCanvasNoInputProcessorFactory.jclinit <- function() {
    if (!HighScoresCanvasNoInputProcessorFactory.jclinitDone) {
        HighScoresCanvasNoInputProcessorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresCanvasNoInputProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
HighScoresCanvasNoInputProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HighScoresCanvasNoInputProcessorFactory.jfields(this)
    invisible(this)
}
HighScoresCanvasNoInputProcessorFactory.jnew_0 <- function() { this <- JR.newObject(HighScoresCanvasNoInputProcessorFactory.jclass); HighScoresCanvasNoInputProcessorFactory.jinit_0(this); this }

HighScoresCanvasNoInputProcessorFactory.jvm_getInstance_1 <- function(this, highScoresCanvas) {
        return(HighScoresCanvasInputProcessor.jnew_1(highScoresCanvas))
}
JR.defineMethod(HighScoresCanvasNoInputProcessorFactory.jclass, "jm_getInstance_1", HighScoresCanvasNoInputProcessorFactory.jvm_getInstance_1)



