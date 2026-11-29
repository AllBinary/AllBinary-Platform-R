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
# package org.allbinary.graphics.opengles

OpenGLConfiguration.jclass <- JR.newClass("OpenGLConfiguration", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, opengl = FALSE, type = NULL, imageColor = NULL, color = NULL, versionSelector = NULL), FALSE)
OpenGLConfiguration.jcell_instance <- NULL
OpenGLConfiguration.jclinitDone <- FALSE
OpenGLConfiguration.jclinit <- function() {
    if (!OpenGLConfiguration.jclinitDone) {
        OpenGLConfiguration.jclinitDone <<- TRUE
        OpenGLConfiguration.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
OpenGLConfiguration.jstatic_instance <- function() { OpenGLConfiguration.jclinit(); OpenGLConfiguration.jcell_instance }
OpenGLConfiguration.jsetstatic_instance <- function(jvalue) { OpenGLConfiguration.jclinit(); OpenGLConfiguration.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$opengl <- FALSE
    this$type <- JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_AS_GAME_THREAD")
    this$imageColor <- JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "IMAGE_COLOR_DEPTH_4444")
    this$color <- JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "IMAGE_COLOR_DEPTH_4444")
    this$versionSelector <- JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_AUTO_SELECT")
    invisible(NULL)
}

OpenGLConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLConfiguration.jfields(this)
    invisible(this)
}
OpenGLConfiguration.jnew_0 <- function() { this <- JR.newObject(OpenGLConfiguration.jclass); OpenGLConfiguration.jinit_0(this); this }

OpenGLConfiguration.jm_getInstance_0 <- function() {
        if (JR.same(OpenGLConfiguration.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            OpenGLConfiguration.jsetstatic_instance(OpenGLConfiguration.jnew_0())
        }
        return(OpenGLConfiguration.jstatic_instance())
}

OpenGLConfiguration.jvm_write_0 <- function(this) {
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_write_0", OpenGLConfiguration.jvm_write_0)

OpenGLConfiguration.jvm_init_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "STATIC"))) {
            if (JR.send(this, "jm_isOpenGL_0")) {
                if (!JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Turning on OpenGL", this, JR.get(this$commonStrings, "INIT"))
                    JR.send(features, "jm_addDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Using OpenGL Type Feature: ", JR.str(JR.send(this, "jm_getType_0"))), this, JR.get(this$commonStrings, "INIT"))
                    JR.send(features, "jm_addDefault_1", JR.send(this, "jm_getType_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Using OpenGL ImageColor Feature: ", JR.str(JR.send(this, "jm_getImageColor_0"))), this, JR.get(this$commonStrings, "INIT"))
                    JR.send(features, "jm_addDefault_1", JR.send(this, "jm_getImageColor_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Using OpenGL Color Feature: ", JR.str(JR.send(this, "jm_getColor_0"))), this, JR.get(this$commonStrings, "INIT"))
                    JR.send(features, "jm_addDefault_1", JR.send(this, "jm_getColor_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Using OpenGL Version Selector Feature: ", JR.str(JR.send(this, "jm_getVersionSelector_0"))), this, JR.get(this$commonStrings, "INIT"))
                    JR.send(features, "jm_addDefault_1", JR.send(this, "jm_getVersionSelector_0"))
                }
            } else {
                JR.send(this$logUtil, "jm_putF_3", "OpenGL is Off", this, JR.get(this$commonStrings, "INIT"))
            }
        } else {
            if (JR.send(this, "jm_isOpenGL_0") && !JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
                PreLogUtil.jm_put_3("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", this, JR.get(this$commonStrings, "INIT"))
            }
        }
        PreLogUtil.jm_put_3(JR.send(this, "jm_toString_0"), this, JR.get(this$commonStrings, "INIT"))
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_init_0", OpenGLConfiguration.jvm_init_0)

OpenGLConfiguration.jvm_update_2 <- function(this, gameFeature, colorLocked) {
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        modified <- FALSE
        if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL"))) {
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                if (!JR.send(this, "jm_isOpenGL_0")) {
                    JR.send(this, "jm_setOpenGL_1", TRUE)
                    modified <- TRUE
                }
            } else {
                if (JR.send(this, "jm_isOpenGL_0")) {
                    JR.send(this, "jm_setOpenGL_1", FALSE)
                    modified <- TRUE
                }
            }
        }
        if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS")) || JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                if (!JR.same(gameFeature, JR.send(this, "jm_getType_0"))) {
                    JR.send(this, "jm_setType_1", gameFeature)
                    modified <- TRUE
                }
            }
        }
        if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444")) || JR.same(gameFeature, JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_565")) || JR.same(gameFeature, JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_8888"))) {
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                if (!JR.same(JR.send(this, "jm_getImageColor_0"), gameFeature)) {
                    JR.send(this, "jm_setImageColor_1", gameFeature)
                    if (colorLocked) {
                        if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"))) {
                            JR.send(this, "jm_setColor_1", JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_4444"))
                        } else if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_565"))) {
                            JR.send(this, "jm_setColor_1", JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_565"))
                        } else if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_8888"))) {
                            JR.send(this, "jm_setColor_1", JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_8888"))
                        }
                    }
                    modified <- TRUE
                }
            }
        }
        if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_4444")) || JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_565")) || JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_8888"))) {
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                if (!JR.same(JR.send(this, "jm_getColor_0"), gameFeature)) {
                    JR.send(this, "jm_setColor_1", gameFeature)
                    modified <- TRUE
                }
            }
        }
        if (JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_AUTO_SELECT")) || JR.same(gameFeature, JR.get(openGLFeatureFactory, "OPENGL_MINIMUM"))) {
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                JR.send(this, "jm_setVersionSelector_1", gameFeature)
            }
            modified <- TRUE
        }
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_update_2", OpenGLConfiguration.jvm_update_2)

OpenGLConfiguration.jvm_setOpenGL_1 <- function(this, opengl) {
        this$opengl <- opengl
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_setOpenGL_1", OpenGLConfiguration.jvm_setOpenGL_1)

OpenGLConfiguration.jvm_isOpenGL_0 <- function(this) {
        return(this$opengl)
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_isOpenGL_0", OpenGLConfiguration.jvm_isOpenGL_0)

OpenGLConfiguration.jvm_setImageColor_1 <- function(this, imageColor) {
        this$imageColor <- imageColor
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_setImageColor_1", OpenGLConfiguration.jvm_setImageColor_1)

OpenGLConfiguration.jvm_getImageColor_0 <- function(this) {
        return(this$imageColor)
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_getImageColor_0", OpenGLConfiguration.jvm_getImageColor_0)

OpenGLConfiguration.jvm_setColor_1 <- function(this, color) {
        this$color <- color
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_setColor_1", OpenGLConfiguration.jvm_setColor_1)

OpenGLConfiguration.jvm_getColor_0 <- function(this) {
        return(this$color)
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_getColor_0", OpenGLConfiguration.jvm_getColor_0)

OpenGLConfiguration.jvm_setVersionSelector_1 <- function(this, versionSelector) {
        this$versionSelector <- versionSelector
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_setVersionSelector_1", OpenGLConfiguration.jvm_setVersionSelector_1)

OpenGLConfiguration.jvm_getVersionSelector_0 <- function(this) {
        return(this$versionSelector)
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_getVersionSelector_0", OpenGLConfiguration.jvm_getVersionSelector_0)

OpenGLConfiguration.jvm_setType_1 <- function(this, type) {
        this$type <- type
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_setType_1", OpenGLConfiguration.jvm_setType_1)

OpenGLConfiguration.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_getType_0", OpenGLConfiguration.jvm_getType_0)

OpenGLConfiguration.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", " isOpenGL: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isOpenGL_0"))
        JR.send(stringBuffer, "jm_append_1", " VersionSelector: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.send(this, "jm_getVersionSelector_0")))
        JR.send(stringBuffer, "jm_append_1", " Type: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.send(this, "jm_getType_0")))
        JR.send(stringBuffer, "jm_append_1", " Image Color: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.send(this, "jm_getImageColor_0")))
        JR.send(stringBuffer, "jm_append_1", " Color: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.send(this, "jm_getColor_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_toString_0", OpenGLConfiguration.jvm_toString_0)



