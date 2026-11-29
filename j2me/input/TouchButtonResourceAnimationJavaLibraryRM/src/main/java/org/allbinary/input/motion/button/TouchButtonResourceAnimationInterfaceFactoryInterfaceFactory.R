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
        portion <- 140
        loadingString <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(this, "jm_toString_0")), "jm_append_1", " Loading: "))
        index <- 0
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        touchButtonBlankResource <- TouchButtonBlankResource.jm_getInstance_0()
        touchButtonGenericActionResource <- TouchButtonGenericActionResource.jm_getInstance_0()
        touchButtonStartResource <- TouchButtonStartResource.jm_getInstance_0()
        touchButtonUpResource <- TouchButtonUpResource.jm_getInstance_0()
        touchButtonDownResource <- TouchButtonDownResource.jm_getInstance_0()
        touchButtonTurnLeftResource <- TouchButtonTurnLeftResource.jm_getInstance_0()
        touchButtonTurnRightResource <- TouchButtonTurnRightResource.jm_getInstance_0()
        touchButtonStrafeLeftResource <- TouchButtonStrafeLeftResource.jm_getInstance_0()
        touchButtonStrafeRightResource <- TouchButtonStrafeRightResource.jm_getInstance_0()
        touchButtonBlankResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonBlankResource, "RESOURCE"))
        touchButtonGenericActionResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonGenericActionResource, "RESOURCE"))
        touchButtonStartResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonStartResource, "RESOURCE"))
        touchButtonUpResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonUpResource, "RESOURCE"))
        touchButtonDownResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonDownResource, "RESOURCE"))
        touchButtonTurnLeftResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonTurnLeftResource, "RESOURCE"))
        touchButtonTurnRightResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonTurnRightResource, "RESOURCE"))
        touchButtonStrafeLeftResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonStrafeLeftResource, "RESOURCE"))
        touchButtonStrafeRightResourceImage <- JR.send(imageCache, "jm_getWithKey_1", JR.get(touchButtonStrafeRightResource, "RESOURCE"))
        nullAnimationFactory <- NullAnimationFactory.jm_getFactoryInstance_0()
        if (JR.send(JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0"), "jm_isOverScan_0")) {
            JR.send(imageCache, "jm_getWithKey_1", JR.get(TouchButtonStartResource.jm_getInstance_0(), "HINT"))
        }
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        imageCompleteUtil <- ImageCompleteUtil.jm_getInstance_0()
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonBlankResourceImage, JR.get(touchButtonBlankResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonBlankResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonBlankResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonBlankResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonGenericActionResourceImage, JR.get(touchButtonGenericActionResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonGenericActionResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonGenericActionResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonGenericActionResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonStartResourceImage, JR.get(touchButtonStartResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonStartResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonStartResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonUpResourceImage, JR.get(touchButtonUpResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonUpResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonUpResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonUpResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonDownResourceImage, JR.get(touchButtonDownResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonDownResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonDownResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonDownResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonTurnLeftResourceImage, JR.get(touchButtonTurnLeftResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonTurnLeftResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonTurnLeftResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonTurnLeftResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonTurnRightResourceImage, JR.get(touchButtonTurnRightResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonTurnRightResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonTurnRightResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonTurnRightResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonStrafeLeftResourceImage, JR.get(touchButtonStrafeLeftResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonStrafeLeftResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonStrafeLeftResource, "HINT"), nullAnimationFactory)
        JR.send(progressCanvas, "jm_addPortion_3", portion, loadingString, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
        JR.send(imageCompleteUtil, "jm_waitForImage_2", touchButtonStrafeRightResourceImage, JR.get(touchButtonStrafeRightResource, "RESOURCE"))
        JR.send(this, "jm_add_2", JR.get(touchButtonStrafeRightResource, "RESOURCE"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonStrafeRightResourceImage, AnimationBehaviorFactory.jm_getInstance_0()))
        JR.send(this, "jm_add_2", JR.get(touchButtonStrafeRightResource, "HINT"), nullAnimationFactory)
        if (JR.send(JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0"), "jm_isOverScan_0")) {
            touchButtonStartHintResource <- JR.send(imageCache, "jm_getWithKey_1", JR.get(TouchButtonStartResource.jm_getInstance_0(), "HINT"))
            JR.send(this, "jm_add_2", JR.get(touchButtonStartResource, "HINT"), OneRowSpriteIndexedAnimationFactory.jm_createFactory_2(touchButtonStartHintResource, AnimationBehaviorFactory.jm_getInstance_0()))
        } else {
            JR.send(this, "jm_add_2", JR.get(touchButtonStartResource, "HINT"), nullAnimationFactory)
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



