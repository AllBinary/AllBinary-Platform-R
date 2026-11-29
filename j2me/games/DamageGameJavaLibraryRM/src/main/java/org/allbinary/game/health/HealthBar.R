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

HealthBar.jclass <- JR.newClass("HealthBar", function() Paintable.jclass, function() list(HealthListenerInterface.jclass),
    list(animationInterface = NULL, healthInterface = NULL, allbinaryLayer = NULL), FALSE)
HealthBar.jclinitDone <- FALSE
HealthBar.jclinit <- function() {
    if (!HealthBar.jclinitDone) {
        HealthBar.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthBar.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HealthBar.jinit_4 <- function(this, layerInterface, healthInterface, animationInterface, direction) {
    Paintable.jinit_0(this)
    HealthBar.jfields(this)
        this$allbinaryLayer <- layerInterface
        this$animationInterface <- animationInterface
        this$healthInterface <- healthInterface
        JR.send(this$healthInterface, "jm_addListener_1", this)
        JR.send(this, "jm_onHealthChange_0")
    invisible(this)
}
HealthBar.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HealthBar.jclass); HealthBar.jinit_4(this, jp1, jp2, jp3, jp4); this }

HealthBar.jvm_onHealthChange_0 <- function(this) {
        JR.send(this$animationInterface, "jm_onHealthChange_1", JR.idiv(JR.imul(JR.send(this$healthInterface, "jm_getHealth_0"), JR.send(this$allbinaryLayer, "jm_getWidth_0")), JR.send(this$healthInterface, "jm_getMaxHealth_0")))
}
JR.defineMethod(HealthBar.jclass, "jm_onHealthChange_0", HealthBar.jvm_onHealthChange_0)

HealthBar.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, 0, 0)
}
JR.defineMethod(HealthBar.jclass, "jm_paint_1", HealthBar.jvm_paint_1)

HealthBar.jvm_paintThreed_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, 0, 0, 0)
}
JR.defineMethod(HealthBar.jclass, "jm_paintThreed_1", HealthBar.jvm_paintThreed_1)



