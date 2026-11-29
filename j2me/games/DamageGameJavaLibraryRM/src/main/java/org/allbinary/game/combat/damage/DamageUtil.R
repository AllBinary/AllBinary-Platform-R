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

DamageUtil.jclass <- JR.newClass("DamageUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, COLLIDE = NULL), FALSE)
DamageUtil.jcell_instance <- NULL
DamageUtil.jclinitDone <- FALSE
DamageUtil.jclinit <- function() {
    if (!DamageUtil.jclinitDone) {
        DamageUtil.jclinitDone <<- TRUE
        DamageUtil.jcell_instance <<- DamageUtil.jnew_0()
    }
    invisible(NULL)
}
DamageUtil.jstatic_instance <- function() { DamageUtil.jclinit(); DamageUtil.jcell_instance }
DamageUtil.jsetstatic_instance <- function(jvalue) { DamageUtil.jclinit(); DamageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DamageUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$COLLIDE <- "collide"
    invisible(NULL)
}

DamageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DamageUtil.jfields(this)
    invisible(this)
}
DamageUtil.jnew_0 <- function() { this <- JR.newObject(DamageUtil.jclass); DamageUtil.jinit_0(this); this }

DamageUtil.jm_getInstance_0 <- function() {
        return(DamageUtil.jstatic_instance())
}

DamageUtil.jvm_process_2 <- function(this, damageableInterface, damageableInterface2) {
        JR.send(damageableInterface, "jm_damage_2", JR.send(damageableInterface2, "jm_getDamage_1", 0), 0)
}
JR.defineMethod(DamageUtil.jclass, "jm_process_2", DamageUtil.jvm_process_2)

DamageUtil.jvm_debugDamage_2 <- function(this, collidableInterfaceCompositeInterface1, collidableInterfaceCompositeInterface) {
        collidableDestroyableDamageableLayer <- collidableInterfaceCompositeInterface
        damage <- JR.send(collidableDestroyableDamageableLayer, "jm_getDamage_1", 0)
        if (damage > 20000) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Collision ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(collidableInterfaceCompositeInterface1))
            JR.send(stringBuffer, "jm_append_1", " with: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(collidableInterfaceCompositeInterface))
            JR.send(stringBuffer, "jm_append_1", " damage: ")
            JR.send(stringBuffer, "jm_appendint_1", damage)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), collidableInterfaceCompositeInterface1, this$COLLIDE)
        }
}
JR.defineMethod(DamageUtil.jclass, "jm_debugDamage_2", DamageUtil.jvm_debugDamage_2)



