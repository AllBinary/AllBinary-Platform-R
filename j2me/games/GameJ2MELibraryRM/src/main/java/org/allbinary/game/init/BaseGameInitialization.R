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
# package org.allbinary.game.init

BaseGameInitialization.jclass <- JR.newClass("BaseGameInitialization", function() JObject.jclass, function() list(GameInitializationInterface.jclass),
    list(resourceInitializationArray = NULL, portion = 0, initialized = FALSE, EARLY_RESOURCES = 0, GAME_RESOURCES = 0, EARLY_CHANGABLE_RESOURCES = 0, GAME_CHANGABLE_RESOURCES = 0, gameInitialized = FALSE, allLoaded = FALSE), FALSE)
BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION <- NULL
BaseGameInitialization.jclinitDone <- FALSE
BaseGameInitialization.jclinit <- function() {
    if (!BaseGameInitialization.jclinitDone) {
        BaseGameInitialization.jclinitDone <<- TRUE
        BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION <<- BaseGameInitialization.jnew_2(JR.newArray(NULL, 0), 0)
    }
    invisible(NULL)
}
BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION <- function() { BaseGameInitialization.jclinit(); BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION }
BaseGameInitialization.jsetstatic_NULL_BASE_GAME_INITIALIZATION <- function(jvalue) { BaseGameInitialization.jclinit(); BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION <<- jvalue; invisible(jvalue) }

BaseGameInitialization.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$EARLY_RESOURCES <- 0
    this$GAME_RESOURCES <- 1
    this$EARLY_CHANGABLE_RESOURCES <- 2
    this$GAME_CHANGABLE_RESOURCES <- 3
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BaseGameInitialization.jinit_2 <- function(this, resourceInitializationArray, portion) {
    JObject.jinit_0(this)
    BaseGameInitialization.jfields(this)
        this$resourceInitializationArray <- resourceInitializationArray
        this$portion <- portion
    invisible(this)
}
BaseGameInitialization.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BaseGameInitialization.jclass); BaseGameInitialization.jinit_2(this, jp1, jp2); this }

BaseGameInitialization.jvm_initKey_1 <- function(this, portion) {
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_initKey_1", BaseGameInitialization.jvm_initKey_1)

BaseGameInitialization.jvm_initKeyMapping_2 <- function(this, abeClientInformation, portion) {
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "INPUT_MAPPING"))) {
            JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_init_1", abeClientInformation)
            JR.send(ProgressCanvasFactory.jm_getInstance_0(), "jm_addNormalPortion_2", 50, "Game Keys")
            JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_remove_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "INPUT_MAPPING"))
        }
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_initKeyMapping_2", BaseGameInitialization.jvm_initKeyMapping_2)

BaseGameInitialization.jvm_init_3 <- function(this, abeClientInformation, commandListener, level) {
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        if (!JR.send(this, "jm_isInitialized_0") && (level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_ALL"), "jm_getLevel_0") || level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_EARLY"), "jm_getLevel_0"))) {
            localPortion <- 40
            if (level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_EARLY"), "jm_getLevel_0")) {
                localPortion <- 8
            }
            JR.send(this, "jm_setInitialized_1", TRUE)
            JR.send(this, "jm_initKey_1", JR.send(this, "jm_getPortion_0"))
            JR.send(this, "jm_initKeyMapping_2", abeClientInformation, JR.send(this, "jm_getPortion_0"))
            JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_init_0")
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", localPortion, "Game Key Events")
            JR.send(BasicTouchInputFactory.jm_getInstance_0(), "jm_init_1", JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
            CancelTouchButtonInputFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", localPortion, "Touch Input")
            JR.send(CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance_0(), "jm_init_0")
            JR.send(progressCanvas, "jm_addNormalPortion_2", localPortion, "Motion Input")
            GameFeatureImageCacheFactory.jm_init_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", localPortion, "Image Cache")
            JR.send(JR.aget(this$resourceInitializationArray, this$EARLY_RESOURCES), "jm_init_0")
        }
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_init_3", BaseGameInitialization.jvm_init_3)

BaseGameInitialization.jvm_resourceInitialization_1 <- function(this, level) {
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        if (JR.send(this, "jm_resourceAnimationChange_0") && level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_EARLY"), "jm_getLevel_0")) {
            JR.send(this, "jm_clearResources_0")
            JR.send(JR.aget(this$resourceInitializationArray, this$EARLY_CHANGABLE_RESOURCES), "jm_init_0")
        }
        if (JR.send(this, "jm_resourceAnimationChange_0") && level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_ALL"), "jm_getLevel_0")) {
            if (this$allLoaded) {
                JR.send(this, "jm_clearResources_0")
            }
            if (JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_getList_0"), "jm_size_0") == 0) {
                JR.send(JR.aget(this$resourceInitializationArray, this$EARLY_CHANGABLE_RESOURCES), "jm_init_0")
            }
            JR.send(JR.aget(this$resourceInitializationArray, this$GAME_CHANGABLE_RESOURCES), "jm_init_0")
            this$allLoaded <- TRUE
        }
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_resourceInitialization_1", BaseGameInitialization.jvm_resourceInitialization_1)

BaseGameInitialization.jvm_resourceAnimationChange_0 <- function(this) {
        changedGameFeatureListener <- ChangedGameFeatureListener.jm_getInstance_0()
        gameConfigurationCentral <- GameConfigurationCentral.jm_getInstance_0()
        if (JR.send(changedGameFeatureListener, "jm_isChangedGameConfiguration_1", JR.get(gameConfigurationCentral, "SCALE"))) {
            return(TRUE)
        }
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "STATIC"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_resourceAnimationChange_0", BaseGameInitialization.jvm_resourceAnimationChange_0)

BaseGameInitialization.jvm_clearResources_0 <- function(this) {
        this$allLoaded <- FALSE
        GameFeatureImageCacheFactory.jm_releaseAll_0()
        featuredAnimationInterfaceFactoryInterfaceFactory <- FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0()
        JR.send(featuredAnimationInterfaceFactoryInterfaceFactory, "jm_clear_0")
        JR.send(FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0(), "jm_clear_0")
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_clearResources_0", BaseGameInitialization.jvm_clearResources_0)

BaseGameInitialization.jvm_setGameInitialized_1 <- function(this, gameInitialized) {
        this$gameInitialized <- gameInitialized
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_setGameInitialized_1", BaseGameInitialization.jvm_setGameInitialized_1)

BaseGameInitialization.jvm_isGameInitialized_0 <- function(this) {
        return(this$gameInitialized)
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_isGameInitialized_0", BaseGameInitialization.jvm_isGameInitialized_0)

BaseGameInitialization.jvm_getPortion_0 <- function(this) {
        return(this$portion)
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_getPortion_0", BaseGameInitialization.jvm_getPortion_0)

BaseGameInitialization.jvm_setInitialized_1 <- function(this, initialized) {
        this$initialized <- initialized
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_setInitialized_1", BaseGameInitialization.jvm_setInitialized_1)

BaseGameInitialization.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(BaseGameInitialization.jclass, "jm_isInitialized_0", BaseGameInitialization.jvm_isInitialized_0)



