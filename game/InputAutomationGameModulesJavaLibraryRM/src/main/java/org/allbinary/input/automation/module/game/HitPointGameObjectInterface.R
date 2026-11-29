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
# package org.allbinary.input.automation.module.game

HitPointGameObjectInterface.jclass <- JR.newClass("HitPointGameObjectInterface", function() NULL, function() list(MeteredGameObjectInterface.jclass),
    list(), TRUE)
HitPointGameObjectInterface.jclinitDone <- FALSE
HitPointGameObjectInterface.jclinit <- function() {
    if (!HitPointGameObjectInterface.jclinitDone) {
        HitPointGameObjectInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(HitPointGameObjectInterface.jclass, "jm_isMoreThan_1")
JR.declareMethod(HitPointGameObjectInterface.jclass, "jm_isCloseDeath_0")
JR.declareMethod(HitPointGameObjectInterface.jclass, "jm_isDamaged_0")



