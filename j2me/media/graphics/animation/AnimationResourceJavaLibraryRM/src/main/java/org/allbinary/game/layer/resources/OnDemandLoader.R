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
# package org.allbinary.game.layer.resources

OnDemandLoader.jclass <- JR.newClass("OnDemandLoader", function() JObject.jclass, function() list(),
    list(onDemandResourcesFactory = NULL, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = NULL, resourceAnimationInterfaceFactoryInterfaceFactory = NULL), FALSE)
OnDemandLoader.jclinitDone <- FALSE
OnDemandLoader.jclinit <- function() {
    if (!OnDemandLoader.jclinitDone) {
        OnDemandLoader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OnDemandLoader.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OnDemandLoader.jinit_3 <- function(this, onDemandResourcesFactory, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, resourceAnimationInterfaceFactoryInterfaceFactory) {
    JObject.jinit_0(this)
    OnDemandLoader.jfields(this)
        this$onDemandResourcesFactory <- onDemandResourcesFactory
        this$gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory <- gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
        this$resourceAnimationInterfaceFactoryInterfaceFactory <- resourceAnimationInterfaceFactoryInterfaceFactory
    invisible(this)
}
OnDemandLoader.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OnDemandLoader.jclass); OnDemandLoader.jinit_3(this, jp1, jp2, jp3); this }

OnDemandLoader.jvm_init_3 <- function(this, imageCache, level, loadingString) {
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ALL"))) {
            if (JR.send(this$resourceAnimationInterfaceFactoryInterfaceFactory, "jm_isInitialized_0")) {
                return(invisible(NULL))
            }
            JR.send(this, "jm_initAll_2", imageCache, loadingString)
        } else if (level != JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_ALL"), "jm_getLevel_0")) {
            layerPlacementInterfaceBasicArrayListFactoryInterface <- JR.send(this$gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, "jm_getInstance_1", level)
            JR.send(this, "jm_initLevel_4", layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString)
        }
}
JR.defineMethod(OnDemandLoader.jclass, "jm_init_3", OnDemandLoader.jvm_init_3)

OnDemandLoader.jvm_initAll_2 <- function(this, imageCache, loadingString) {
        index <- 0
        portion <- 120
        onDemandResources <- NULL
        {
            onDemandIndex <- JR.send(this$onDemandResourcesFactory, "jm_size_0")
            while ({ jvalue <- JR.i32(onDemandIndex - 1); onDemandIndex <- jvalue; jvalue } >= 0) {
            onDemandResources <- JR.send(this$onDemandResourcesFactory, "jm_remove_1", onDemandIndex)
            if (!JR.same(onDemandResources, OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES())) {
                index <- JR.send(onDemandResources, "jm_initAt_5", imageCache, this$resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index)
            }
            }
        }
}
JR.defineMethod(OnDemandLoader.jclass, "jm_initAll_2", OnDemandLoader.jvm_initAll_2)

OnDemandLoader.jvm_initLevel_4 <- function(this, layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        portion <- 120
        index <- 0
        onDemandArray <- JR.send(layerPlacementInterfaceBasicArrayListFactoryInterface, "jm_getOnDemandResources_0")
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonStrings, "START")), "jm_appendint_1", JR.alength(onDemandArray))), this, "initLevel")
        onDemandResources <- NULL
        {
            onDemandIndex <- JR.alength(onDemandArray)
            while ({ jvalue <- JR.i32(onDemandIndex - 1); onDemandIndex <- jvalue; jvalue } >= 0) {
            onDemandResources <- JR.send(this$onDemandResourcesFactory, "jm_remove_1", JR.aget(onDemandArray, onDemandIndex))
            if (!JR.same(onDemandResources, OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES())) {
                index <- JR.send(onDemandResources, "jm_initAt_5", imageCache, this$resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index)
            }
            }
        }
}
JR.defineMethod(OnDemandLoader.jclass, "jm_initLevel_4", OnDemandLoader.jvm_initLevel_4)



