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
# package org.allbinary.game.ag.life

LifeInterface.jclass <- JR.newClass("LifeInterface", function() NULL, function() list(),
    list(), TRUE)
LifeInterface.jclinitDone <- FALSE
LifeInterface.jclinit <- function() {
    if (!LifeInterface.jclinitDone) {
        LifeInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(LifeInterface.jclass, "jm_get_0")
JR.declareMethod(LifeInterface.jclass, "jm_set_1")
JR.declareMethod(LifeInterface.jclass, "jm_reset_0")
JR.declareMethod(LifeInterface.jclass, "jm_add_1")
JR.declareMethod(LifeInterface.jclass, "jm_deaths_1")
JR.declareMethod(LifeInterface.jclass, "jm_getMaxlives_0")
JR.declareMethod(LifeInterface.jclass, "jm_isAlive_0")



