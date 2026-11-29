# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

RTSInterface.jclass <- JR.newClass("RTSInterface", function() NULL, function() list(),
    list(), TRUE)
RTSInterface.jclinitDone <- FALSE
RTSInterface.jclinit <- function() {
    if (!RTSInterface.jclinitDone) {
        RTSInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(RTSInterface.jclass, "jm_isSelfUpgradeable_0")
JR.declareMethod(RTSInterface.jclass, "jm_isCompleted_0")
JR.declareMethod(RTSInterface.jclass, "jm_getPercentComplete_0")
JR.declareMethod(RTSInterface.jclass, "jm_getLevel_0")
JR.declareMethod(RTSInterface.jclass, "jm_getMaxLevel_0")
JR.declareMethod(RTSInterface.jclass, "jm_getCost_0")
JR.declareMethod(RTSInterface.jclass, "jm_downgrade_0")
JR.declareMethod(RTSInterface.jclass, "jm_getDowngradeCost_0")
JR.declareMethod(RTSInterface.jclass, "jm_isDowngradeable_0")
JR.declareMethod(RTSInterface.jclass, "jm_getUpgradeCost_0")
JR.declareMethod(RTSInterface.jclass, "jm_isUpgradeable_0")
JR.declareMethod(RTSInterface.jclass, "jm_upgrade_0")



