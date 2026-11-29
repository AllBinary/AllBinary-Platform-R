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
# package org.allbinary.debug

DebugInterface.jclass <- JR.newClass("DebugInterface", function() NULL, function() list(),
    list(), TRUE)
DebugInterface.jclinitDone <- FALSE
DebugInterface.jclinit <- function() {
    if (!DebugInterface.jclinitDone) {
        DebugInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(DebugInterface.jclass, "jm_start_0")
JR.declareMethod(DebugInterface.jclass, "jm_stop_0")
JR.declareMethod(DebugInterface.jclass, "jm_getStartTime_0")
JR.declareMethod(DebugInterface.jclass, "jm_getMaxTime_0")
JR.declareMethod(DebugInterface.jclass, "jm_isRunning_0")



