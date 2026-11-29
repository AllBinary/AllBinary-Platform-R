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
# package org.allbinary.thread

RunnableInterface.jclass <- JR.newClass("RunnableInterface", function() NULL, function() list(Runnable.jclass),
    list(), TRUE)
RunnableInterface.jclinitDone <- FALSE
RunnableInterface.jclinit <- function() {
    if (!RunnableInterface.jclinitDone) {
        RunnableInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(RunnableInterface.jclass, "jm_isRunning_0")
JR.declareMethod(RunnableInterface.jclass, "jm_setRunning_1")
JR.declareMethod(RunnableInterface.jclass, "jm_setThread_1")



