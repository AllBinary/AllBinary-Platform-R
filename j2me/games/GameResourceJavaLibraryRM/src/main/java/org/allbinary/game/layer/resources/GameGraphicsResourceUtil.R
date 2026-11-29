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

GameGraphicsResourceUtil.jclass <- JR.newClass("GameGraphicsResourceUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, SPRITE = NULL, QUARTER = NULL, name = NULL), FALSE)
GameGraphicsResourceUtil.jcell_instance <- NULL
GameGraphicsResourceUtil.jclinitDone <- FALSE
GameGraphicsResourceUtil.jclinit <- function() {
    if (!GameGraphicsResourceUtil.jclinitDone) {
        GameGraphicsResourceUtil.jclinitDone <<- TRUE
        GameGraphicsResourceUtil.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameGraphicsResourceUtil.jstatic_instance <- function() { GameGraphicsResourceUtil.jclinit(); GameGraphicsResourceUtil.jcell_instance }
GameGraphicsResourceUtil.jsetstatic_instance <- function(jvalue) { GameGraphicsResourceUtil.jclinit(); GameGraphicsResourceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GameGraphicsResourceUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$SPRITE <- "_sprite"
    this$QUARTER <- "_quarter"
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

GameGraphicsResourceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameGraphicsResourceUtil.jfields(this)
        jcaught1 <- tryCatch({
            this$name <- JR.send(this, "jm_getString_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
GameGraphicsResourceUtil.jnew_0 <- function() { this <- JR.newObject(GameGraphicsResourceUtil.jclass); GameGraphicsResourceUtil.jinit_0(this); this }

GameGraphicsResourceUtil.jm_getInstance_0 <- function() {
        if (JR.same(GameGraphicsResourceUtil.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameGraphicsResourceUtil.jsetstatic_instance(GameGraphicsResourceUtil.jnew_0())
        }
        return(GameGraphicsResourceUtil.jstatic_instance())
}

GameGraphicsResourceUtil.jvm_getString_0 <- function(this) {
        graphicsFeatureFactory <- GraphicsFeatureFactory.jm_getInstance_0()
        graphicsFeature <- JR.get(graphicsFeatureFactory, "NONE")
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_TO_ARRAY_GRAPHICS"))) {
            graphicsFeature <- JR.get(graphicsFeatureFactory, "IMAGE_TO_ARRAY_GRAPHICS")
        } else if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "SPRITE_FULL_GRAPHICS"))) {
            graphicsFeature <- JR.get(graphicsFeatureFactory, "SPRITE_FULL_GRAPHICS")
        } else if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "SPRITE_QUARTER_ROTATION_GRAPHICS"))) {
            graphicsFeature <- JR.get(graphicsFeatureFactory, "SPRITE_QUARTER_ROTATION_GRAPHICS")
        } else if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_ROTATION_ON_THE_FLY"))) {
            graphicsFeature <- JR.get(graphicsFeatureFactory, "IMAGE_ROTATION_ON_THE_FLY")
        }
        return(JR.send(this, "jm_getStringForFeature_1", graphicsFeature))
}
JR.defineMethod(GameGraphicsResourceUtil.jclass, "jm_getString_0", GameGraphicsResourceUtil.jvm_getString_0)

GameGraphicsResourceUtil.jvm_getStringForFeature_1 <- function(this, graphicsFeature) {
        stringBuffer <- StringMaker.jnew_0()
        graphicsFeatureFactory <- GraphicsFeatureFactory.jm_getInstance_0()
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "VECTOR_GRAPHICS"))) {
            invisible(NULL)
        } else if (JR.send(features, "jm_isFeature_1", JR.get(graphicsFeatureFactory, "IMAGE_GRAPHICS"))) {
            if (JR.same(graphicsFeature, JR.get(graphicsFeatureFactory, "IMAGE_TO_ARRAY_GRAPHICS")) || JR.same(graphicsFeature, JR.get(graphicsFeatureFactory, "IMAGE_ROTATION_ON_THE_FLY"))) {
                invisible(NULL)
            } else if (JR.same(graphicsFeature, JR.get(graphicsFeatureFactory, "SPRITE_FULL_GRAPHICS"))) {
                JR.send(stringBuffer, "jm_append_1", this$SPRITE)
            } else if (JR.same(graphicsFeature, JR.get(graphicsFeatureFactory, "SPRITE_QUARTER_ROTATION_GRAPHICS"))) {
                JR.send(stringBuffer, "jm_append_1", this$QUARTER)
                JR.send(stringBuffer, "jm_append_1", this$SPRITE)
            } else {
                JR.throw(Exception.jnew_1("None/Unknown Sub Image Resource Type Specified"))
            }
        } else if (JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0")) {
            JR.send(stringBuffer, "jm_append_1", JR.get(CanvasStrings.jm_getInstance_0(), "OBJ_MODEL"))
        } else {
            JR.throw(Exception.jnew_1("None/Unknown Main Image Resource Type Specified"))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GameGraphicsResourceUtil.jclass, "jm_getStringForFeature_1", GameGraphicsResourceUtil.jvm_getStringForFeature_1)

GameGraphicsResourceUtil.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameGraphicsResourceUtil.jclass, "jm_getName_0", GameGraphicsResourceUtil.jvm_getName_0)



