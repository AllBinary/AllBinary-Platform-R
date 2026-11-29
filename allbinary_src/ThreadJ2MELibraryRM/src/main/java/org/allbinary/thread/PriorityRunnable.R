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
# package org.allbinary.thread

PriorityRunnable.jclass <- JR.newClass("PriorityRunnable", function() NULL, function() list(Runnable.jclass),
    list(), TRUE)
PriorityRunnable.jclinitDone <- FALSE
PriorityRunnable.jclinit <- function() {
    if (!PriorityRunnable.jclinitDone) {
        PriorityRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(PriorityRunnable.jclass, "jm_getPriority_0")
JR.declareMethod(PriorityRunnable.jclass, "jm_isDone_0")
JR.declareMethod(PriorityRunnable.jclass, "jm_reset_0")



