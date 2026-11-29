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

HealthBarAnimation.jclass <- JR.newClass("HealthBarAnimation", function() Animation.jclass, function() list(),
    list(basicColorFactory = NULL, x2 = 0, thickness = 0, location = 0, allbinaryLayer = NULL), FALSE)
HealthBarAnimation.jclinitDone <- FALSE
HealthBarAnimation.jclinit <- function() {
    if (!HealthBarAnimation.jclinitDone) {
        HealthBarAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthBarAnimation.jfields <- function(this) {
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HealthBarAnimation.jinit_2 <- function(this, layerInterface, location) {
    Animation.jinit_0(this)
    HealthBarAnimation.jfields(this)
        this$allbinaryLayer <- layerInterface
        this$location <- location
        basicHudFactory <- BasicHudFactory.jm_getInstance_0()
        if (this$location != JR.get(basicHudFactory, "TOPLEFT") && this$location != JR.get(basicHudFactory, "BOTTOMLEFT")) {
            JR.throw(Exception.jnew_1("Location Not Valid"))
        }
        if (JR.send(layerInterface, "jm_getWidth_0") > 40) {
            this$thickness <- 3
        } else if (JR.send(layerInterface, "jm_getWidth_0") > 20) {
            this$thickness <- 2
        } else {
            this$thickness <- 1
        }
    invisible(this)
}
HealthBarAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HealthBarAnimation.jclass); HealthBarAnimation.jinit_2(this, jp1, jp2); this }

HealthBarAnimation.jvm_onHealthChange_1 <- function(this, newX2) {
        this$x2 <- newX2
        quarter <- (JR.shr(JR.send(this$allbinaryLayer, "jm_getWidth_0"), 2))
        if (this$x2 > JR.imul(quarter, 3)) {
            this$basicColor <- JR.get(this$basicColorFactory, "GREEN")
            this$colorP <- JR.send(this$basicColor, "jm_intValue_0")
        } else if (this$x2 > JR.imul(quarter, 2)) {
            this$basicColor <- JR.get(this$basicColorFactory, "YELLOW")
            this$colorP <- JR.send(this$basicColor, "jm_intValue_0")
        } else if (this$x2 > quarter) {
            this$basicColor <- JR.get(this$basicColorFactory, "ORANGE")
            this$colorP <- JR.send(this$basicColor, "jm_intValue_0")
        } else {
            this$basicColor <- JR.get(this$basicColorFactory, "RED")
            this$colorP <- JR.send(this$basicColor, "jm_intValue_0")
        }
}
JR.defineMethod(HealthBarAnimation.jclass, "jm_onHealthChange_1", HealthBarAnimation.jvm_onHealthChange_1)

HealthBarAnimation.jvm_getY_0 <- function(this) {
        basicHudFactory <- BasicHudFactory.jm_getInstance_0()
        if (this$location == JR.get(basicHudFactory, "TOPLEFT")) {
            return(JR.i32(JR.send(JR.send(this$allbinaryLayer, "jm_getViewPosition_0"), "jm_getY_0") - 4))
        } else if (this$location == JR.get(basicHudFactory, "BOTTOMLEFT")) {
            return(JR.i32(JR.send(JR.send(this$allbinaryLayer, "jm_getViewPosition_0"), "jm_getY2_0") + 4))
        }
        return(JR.i32(-1))
}
JR.defineMethod(HealthBarAnimation.jclass, "jm_getY_0", HealthBarAnimation.jvm_getY_0)



