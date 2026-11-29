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
# package org.allbinary.game.health

Health.jclass <- JR.newClass("Health", function() JObject.jclass, function() list(HealthInterface.jclass),
    list(health = 0, maxHealth = 0, healthListenerInterface = NULL), FALSE)
Health.jcell_NULL_HEALTH <- NULL
Health.jcell_NAME <- NULL
Health.jcell_HEALTH_LABEL <- NULL
Health.jcell_MAX_HEALTH_LABEL <- NULL
Health.jclinitDone <- FALSE
Health.jclinit <- function() {
    if (!Health.jclinitDone) {
        Health.jclinitDone <<- TRUE
        Health.jcell_NULL_HEALTH <<- Health.jnew_1(0)
        Health.jcell_NAME <<- "Health Resource"
        Health.jcell_HEALTH_LABEL <<- "Health: "
        Health.jcell_MAX_HEALTH_LABEL <<- " Max: "
    }
    invisible(NULL)
}
Health.jstatic_NULL_HEALTH <- function() { Health.jclinit(); Health.jcell_NULL_HEALTH }
Health.jsetstatic_NULL_HEALTH <- function(jvalue) { Health.jclinit(); Health.jcell_NULL_HEALTH <<- jvalue; invisible(jvalue) }
Health.jstatic_NAME <- function() { Health.jclinit(); Health.jcell_NAME }
Health.jsetstatic_NAME <- function(jvalue) { Health.jclinit(); Health.jcell_NAME <<- jvalue; invisible(jvalue) }
Health.jstatic_HEALTH_LABEL <- function() { Health.jclinit(); Health.jcell_HEALTH_LABEL }
Health.jsetstatic_HEALTH_LABEL <- function(jvalue) { Health.jclinit(); Health.jcell_HEALTH_LABEL <<- jvalue; invisible(jvalue) }
Health.jstatic_MAX_HEALTH_LABEL <- function() { Health.jclinit(); Health.jcell_MAX_HEALTH_LABEL }
Health.jsetstatic_MAX_HEALTH_LABEL <- function(jvalue) { Health.jclinit(); Health.jcell_MAX_HEALTH_LABEL <<- jvalue; invisible(jvalue) }

Health.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$healthListenerInterface <- NullHealthListener.jstatic_NULL_HEALTH_LISTENER()
    invisible(NULL)
}

Health.jinit_1 <- function(this, maxHealth) {
    JObject.jinit_0(this)
    Health.jfields(this)
        JR.send(this, "jm_setMaxHealth_1", maxHealth)
        JR.send(this, "jm_setHealth_1", maxHealth)
    invisible(this)
}
Health.jnew_1 <- function(jp1) { this <- JR.newObject(Health.jclass); Health.jinit_1(this, jp1); this }

Health.jvm_heal_1 <- function(this, ahealth) {
        newHealth <- JR.i32(JR.send(this, "jm_getHealth_0") + ahealth)
        if (newHealth > JR.send(this, "jm_getMaxHealth_0")) {
            JR.send(this, "jm_setHealth_1", JR.send(this, "jm_getMaxHealth_0"))
        } else {
            JR.send(this, "jm_setHealth_1", newHealth)
        }
}
JR.defineMethod(Health.jclass, "jm_heal_1", Health.jvm_heal_1)

Health.jvm_healMax_0 <- function(this) {
        JR.send(this, "jm_setHealth_1", JR.send(this, "jm_getMaxHealth_0"))
}
JR.defineMethod(Health.jclass, "jm_healMax_0", Health.jvm_healMax_0)

Health.jvm_isDamaged_0 <- function(this) {
        if (JR.send(this, "jm_getHealth_0") != JR.send(this, "jm_getMaxHealth_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(Health.jclass, "jm_isDamaged_0", Health.jvm_isDamaged_0)

Health.jvm_damage_1 <- function(this, ahealth) {
        if (ahealth < 0) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "******* Trying to heal when damaging. Damage: ")
            JR.send(stringBuffer, "jm_appendint_1", ahealth)
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_toString_0"))
            ForcedLogUtil.jm_log_2(JR.toString(stringBuffer), this)
            return(invisible(NULL))
        }
        health <- JR.i32(JR.send(this, "jm_getHealth_0") - ahealth)
        JR.send(this, "jm_setHealth_1", health)
}
JR.defineMethod(Health.jclass, "jm_damage_1", Health.jvm_damage_1)

Health.jvm_isAlive_0 <- function(this) {
        if (JR.send(this, "jm_getHealth_0") <= 0) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(Health.jclass, "jm_isAlive_0", Health.jvm_isAlive_0)

Health.jvm_getMaxHealth_0 <- function(this) {
        return(this$maxHealth)
}
JR.defineMethod(Health.jclass, "jm_getMaxHealth_0", Health.jvm_getMaxHealth_0)

Health.jvm_setMaxHealth_1 <- function(this, maxHealth) {
        this$maxHealth <- maxHealth
}
JR.defineMethod(Health.jclass, "jm_setMaxHealth_1", Health.jvm_setMaxHealth_1)

Health.jvm_setHealth_1 <- function(this, health) {
        if (health > JR.send(this, "jm_getMaxHealth_0")) {
            this$health <- JR.send(this, "jm_getMaxHealth_0")
        } else if (health < 0) {
            this$health <- 0
        } else {
            this$health <- health
        }
        if (!is.null(this$healthListenerInterface)) {
            JR.send(this$healthListenerInterface, "jm_onHealthChange_0")
        }
}
JR.defineMethod(Health.jclass, "jm_setHealth_1", Health.jvm_setHealth_1)

Health.jvm_getHealth_0 <- function(this) {
        return(this$health)
}
JR.defineMethod(Health.jclass, "jm_getHealth_0", Health.jvm_getHealth_0)

Health.jvm_addListener_1 <- function(this, healthGraphic) {
        this$healthListenerInterface <- healthGraphic
}
JR.defineMethod(Health.jclass, "jm_addListener_1", Health.jvm_addListener_1)

Health.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", Health.jstatic_HEALTH_LABEL())
        JR.send(stringBuffer, "jm_appendint_1", this$health)
        JR.send(stringBuffer, "jm_append_1", Health.jstatic_MAX_HEALTH_LABEL())
        JR.send(stringBuffer, "jm_appendint_1", this$maxHealth)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Health.jclass, "jm_toString_0", Health.jvm_toString_0)



