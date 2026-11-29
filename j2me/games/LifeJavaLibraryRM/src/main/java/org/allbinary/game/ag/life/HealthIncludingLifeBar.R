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
# package org.allbinary.game.ag.life

HealthIncludingLifeBar.jclass <- JR.newClass("HealthIncludingLifeBar", function() Paintable.jclass, function() list(HealthListenerInterface.jclass),
    list(animationInterface = NULL, life = NULL, healthInterface = NULL, allbinaryLayer = NULL), FALSE)
HealthIncludingLifeBar.jclinitDone <- FALSE
HealthIncludingLifeBar.jclinit <- function() {
    if (!HealthIncludingLifeBar.jclinitDone) {
        HealthIncludingLifeBar.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthIncludingLifeBar.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HealthIncludingLifeBar.jinit_5 <- function(this, layerInterface, life, healthInterface, animationInterface, direction) {
    Paintable.jinit_0(this)
    HealthIncludingLifeBar.jfields(this)
        this$allbinaryLayer <- layerInterface
        this$animationInterface <- animationInterface
        this$life <- life
        this$healthInterface <- healthInterface
        JR.send(this$healthInterface, "jm_addListener_1", this)
        JR.send(this, "jm_onHealthChange_0")
    invisible(this)
}
HealthIncludingLifeBar.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(HealthIncludingLifeBar.jclass); HealthIncludingLifeBar.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

HealthIncludingLifeBar.jm_createHealthIncludingLifeBar_5 <- function(layerInterface, life, healthInterface, location, direction) {
        return(HealthIncludingLifeBar.jnew_5(layerInterface, life, healthInterface, HealthBarTwodAnimation.jnew_2(layerInterface, location), direction))
}

HealthIncludingLifeBar.jvm_onHealthChange_0 <- function(this) {
        JR.send(this$animationInterface, "jm_onHealthChange_1", JR.idiv((JR.imul((JR.i32(JR.send(this$healthInterface, "jm_getHealth_0") + (JR.imul(JR.send(this$healthInterface, "jm_getMaxHealth_0"), JR.send(this$life, "jm_get_0"))))), JR.send(this$allbinaryLayer, "jm_getWidth_0"))), (JR.i32(JR.send(this$healthInterface, "jm_getMaxHealth_0") + (JR.imul(JR.send(this$healthInterface, "jm_getMaxHealth_0"), JR.send(this$life, "jm_getStartLives_0")))))))
}
JR.defineMethod(HealthIncludingLifeBar.jclass, "jm_onHealthChange_0", HealthIncludingLifeBar.jvm_onHealthChange_0)

HealthIncludingLifeBar.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, 0, 0)
}
JR.defineMethod(HealthIncludingLifeBar.jclass, "jm_paint_1", HealthIncludingLifeBar.jvm_paint_1)

HealthIncludingLifeBar.jvm_paintThreed_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, 0, 0, 0)
}
JR.defineMethod(HealthIncludingLifeBar.jclass, "jm_paintThreed_1", HealthIncludingLifeBar.jvm_paintThreed_1)



