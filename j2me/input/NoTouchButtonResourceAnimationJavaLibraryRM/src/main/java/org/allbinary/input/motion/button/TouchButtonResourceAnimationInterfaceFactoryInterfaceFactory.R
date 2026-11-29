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
# package org.allbinary.input.motion.button

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass <- JR.newClass("TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory", function() BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, function() list(),
    list(), FALSE)
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinitDone <- FALSE
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinit <- function() {
    if (!TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinitDone) {
        TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1 <- function(this, name) {
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4(this, name, JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0"), JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0"), JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0"))
        TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jfields(this)
    invisible(this)
}
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew_1 <- function(jp1) { this <- JR.newObject(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass); TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1(this, jp1); this }

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jm_createFactory_0 <- function() {
        return(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew_1("TouchButton Animations"))
}

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_init_1 <- function(this, level) {
        JR.send(this, "jm_initImageCache_2", ImageCacheFactory.jm_getInstance_0(), level)
}
JR.defineMethod(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_init_1", TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_init_1)

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_initImageCache_2 <- function(this, imageCache, level) {
        if (JR.send(this, "jm_isInitialized_0")) {
            return(invisible(NULL))
        }
        JR.sendSuper(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, this, "jm_init_1", level)
}
JR.defineMethod(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_initImageCache_2", TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_initImageCache_2)

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isLoadingLevel_1 <- function(this, level) {
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        if (level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_TOUCH"), "jm_getLevel_0")) {
            return(TRUE)
        } else {
            return(JR.sendSuper(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, this, "jm_isLoadingLevel_1", level))
        }
}
JR.defineMethod(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_isLoadingLevel_1", TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isLoadingLevel_1)

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isFeature_0 <- function(this) {
        if (!JR.send(Features.jm_getInstance_0(), "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_isFeature_0", TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isFeature_0)



