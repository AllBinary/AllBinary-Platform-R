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
# package org.allbinary.game.combat

CombatBaseBehavior.jclass <- JR.newClass("CombatBaseBehavior", function() JObject.jclass, function() list(),
    list(damageableBaseBehavior = NULL, destroyableBaseBehavior = NULL, readyForExplosion = FALSE), FALSE)
CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR <- NULL
CombatBaseBehavior.jclinitDone <- FALSE
CombatBaseBehavior.jclinit <- function() {
    if (!CombatBaseBehavior.jclinitDone) {
        CombatBaseBehavior.jclinitDone <<- TRUE
        CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR <<- CombatBaseBehavior.jnew_2(DamageableBaseBehavior.jm_getInstance_0(), DestroyableBaseBehavior.jm_getInstance_0())
    }
    invisible(NULL)
}
CombatBaseBehavior.jstatic_NULL_COMBAT_BEHAVIOR <- function() { CombatBaseBehavior.jclinit(); CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR }
CombatBaseBehavior.jsetstatic_NULL_COMBAT_BEHAVIOR <- function(jvalue) { CombatBaseBehavior.jclinit(); CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR <<- jvalue; invisible(jvalue) }

CombatBaseBehavior.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CombatBaseBehavior.jinit_2 <- function(this, damageableBaseBehavior, destroyableBaseBehavior) {
    JObject.jinit_0(this)
    CombatBaseBehavior.jfields(this)
        this$damageableBaseBehavior <- damageableBaseBehavior
        this$destroyableBaseBehavior <- destroyableBaseBehavior
    invisible(this)
}
CombatBaseBehavior.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CombatBaseBehavior.jclass); CombatBaseBehavior.jinit_2(this, jp1, jp2); this }

CombatBaseBehavior.jvm_getDamageableBaseBehavior_0 <- function(this) {
        return(this$damageableBaseBehavior)
}
JR.defineMethod(CombatBaseBehavior.jclass, "jm_getDamageableBaseBehavior_0", CombatBaseBehavior.jvm_getDamageableBaseBehavior_0)

CombatBaseBehavior.jvm_getDestroyableBaseBehavior_0 <- function(this) {
        return(this$destroyableBaseBehavior)
}
JR.defineMethod(CombatBaseBehavior.jclass, "jm_getDestroyableBaseBehavior_0", CombatBaseBehavior.jvm_getDestroyableBaseBehavior_0)

CombatBaseBehavior.jvm_isReadyForExplosion_0 <- function(this) {
        return(this$readyForExplosion)
}
JR.defineMethod(CombatBaseBehavior.jclass, "jm_isReadyForExplosion_0", CombatBaseBehavior.jvm_isReadyForExplosion_0)

CombatBaseBehavior.jvm_setReadyForExplosion_1 <- function(this, readyForExplosion) {
        this$readyForExplosion <- readyForExplosion
}
JR.defineMethod(CombatBaseBehavior.jclass, "jm_setReadyForExplosion_1", CombatBaseBehavior.jvm_setReadyForExplosion_1)



