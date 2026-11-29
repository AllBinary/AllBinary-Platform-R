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

HighScoresCanvasChangeLevelInputProcessorFactory.jclass <- JR.newClass("HighScoresCanvasChangeLevelInputProcessorFactory", function() JObject.jclass, function() list(HighScoresCanvasInputProcessorFactoryInterface.jclass),
    list(), FALSE)
HighScoresCanvasChangeLevelInputProcessorFactory.jclinitDone <- FALSE
HighScoresCanvasChangeLevelInputProcessorFactory.jclinit <- function() {
    if (!HighScoresCanvasChangeLevelInputProcessorFactory.jclinitDone) {
        HighScoresCanvasChangeLevelInputProcessorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresCanvasChangeLevelInputProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
HighScoresCanvasChangeLevelInputProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HighScoresCanvasChangeLevelInputProcessorFactory.jfields(this)
    invisible(this)
}
HighScoresCanvasChangeLevelInputProcessorFactory.jnew_0 <- function() { this <- JR.newObject(HighScoresCanvasChangeLevelInputProcessorFactory.jclass); HighScoresCanvasChangeLevelInputProcessorFactory.jinit_0(this); this }

HighScoresCanvasChangeLevelInputProcessorFactory.jvm_getInstance_1 <- function(this, highScoresCanvas) {
        return(HighScoresCanvasLevelChangeInputProcessor.jnew_1(highScoresCanvas))
}
JR.defineMethod(HighScoresCanvasChangeLevelInputProcessorFactory.jclass, "jm_getInstance_1", HighScoresCanvasChangeLevelInputProcessorFactory.jvm_getInstance_1)



