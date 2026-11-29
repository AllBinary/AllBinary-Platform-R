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
# package org.allbinary.game.ag.layer.pickup.life

LifeLayer.jclass <- JR.newClass("LifeLayer", function() AllBinaryLayer.jclass, function() list(LifeVisitorInterface.jclass),
    list(), FALSE)
LifeLayer.jclinitDone <- FALSE
LifeLayer.jclinit <- function() {
    if (!LifeLayer.jclinitDone) {
        LifeLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LifeLayer.jfields <- function(this) {
    invisible(NULL)
}

LifeLayer.jinit_0 <- function(this) {
        AllBinaryLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0), ViewPosition.jm_getInstanceD_0())
        LifeLayer.jfields(this)
    invisible(this)
}
LifeLayer.jnew_0 <- function() { this <- JR.newObject(LifeLayer.jclass); LifeLayer.jinit_0(this); this }

LifeLayer.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(LifeLayer.jclass, "jm_paint_1", LifeLayer.jvm_paint_1)

LifeLayer.jvm_visit_1 <- function(this, lifeInterface) {
        JR.send(lifeInterface, "jm_add_1", JR.i16(1))
}
JR.defineMethod(LifeLayer.jclass, "jm_visit_1", LifeLayer.jvm_visit_1)



