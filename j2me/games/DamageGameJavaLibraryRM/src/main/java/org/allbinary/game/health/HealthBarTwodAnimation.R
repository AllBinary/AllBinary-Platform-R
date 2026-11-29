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

HealthBarTwodAnimation.jclass <- JR.newClass("HealthBarTwodAnimation", function() HealthBarAnimation.jclass, function() list(),
    list(), FALSE)
HealthBarTwodAnimation.jclinitDone <- FALSE
HealthBarTwodAnimation.jclinit <- function() {
    if (!HealthBarTwodAnimation.jclinitDone) {
        HealthBarTwodAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthBarTwodAnimation.jfields <- function(this) {
    invisible(NULL)
}

HealthBarTwodAnimation.jinit_2 <- function(this, layerInterface, location) {
        HealthBarAnimation.jinit_2(this, layerInterface, location)
        HealthBarTwodAnimation.jfields(this)
    invisible(this)
}
HealthBarTwodAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HealthBarTwodAnimation.jclass); HealthBarTwodAnimation.jinit_2(this, jp1, jp2); this }

HealthBarTwodAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        ax <- JR.send(JR.send(this$allbinaryLayer, "jm_getViewPosition_0"), "jm_getX_0")
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, this$basicColor, this$colorP)
        JR.send(graphics, "jm_fillRect_4", ax, JR.i32(JR.send(this, "jm_getY_0") - 1), this$x2, this$thickness)
}
JR.defineMethod(HealthBarTwodAnimation.jclass, "jm_paintXY_3", HealthBarTwodAnimation.jvm_paintXY_3)



