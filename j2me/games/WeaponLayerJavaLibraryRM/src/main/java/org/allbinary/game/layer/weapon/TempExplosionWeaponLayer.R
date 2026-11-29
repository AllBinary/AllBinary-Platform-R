# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

TempExplosionWeaponLayer.jclass <- JR.newClass("TempExplosionWeaponLayer", function() SimpleWeaponLayer.jclass, function() list(),
    list(weaponProperties = NULL, timeDelayHelper = NULL), FALSE)
TempExplosionWeaponLayer.jclinitDone <- FALSE
TempExplosionWeaponLayer.jclinit <- function() {
    if (!TempExplosionWeaponLayer.jclinitDone) {
        TempExplosionWeaponLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TempExplosionWeaponLayer.jfields <- function(this) {
    this$weaponProperties <- WeaponProperties.jnew_5(JR.i64(-1), JR.i64(-1), 0, 1000, JR.i16(0))
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(0)
    invisible(NULL)
}

TempExplosionWeaponLayer.jinit_6 <- function(this, name, movement, animationInterface, rectangle, viewPosition, timeDelay) {
        SimpleWeaponLayer.jinit_8(this, name, RemoteInfo.jstatic_REMOTE_INFO(), JR.i32(-1), movement, animationInterface, SimpleWeaponLayer.jm_createDestroyed_0(), rectangle, viewPosition)
        TempExplosionWeaponLayer.jfields(this)
        JR.set(this$timeDelayHelper, "delay", timeDelay)
    invisible(this)
}
TempExplosionWeaponLayer.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(TempExplosionWeaponLayer.jclass); TempExplosionWeaponLayer.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

TempExplosionWeaponLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            JR.send(JR.send(this, "jm_getCollidableInferface_0"), "jm_collide_2", this, this)
            this$totalDamage <- JR.i32(JR.send(this, "jm_getInitDamage_0") + 1)
        }
        JR.sendSuper(TempExplosionWeaponLayer.jclass, this, "jm_processTick_1", allBinaryLayerManager)
}
JR.defineMethod(TempExplosionWeaponLayer.jclass, "jm_processTick_1", TempExplosionWeaponLayer.jvm_processTick_1)



