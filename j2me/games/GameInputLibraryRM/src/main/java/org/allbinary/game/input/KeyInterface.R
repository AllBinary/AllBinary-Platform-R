# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

KeyInterface.jclass <- JR.newClass("KeyInterface", function() NULL, function() list(),
    list(), TRUE)
KeyInterface.jclinitDone <- FALSE
KeyInterface.jclinit <- function() {
    if (!KeyInterface.jclinitDone) {
        KeyInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(KeyInterface.jclass, "jm_keyPressed_1")
JR.declareMethod(KeyInterface.jclass, "jm_keyReleased_1")
JR.declareMethod(KeyInterface.jclass, "jm_keyPressedByDevice_2")
JR.declareMethod(KeyInterface.jclass, "jm_keyReleasedByDevice_2")



