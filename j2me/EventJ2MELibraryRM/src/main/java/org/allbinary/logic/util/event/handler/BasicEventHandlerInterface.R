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
# package org.allbinary.logic.util.event.handler

BasicEventHandlerInterface.jclass <- JR.newClass("BasicEventHandlerInterface", function() NULL, function() list(),
    list(), TRUE)
BasicEventHandlerInterface.jclinitDone <- FALSE
BasicEventHandlerInterface.jclinit <- function() {
    if (!BasicEventHandlerInterface.jclinitDone) {
        BasicEventHandlerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(BasicEventHandlerInterface.jclass, "jm_addListenerInterface_1")
JR.declareMethod(BasicEventHandlerInterface.jclass, "jm_addListeners_1")
JR.declareMethod(BasicEventHandlerInterface.jclass, "jm_fireEvent_1")
JR.declareMethod(BasicEventHandlerInterface.jclass, "jm_removeAllListeners_0")
JR.declareMethod(BasicEventHandlerInterface.jclass, "jm_removeListener_1")



