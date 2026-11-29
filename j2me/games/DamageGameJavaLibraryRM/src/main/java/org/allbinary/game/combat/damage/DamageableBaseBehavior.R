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

DamageableBaseBehavior.jclass <- JR.newClass("DamageableBaseBehavior", function() JObject.jclass, function() list(DamageableInterface.jclass),
    list(), FALSE)
DamageableBaseBehavior.jcell_instance <- NULL
DamageableBaseBehavior.jclinitDone <- FALSE
DamageableBaseBehavior.jclinit <- function() {
    if (!DamageableBaseBehavior.jclinitDone) {
        DamageableBaseBehavior.jclinitDone <<- TRUE
        DamageableBaseBehavior.jcell_instance <<- DamageableBaseBehavior.jnew_0()
    }
    invisible(NULL)
}
DamageableBaseBehavior.jstatic_instance <- function() { DamageableBaseBehavior.jclinit(); DamageableBaseBehavior.jcell_instance }
DamageableBaseBehavior.jsetstatic_instance <- function(jvalue) { DamageableBaseBehavior.jclinit(); DamageableBaseBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

DamageableBaseBehavior.jfields <- function(this) {
    invisible(NULL)
}
DamageableBaseBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DamageableBaseBehavior.jfields(this)
    invisible(this)
}
DamageableBaseBehavior.jnew_0 <- function() { this <- JR.newObject(DamageableBaseBehavior.jclass); DamageableBaseBehavior.jinit_0(this); this }

DamageableBaseBehavior.jm_getInstance_0 <- function() {
        return(DamageableBaseBehavior.jstatic_instance())
}

DamageableBaseBehavior.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(DamageableBaseBehavior.jclass, "jm_getName_0", DamageableBaseBehavior.jvm_getName_0)

DamageableBaseBehavior.jvm_damage_2 <- function(this, damage, damageType) {
}
JR.defineMethod(DamageableBaseBehavior.jclass, "jm_damage_2", DamageableBaseBehavior.jvm_damage_2)

DamageableBaseBehavior.jvm_getDamage_1 <- function(this, damageType) {
        return(6000)
}
JR.defineMethod(DamageableBaseBehavior.jclass, "jm_getDamage_1", DamageableBaseBehavior.jvm_getDamage_1)



