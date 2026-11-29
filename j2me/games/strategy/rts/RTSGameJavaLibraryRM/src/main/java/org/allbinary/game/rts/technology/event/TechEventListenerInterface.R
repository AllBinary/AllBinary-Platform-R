# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event

TechEventListenerInterface.jclass <- JR.newClass("TechEventListenerInterface", function() NULL, function() list(EventListenerInterface.jclass),
    list(), TRUE)
TechEventListenerInterface.jclinitDone <- FALSE
TechEventListenerInterface.jclinit <- function() {
    if (!TechEventListenerInterface.jclinitDone) {
        TechEventListenerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(TechEventListenerInterface.jclass, "jm_onTechEvent_1")



