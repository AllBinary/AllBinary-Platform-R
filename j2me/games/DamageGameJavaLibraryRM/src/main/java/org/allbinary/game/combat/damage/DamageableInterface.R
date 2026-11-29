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
# package org.allbinary.game.combat.damage

DamageableInterface.jclass <- JR.newClass("DamageableInterface", function() NULL, function() list(NamedInterface.jclass),
    list(), TRUE)
DamageableInterface.jclinitDone <- FALSE
DamageableInterface.jclinit <- function() {
    if (!DamageableInterface.jclinitDone) {
        DamageableInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(DamageableInterface.jclass, "jm_damage_2")
JR.declareMethod(DamageableInterface.jclass, "jm_getDamage_1")



