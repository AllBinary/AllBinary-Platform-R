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

HealthBarFactory.jclass <- JR.newClass("HealthBarFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
HealthBarFactory.jclinitDone <- FALSE
HealthBarFactory.jclinit <- function() {
    if (!HealthBarFactory.jclinitDone) {
        HealthBarFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthBarFactory.jfields <- function(this) {
    invisible(NULL)
}
HealthBarFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HealthBarFactory.jfields(this)
    invisible(this)
}
HealthBarFactory.jnew_0 <- function() { this <- JR.newObject(HealthBarFactory.jclass); HealthBarFactory.jinit_0(this); this }

HealthBarFactory.jvm_getInstance_4 <- function(this, layerInterface, healthInterface, location, direction) {
        if (JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0")) {
            featuredAnimationInterfaceFactoryInterfaceFactory <- FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0()
            healthBarAnimationInterfaceFactory <- JR.send(featuredAnimationInterfaceFactoryInterfaceFactory, "jm_get_1", Health.jstatic_NAME())
            return(HealthBar.jnew_4(layerInterface, healthInterface, JR.send(healthBarAnimationInterfaceFactory, "jm_getInstanceByLocation_2", layerInterface, location), direction))
        } else {
            return(HealthBar.jnew_4(layerInterface, healthInterface, HealthBarTwodAnimation.jnew_2(layerInterface, location), direction))
        }
}
JR.defineMethod(HealthBarFactory.jclass, "jm_getInstance_4", HealthBarFactory.jvm_getInstance_4)



