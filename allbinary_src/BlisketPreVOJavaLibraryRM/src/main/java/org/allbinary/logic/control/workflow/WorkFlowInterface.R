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
# package org.allbinary.logic.control.workflow

#extends ValidationComponentInterface, ValidationInterface, ComponentInterface, DomNodeInterface, DataMappingInterface
WorkFlowInterface.jclass <- JR.newClass("WorkFlowInterface", function() NULL, function() list(),
    list(), TRUE)
WorkFlowInterface.jclinitDone <- FALSE
WorkFlowInterface.jclinit <- function() {
    if (!WorkFlowInterface.jclinitDone) {
        WorkFlowInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(WorkFlowInterface.jclass, "jm_getName_0")
JR.declareMethod(WorkFlowInterface.jclass, "jm_process_0")



