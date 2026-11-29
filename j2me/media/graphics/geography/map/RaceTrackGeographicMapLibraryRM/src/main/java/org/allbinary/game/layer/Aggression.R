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
# package org.allbinary.game.layer

Aggression.jclass <- JR.newClass("Aggression", function() JObject.jclass, function() list(),
    list(ram = NULL, projectile = NULL, drops = NULL), FALSE)
Aggression.jclinitDone <- FALSE
Aggression.jclinit <- function() {
    if (!Aggression.jclinitDone) {
        Aggression.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Aggression.jfields <- function(this) {
    this$ram <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    this$projectile <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    this$drops <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    invisible(NULL)
}

Aggression.jinit_3 <- function(this, ram, projectile, drops) {
    JObject.jinit_0(this)
    Aggression.jfields(this)
        JR.send(this, "jm_setRam_1", ram)
        JR.send(this, "jm_setProjectile_1", projectile)
        JR.send(this, "jm_setDrops_1", drops)
    invisible(this)
}
Aggression.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(Aggression.jclass); Aggression.jinit_3(this, jp1, jp2, jp3); this }

Aggression.jvm_getRam_0 <- function(this) {
        return(this$ram)
}
JR.defineMethod(Aggression.jclass, "jm_getRam_0", Aggression.jvm_getRam_0)

Aggression.jvm_setRam_1 <- function(this, ram) {
        this$ram <- ram
}
JR.defineMethod(Aggression.jclass, "jm_setRam_1", Aggression.jvm_setRam_1)

Aggression.jvm_getProjectile_0 <- function(this) {
        return(this$projectile)
}
JR.defineMethod(Aggression.jclass, "jm_getProjectile_0", Aggression.jvm_getProjectile_0)

Aggression.jvm_setProjectile_1 <- function(this, projectile) {
        this$projectile <- projectile
}
JR.defineMethod(Aggression.jclass, "jm_setProjectile_1", Aggression.jvm_setProjectile_1)

Aggression.jvm_getDrops_0 <- function(this) {
        return(this$drops)
}
JR.defineMethod(Aggression.jclass, "jm_getDrops_0", Aggression.jvm_getDrops_0)

Aggression.jvm_setDrops_1 <- function(this, drops) {
        this$drops <- drops
}
JR.defineMethod(Aggression.jclass, "jm_setDrops_1", Aggression.jvm_setDrops_1)



