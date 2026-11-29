# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

HighScoresHelperBaseInterface.jclass <- JR.newClass("HighScoresHelperBaseInterface", function() NULL, function() list(HighScoresResultsListener.jclass),
    list(), TRUE)
HighScoresHelperBaseInterface.jclinitDone <- FALSE
HighScoresHelperBaseInterface.jclinit <- function() {
    if (!HighScoresHelperBaseInterface.jclinitDone) {
        HighScoresHelperBaseInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(HighScoresHelperBaseInterface.jclass, "jm_setSelectedHighScores_1")
JR.declareMethod(HighScoresHelperBaseInterface.jclass, "jm_getHighScoresArray_0")
JR.declareMethod(HighScoresHelperBaseInterface.jclass, "jm_getSelectedHighScores_0")



