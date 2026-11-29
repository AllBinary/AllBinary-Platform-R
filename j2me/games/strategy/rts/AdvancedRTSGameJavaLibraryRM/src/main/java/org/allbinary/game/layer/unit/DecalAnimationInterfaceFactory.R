# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

DecalAnimationInterfaceFactory.jclass <- JR.newClass("DecalAnimationInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
DecalAnimationInterfaceFactory.jcell_instance <- NULL
DecalAnimationInterfaceFactory.jclinitDone <- FALSE
DecalAnimationInterfaceFactory.jclinit <- function() {
    if (!DecalAnimationInterfaceFactory.jclinitDone) {
        DecalAnimationInterfaceFactory.jclinitDone <<- TRUE
        DecalAnimationInterfaceFactory.jcell_instance <<- DecalAnimationInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
DecalAnimationInterfaceFactory.jstatic_instance <- function() { DecalAnimationInterfaceFactory.jclinit(); DecalAnimationInterfaceFactory.jcell_instance }
DecalAnimationInterfaceFactory.jsetstatic_instance <- function(jvalue) { DecalAnimationInterfaceFactory.jclinit(); DecalAnimationInterfaceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

DecalAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}
DecalAnimationInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DecalAnimationInterfaceFactory.jfields(this)
    invisible(this)
}
DecalAnimationInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(DecalAnimationInterfaceFactory.jclass); DecalAnimationInterfaceFactory.jinit_0(this); this }

DecalAnimationInterfaceFactory.jm_getInstance_0 <- function() {
        return(DecalAnimationInterfaceFactory.jstatic_instance())
}

DecalAnimationInterfaceFactory.jvm_getAnimationFactory_2 <- function(this, basicGameResources, basicColor) {
        animationInterfaceFactoryInterface <- NULL
        if (JR.same(basicColor, JR.get(BasicColorFactory.jm_getInstance_0(), "RED"))) {
            animationInterfaceFactoryInterface <- JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(basicGameResources, "RESOURCE"))
        } else {
            animationInterfaceFactoryInterface <- NullRotationAnimationFactory.jm_getFactoryInstance_0()
        }
        return(animationInterfaceFactoryInterface)
}
JR.defineMethod(DecalAnimationInterfaceFactory.jclass, "jm_getAnimationFactory_2", DecalAnimationInterfaceFactory.jvm_getAnimationFactory_2)



