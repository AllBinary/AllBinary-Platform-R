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
# package org.allbinary.business.init

InitInfoInterface.jclass <- JR.newClass("InitInfoInterface", function() NULL, function() list(),
    list(), TRUE)
InitInfoInterface.jclinitDone <- FALSE
InitInfoInterface.jclinit <- function() {
    if (!InitInfoInterface.jclinitDone) {
        InitInfoInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(InitInfoInterface.jclass, "jm_isTesting_0")
JR.declareMethod(InitInfoInterface.jclass, "jm_getTesting_0")
JR.declareMethod(InitInfoInterface.jclass, "jm_getTestHtmlPath_0")
JR.declareMethod(InitInfoInterface.jclass, "jm_getMainPath_0")
JR.declareMethod(InitInfoInterface.jclass, "jm_setTesting_1")
JR.declareMethod(InitInfoInterface.jclass, "jm_setTestHtmlPath_1")
JR.declareMethod(InitInfoInterface.jclass, "jm_setMainPath_1")
JR.declareMethod(InitInfoInterface.jclass, "jm_isTestingValid_1")
JR.declareMethod(InitInfoInterface.jclass, "jm_isTestHtmlPathValid_1")
JR.declareMethod(InitInfoInterface.jclass, "jm_isMainPathValid_1")



