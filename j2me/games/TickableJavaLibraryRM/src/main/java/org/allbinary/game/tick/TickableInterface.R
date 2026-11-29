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
# package org.allbinary.game.tick

TickableInterface.jclass <- JR.newClass("TickableInterface", function() NULL, function() list(NamedInterface.jclass),
    list(), TRUE)
TickableInterface.jclinitDone <- FALSE
TickableInterface.jclinit <- function() {
    if (!TickableInterface.jclinitDone) {
        TickableInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(TickableInterface.jclass, "jm_processTick_1")



