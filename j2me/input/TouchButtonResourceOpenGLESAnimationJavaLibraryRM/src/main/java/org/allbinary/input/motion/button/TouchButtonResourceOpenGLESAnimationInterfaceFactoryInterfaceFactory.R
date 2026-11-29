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

TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclass <- JR.newClass("TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory", function() TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclass, function() list(),
    list(), FALSE)
TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclinitDone <- FALSE
TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclinit <- function() {
    if (!TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclinitDone) {
        TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jinit_0 <- function(this) {
        TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1(this, "OpenGL TouchButton Animations")
        TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jfields(this)
    invisible(this)
}
TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclass); TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jinit_0(this); this }

TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jvm_init_1 <- function(this, level) {
        JR.sendSuper(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclass, this, "jm_initImageCache_2", OpenGLImageCacheFactory.jm_getInstance_0(), level)
}
JR.defineMethod(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_init_1", TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jvm_init_1)

TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jvm_isFeature_0 <- function(this) {
        if (JR.send(Features.jm_getInstance_0(), "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_isFeature_0", TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jvm_isFeature_0)



