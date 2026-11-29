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

ScoreableInterface.jclass <- JR.newClass("ScoreableInterface", function() NULL, function() list(),
    list(), TRUE)
ScoreableInterface.jclinitDone <- FALSE
ScoreableInterface.jclinit <- function() {
    if (!ScoreableInterface.jclinitDone) {
        ScoreableInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(ScoreableInterface.jclass, "jm_getPoints_0")
JR.declareMethod(ScoreableInterface.jclass, "jm_addPoints_1")
JR.declareMethod(ScoreableInterface.jclass, "jm_removePoints_1")



