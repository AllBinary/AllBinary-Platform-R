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
# package org.allbinary.physics.movement

MovementInterface.jclass <- JR.newClass("MovementInterface", function() NULL, function() list(),
    list(), TRUE)
MovementInterface.jclinitDone <- FALSE
MovementInterface.jclinit <- function() {
    if (!MovementInterface.jclinitDone) {
        MovementInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(MovementInterface.jclass, "jm_init_3")
JR.declareMethod(MovementInterface.jclass, "jm_process_1")
JR.declareMethod(MovementInterface.jclass, "jm_stop_0")



