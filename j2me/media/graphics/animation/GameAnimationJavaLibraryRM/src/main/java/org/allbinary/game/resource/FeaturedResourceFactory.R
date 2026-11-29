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
# package org.allbinary.game.resource

FeaturedResourceFactory.jclass <- JR.newClass("FeaturedResourceFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, list = NULL, commonStrings = NULL, ANIMATION_FEATURES = NULL, IMAGE_LABEL = NULL, IMAGE_GRAPHICS_ARRAY = NULL, IMAGE_GRAPHICS_ROTATION = NULL, SPRITE_QUARTER = NULL, SPRITE_FULL = NULL, IS_LOADING_LEVEL_LABEL = NULL, IS_FEATURE = NULL, GAME_FEATURE_CONTROLLED = NULL), FALSE)
FeaturedResourceFactory.jclinitDone <- FALSE
FeaturedResourceFactory.jclinit <- function() {
    if (!FeaturedResourceFactory.jclinitDone) {
        FeaturedResourceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FeaturedResourceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$list <- BasicArrayListD.jnew_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$ANIMATION_FEATURES <- "Animation Features: Vector: "
    this$IMAGE_LABEL <- " Image: "
    this$IMAGE_GRAPHICS_ARRAY <- "Image Array: "
    this$IMAGE_GRAPHICS_ROTATION <- "Image Rotate: "
    this$SPRITE_QUARTER <- " Sprite Quarter: "
    this$SPRITE_FULL <- " Sprite Full: "
    this$IS_LOADING_LEVEL_LABEL <- " isLoadingLevel "
    this$IS_FEATURE <- " isFeature: "
    this$GAME_FEATURE_CONTROLLED <- "GameFeatureControlledInterface: "
    invisible(NULL)
}

FeaturedResourceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FeaturedResourceFactory.jfields(this)
    invisible(this)
}
FeaturedResourceFactory.jnew_0 <- function() { this <- JR.newObject(FeaturedResourceFactory.jclass); FeaturedResourceFactory.jinit_0(this); this }

FeaturedResourceFactory.jvm_init_1 <- function(this, level) {
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            featureInterface <- JR.aget(JR.get(this$list, "objectArray"), index)
            isLoadingLevel <- JR.send(featureInterface, "jm_isLoadingLevel_1", level)
            isFeature <- JR.send(featureInterface, "jm_isFeature_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$GAME_FEATURE_CONTROLLED), "jm_append_1", JR.toString(featureInterface)), "jm_append_1", this$IS_LOADING_LEVEL_LABEL), "jm_append_1", JR.send(ResourceLoadingLevelFactory.jm_getInstance_0(), "jm_getLevelString_1", level)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")), "jm_appendboolean_1", isLoadingLevel), "jm_append_1", this$IS_FEATURE), "jm_appendboolean_1", isFeature)), this, JR.get(this$commonStrings, "INIT"))
            if (isLoadingLevel && isFeature) {
                JR.send(featureInterface, "jm_init_1", level)
            }
                index <- JR.i32(index + 1)
            }
        }
        features <- Features.jm_getInstance_0()
        graphicsFeatureFactory <- GraphicsFeatureFactory.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$ANIMATION_FEATURES)
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "VECTOR_GRAPHICS")))
        JR.send(stringBuffer, "jm_append_1", this$IMAGE_LABEL)
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_GRAPHICS")))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "INIT"))
        if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_GRAPHICS"))) {
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", this$IMAGE_GRAPHICS_ARRAY)
            JR.send(stringBuffer, "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_TO_ARRAY_GRAPHICS")))
            JR.send(stringBuffer, "jm_append_1", this$IMAGE_GRAPHICS_ROTATION)
            JR.send(stringBuffer, "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_TO_ARRAY_GRAPHICS")))
            JR.send(stringBuffer, "jm_append_1", this$SPRITE_QUARTER)
            JR.send(stringBuffer, "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "SPRITE_QUARTER_ROTATION_GRAPHICS")))
            JR.send(stringBuffer, "jm_append_1", this$SPRITE_FULL)
            JR.send(stringBuffer, "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "SPRITE_FULL_GRAPHICS")))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "INIT"))
        }
}
JR.defineMethod(FeaturedResourceFactory.jclass, "jm_init_1", FeaturedResourceFactory.jvm_init_1)

FeaturedResourceFactory.jvm_clear_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(FeaturedResourceFactory.jclass, "jm_clear_0", FeaturedResourceFactory.jvm_clear_0)

FeaturedResourceFactory.jvm_add_1 <- function(this, featureInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", featureInterface))), this, JR.get(this$commonStrings, "ADD"))
        JR.send(this$list, "jm_add_1", featureInterface)
}
JR.defineMethod(FeaturedResourceFactory.jclass, "jm_add_1", FeaturedResourceFactory.jvm_add_1)

FeaturedResourceFactory.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(FeaturedResourceFactory.jclass, "jm_getList_0", FeaturedResourceFactory.jvm_getList_0)



