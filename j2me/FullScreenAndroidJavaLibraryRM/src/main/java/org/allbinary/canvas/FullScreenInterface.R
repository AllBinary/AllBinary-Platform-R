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
# package org.allbinary.canvas

FullScreenInterface.jclass <- JR.newClass("FullScreenInterface", function() NULL, function() list(),
    list(), TRUE)
FullScreenInterface.jclinitDone <- FALSE
FullScreenInterface.jclinit <- function() {
    if (!FullScreenInterface.jclinitDone) {
        FullScreenInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(FullScreenInterface.jclass, "jm_isFullScreenMode_0")
JR.declareMethod(FullScreenInterface.jclass, "jm_setFullScreenMode_1")
JR.declareMethod(FullScreenInterface.jclass, "jm_stopWaiting_0")
JR.declareMethod(FullScreenInterface.jclass, "jm_waitOnNotify_1")



