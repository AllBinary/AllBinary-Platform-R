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
# package org.allbinary.game.configuration.feature

GraphicsFeatureFactory.jclass <- JR.newClass("GraphicsFeatureFactory", function() JObject.jclass, function() list(),
    list(NONE = NULL, TRANSPARENT_IMAGE_CREATION = NULL, IMAGE_GRAPHICS = NULL, IMAGE_ROTATION_ON_THE_FLY = NULL, IMAGE_TO_ARRAY_GRAPHICS = NULL, SPRITE_QUARTER_ROTATION_GRAPHICS = NULL, SPRITE_FULL_GRAPHICS = NULL, VECTOR_GRAPHICS = NULL, VECTOR_TO_IMAGE_GRAPHICS = NULL), FALSE)
GraphicsFeatureFactory.jcell_instance <- NULL
GraphicsFeatureFactory.jclinitDone <- FALSE
GraphicsFeatureFactory.jclinit <- function() {
    if (!GraphicsFeatureFactory.jclinitDone) {
        GraphicsFeatureFactory.jclinitDone <<- TRUE
        GraphicsFeatureFactory.jcell_instance <<- GraphicsFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
GraphicsFeatureFactory.jstatic_instance <- function() { GraphicsFeatureFactory.jclinit(); GraphicsFeatureFactory.jcell_instance }
GraphicsFeatureFactory.jsetstatic_instance <- function(jvalue) { GraphicsFeatureFactory.jclinit(); GraphicsFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GraphicsFeatureFactory.jfields <- function(this) {
    this$NONE <- GraphicsFeature.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
    this$TRANSPARENT_IMAGE_CREATION <- GraphicsFeature.jnew_1("Transparent Image Creation")
    this$IMAGE_GRAPHICS <- GraphicsFeature.jnew_1("Image Graphics")
    this$IMAGE_ROTATION_ON_THE_FLY <- GraphicsFeature.jnew_1("Image Rotated On The Fly")
    this$IMAGE_TO_ARRAY_GRAPHICS <- GraphicsFeature.jnew_1("Image To Array Graphics")
    this$SPRITE_QUARTER_ROTATION_GRAPHICS <- GraphicsFeature.jnew_1("Sprite Quarter Rotation Graphics")
    this$SPRITE_FULL_GRAPHICS <- GraphicsFeature.jnew_1("Sprite Full Rotation Graphics")
    this$VECTOR_GRAPHICS <- GraphicsFeature.jnew_1("BasicArrayList Graphics")
    this$VECTOR_TO_IMAGE_GRAPHICS <- GraphicsFeature.jnew_1("BasicArrayList To Image Graphics")
    invisible(NULL)
}

GraphicsFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GraphicsFeatureFactory.jfields(this)
    invisible(this)
}
GraphicsFeatureFactory.jnew_0 <- function() { this <- JR.newObject(GraphicsFeatureFactory.jclass); GraphicsFeatureFactory.jinit_0(this); this }

GraphicsFeatureFactory.jm_getInstance_0 <- function() {
        return(GraphicsFeatureFactory.jstatic_instance())
}



