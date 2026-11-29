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
# package org.allbinary.game.ag.layer.pickup.health

HealLayer.jclass <- JR.newClass("HealLayer", function() AllBinaryLayer.jclass, function() list(HealthVisitorInterface.jclass),
    list(), FALSE)
HealLayer.jclinitDone <- FALSE
HealLayer.jclinit <- function() {
    if (!HealLayer.jclinitDone) {
        HealLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealLayer.jfields <- function(this) {
    invisible(NULL)
}

HealLayer.jinit_0 <- function(this) {
        AllBinaryLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0), ViewPosition.jm_getInstanceD_0())
        HealLayer.jfields(this)
    invisible(this)
}
HealLayer.jnew_0 <- function() { this <- JR.newObject(HealLayer.jclass); HealLayer.jinit_0(this); this }

HealLayer.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(HealLayer.jclass, "jm_paint_1", HealLayer.jvm_paint_1)

HealLayer.jvm_visit_1 <- function(this, healthInterface) {
        if (JR.send(healthInterface, "jm_isAlive_0")) {
            JR.send(healthInterface, "jm_healMax_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Heal attempt on dead: Does not currently occur", this, "visit")
        }
}
JR.defineMethod(HealLayer.jclass, "jm_visit_1", HealLayer.jvm_visit_1)



