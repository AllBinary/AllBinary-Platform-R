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

GameInputInterface.jclass <- JR.newClass("GameInputInterface", function() NULL, function() list(NamedInterface.jclass),
    list(), TRUE)
GameInputInterface.jclinitDone <- FALSE
GameInputInterface.jclinit <- function() {
    if (!GameInputInterface.jclinitDone) {
        GameInputInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(GameInputInterface.jclass, "jm_processInput_1")
JR.declareMethod(GameInputInterface.jclass, "jm_initInputProcessors_0")



