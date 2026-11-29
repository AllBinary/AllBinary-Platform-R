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

HighScoresInterface.jclass <- JR.newClass("HighScoresInterface", function() NULL, function() list(),
    list(), TRUE)
HighScoresInterface.jclinitDone <- FALSE
HighScoresInterface.jclinit <- function() {
    if (!HighScoresInterface.jclinitDone) {
        HighScoresInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(HighScoresInterface.jclass, "jm_getList_0")
JR.declareMethod(HighScoresInterface.jclass, "jm_addHighScore_1")
JR.declareMethod(HighScoresInterface.jclass, "jm_getTotal_0")
JR.declareMethod(HighScoresInterface.jclass, "jm_isBestScore_1")



