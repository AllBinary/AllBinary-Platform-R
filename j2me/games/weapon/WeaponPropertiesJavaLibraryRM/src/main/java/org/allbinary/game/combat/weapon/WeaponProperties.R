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
# package org.allbinary.game.combat.weapon

WeaponProperties.jclass <- JR.newClass("WeaponProperties", function() SimpleWeaponProperties.jclass, function() list(),
    list(reloadTime = 0, targetingTime = 0, speed = NULL, MAX = 0, ZERO = 0), FALSE)
WeaponProperties.jcell_NULL_WEAPON_PROPERTIES <- NULL
WeaponProperties.jcell_messageSent <- FALSE
WeaponProperties.jcell_DAMAGE <- NULL
WeaponProperties.jcell_RANGE <- NULL
WeaponProperties.jcell_RELOAD <- NULL
WeaponProperties.jclinitDone <- FALSE
WeaponProperties.jclinit <- function() {
    if (!WeaponProperties.jclinitDone) {
        WeaponProperties.jclinitDone <<- TRUE
        WeaponProperties.jcell_NULL_WEAPON_PROPERTIES <<- WeaponProperties.jnew_5(0, 0, 0, 0, JR.i16(0))
        WeaponProperties.jcell_messageSent <<- FALSE
        WeaponProperties.jcell_DAMAGE <<- "Damage: "
        WeaponProperties.jcell_RANGE <<- "Range: "
        WeaponProperties.jcell_RELOAD <<- "Reload: "
    }
    invisible(NULL)
}
WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES <- function() { WeaponProperties.jclinit(); WeaponProperties.jcell_NULL_WEAPON_PROPERTIES }
WeaponProperties.jsetstatic_NULL_WEAPON_PROPERTIES <- function(jvalue) { WeaponProperties.jclinit(); WeaponProperties.jcell_NULL_WEAPON_PROPERTIES <<- jvalue; invisible(jvalue) }
WeaponProperties.jstatic_messageSent <- function() { WeaponProperties.jclinit(); WeaponProperties.jcell_messageSent }
WeaponProperties.jsetstatic_messageSent <- function(jvalue) { WeaponProperties.jclinit(); WeaponProperties.jcell_messageSent <<- jvalue; invisible(jvalue) }
WeaponProperties.jstatic_DAMAGE <- function() { WeaponProperties.jclinit(); WeaponProperties.jcell_DAMAGE }
WeaponProperties.jsetstatic_DAMAGE <- function(jvalue) { WeaponProperties.jclinit(); WeaponProperties.jcell_DAMAGE <<- jvalue; invisible(jvalue) }
WeaponProperties.jstatic_RANGE <- function() { WeaponProperties.jclinit(); WeaponProperties.jcell_RANGE }
WeaponProperties.jsetstatic_RANGE <- function(jvalue) { WeaponProperties.jclinit(); WeaponProperties.jcell_RANGE <<- jvalue; invisible(jvalue) }
WeaponProperties.jstatic_RELOAD <- function() { WeaponProperties.jclinit(); WeaponProperties.jcell_RELOAD }
WeaponProperties.jsetstatic_RELOAD <- function(jvalue) { WeaponProperties.jclinit(); WeaponProperties.jcell_RELOAD <<- jvalue; invisible(jvalue) }

WeaponProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$speed <- BasicDecimal.jstatic_ZERO_BIGDECIMAL()
    this$MAX <- 10240
    this$ZERO <- 0
    invisible(NULL)
}

WeaponProperties.jinit_5 <- function(this, reloadTime, targetingTime, speed, damage, dissipation) {
    SimpleWeaponProperties.jinit_0(this)
    WeaponProperties.jfields(this)
        if (speed < this$MAX && speed != 0 && !WeaponProperties.jstatic_messageSent()) {
            MESSAGE <- "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", MESSAGE), "jm_appendlong_1", speed)), this, JR.get(commonStrings, "CONSTRUCTOR"))
            WeaponProperties.jsetstatic_messageSent(TRUE)
        }
        JR.send(this, "jm_setReloadTime_1", reloadTime)
        JR.send(this, "jm_setTargetingTime_1", targetingTime)
        JR.send(this, "jm_setDamage_1", damage)
        JR.send(this, "jm_setDissipation_1", dissipation)
        JR.send(this, "jm_setSpeed_1", BasicDecimal.jnew_1(speed))
        if (dissipation != this$ZERO) {
            unscaledDamage <- JR.i64(JR.send(this$speed, "jm_getUnscaled_0") * damage)
            scaledDissipation <- JR.imul(dissipation, JR.send(this$speed, "jm_getScaledFactorValue_0"))
            value <- (JR.ldiv(unscaledDamage, scaledDissipation))
            JR.send(this, "jm_setRange_1", JR.idiv(JR.i32((JR.i64(value * 9))), 10))
        }
    invisible(this)
}
WeaponProperties.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(WeaponProperties.jclass); WeaponProperties.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

WeaponProperties.jvm_setReloadTime_1 <- function(this, reloadTime) {
        this$reloadTime <- reloadTime
}
JR.defineMethod(WeaponProperties.jclass, "jm_setReloadTime_1", WeaponProperties.jvm_setReloadTime_1)

WeaponProperties.jvm_getReloadTime_0 <- function(this) {
        return(this$reloadTime)
}
JR.defineMethod(WeaponProperties.jclass, "jm_getReloadTime_0", WeaponProperties.jvm_getReloadTime_0)

WeaponProperties.jvm_setTargetingTime_1 <- function(this, targetingTime) {
        this$targetingTime <- targetingTime
}
JR.defineMethod(WeaponProperties.jclass, "jm_setTargetingTime_1", WeaponProperties.jvm_setTargetingTime_1)

WeaponProperties.jvm_getTargetingTime_0 <- function(this) {
        return(this$targetingTime)
}
JR.defineMethod(WeaponProperties.jclass, "jm_getTargetingTime_0", WeaponProperties.jvm_getTargetingTime_0)

WeaponProperties.jvm_getSpeed_0 <- function(this) {
        return(this$speed)
}
JR.defineMethod(WeaponProperties.jclass, "jm_getSpeed_0", WeaponProperties.jvm_getSpeed_0)

WeaponProperties.jvm_setSpeed_1 <- function(this, speed) {
        this$speed <- speed
}
JR.defineMethod(WeaponProperties.jclass, "jm_setSpeed_1", WeaponProperties.jvm_setSpeed_1)

WeaponProperties.jvm_getDamageI_1 <- function(this, range) {
        return(JR.i32(JR.send(this, "jm_getDamage_0") - (JR.idiv((JR.imul(JR.send(this, "jm_getDissipation_0"), range)), JR.send(this$speed, "jm_getScaled_0")))))
}
JR.defineMethod(WeaponProperties.jclass, "jm_getDamageI_1", WeaponProperties.jvm_getDamageI_1)

WeaponProperties.jvm_toStringArray_0 <- function(this) {
        index <- 0
        stringArray <- JR.newArray(NULL, 3)
        stringBuffer <- StringMaker.jnew_0()
        JR.aset(stringArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, JR.toString(JR.send(JR.send(stringBuffer, "jm_append_1", WeaponProperties.jstatic_DAMAGE()), "jm_appendint_1", JR.send(this, "jm_getDamage_0"))))
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.aset(stringArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, JR.toString(JR.send(JR.send(stringBuffer, "jm_append_1", WeaponProperties.jstatic_RANGE()), "jm_appendint_1", JR.send(this, "jm_getRange_0"))))
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.aset(stringArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, JR.toString(JR.send(JR.send(stringBuffer, "jm_append_1", WeaponProperties.jstatic_RELOAD()), "jm_appendlong_1", JR.send(this, "jm_getReloadTime_0"))))
        return(stringArray)
}
JR.defineMethod(WeaponProperties.jclass, "jm_toStringArray_0", WeaponProperties.jvm_toStringArray_0)

WeaponProperties.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(stringBuffer, "jm_append_1", WeaponProperties.jstatic_DAMAGE()), "jm_appendint_1", JR.send(this, "jm_getDamage_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(JR.send(stringBuffer, "jm_append_1", WeaponProperties.jstatic_RANGE()), "jm_appendint_1", JR.send(this, "jm_getRange_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(JR.send(stringBuffer, "jm_append_1", WeaponProperties.jstatic_RELOAD()), "jm_appendlong_1", JR.send(this, "jm_getReloadTime_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(WeaponProperties.jclass, "jm_toString_0", WeaponProperties.jvm_toString_0)



