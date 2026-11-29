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
# package org.allbinary.game.ag.layer.pickup.points

PointsLayer.jclass <- JR.newClass("PointsLayer", function() AllBinaryLayer.jclass, function() list(),
    list(points = 0), FALSE)
PointsLayer.jclinitDone <- FALSE
PointsLayer.jclinit <- function() {
    if (!PointsLayer.jclinitDone) {
        PointsLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PointsLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PointsLayer.jinit_1 <- function(this, points) {
        AllBinaryLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0), ViewPosition.jm_getInstanceD_0())
        PointsLayer.jfields(this)
        this$points <- points
    invisible(this)
}
PointsLayer.jnew_1 <- function(jp1) { this <- JR.newObject(PointsLayer.jclass); PointsLayer.jinit_1(this, jp1); this }

PointsLayer.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(PointsLayer.jclass, "jm_paint_1", PointsLayer.jvm_paint_1)

PointsLayer.jvm_visit_1 <- function(this, scoreableInterface) {
        JR.send(scoreableInterface, "jm_addPoints_1", this$points)
}
JR.defineMethod(PointsLayer.jclass, "jm_visit_1", PointsLayer.jvm_visit_1)



