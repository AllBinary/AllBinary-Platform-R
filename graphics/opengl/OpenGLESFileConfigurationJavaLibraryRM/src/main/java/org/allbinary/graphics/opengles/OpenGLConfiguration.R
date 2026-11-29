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
    list(logUtil = NULL, FILE = NULL, commonStrings = NULL, tsUtil = NULL, opengl = FALSE, type = NULL, imageColor = NULL, color = NULL, versionSelector = NULL), FALSE)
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
    this$FILE <- "OpenGLConfiguration.dat"
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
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
        jcaught1 <- tryCatch({
            if (JR.send(FileFactory.jm_getInstance_0(), "jm_isFile_1", this$FILE)) {
                JR.send(this, "jm_read_0")
            } else {
                JR.send(this, "jm_write_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
OpenGLConfiguration.jnew_0 <- function() { this <- JR.newObject(OpenGLConfiguration.jclass); OpenGLConfiguration.jinit_0(this); this }

OpenGLConfiguration.jm_getInstance_0 <- function() {
        if (JR.same(OpenGLConfiguration.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            OpenGLConfiguration.jsetstatic_instance(OpenGLConfiguration.jnew_0())
        }
        return(OpenGLConfiguration.jstatic_instance())
}

OpenGLConfiguration.jvm_read_0 <- function(this) {
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        fileInputStreamFactory <- FileStreamFactory.jm_getInstance_0()
        fileInputStream <- JR.send(fileInputStreamFactory, "jm_getFileInputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$FILE)
        dataInputStream <- DataInputStream.jnew_1(fileInputStream)
        openGLValue <- JR.send(dataInputStream, "jm_readInt_0")
        if (openGLValue == 0) {
            JR.send(this, "jm_setOpenGL_1", FALSE)
        } else if (openGLValue == 1) {
            JR.send(this, "jm_setOpenGL_1", TRUE)
        } else {
            JR.throw(Exception.jnew_1("Invalid OpenGL Setting"))
        }
        version <- JR.send(dataInputStream, "jm_readUTF_0")
        if (JR.send(this$tsUtil, "jm_compareTo_2", version, JR.send(JR.get(openGLFeatureFactory, "OPENGL_AUTO_SELECT"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setVersionSelector_1", JR.get(openGLFeatureFactory, "OPENGL_AUTO_SELECT"))
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", version, JR.send(JR.get(openGLFeatureFactory, "OPENGL_MINIMUM"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setVersionSelector_1", JR.get(openGLFeatureFactory, "OPENGL_MINIMUM"))
        } else {
            JR.throw(Exception.jnew_1(JR.concat("OpenGLConfiguration: Error reading version selector: ", JR.str(version))))
        }
        type <- JR.send(dataInputStream, "jm_readUTF_0")
        if (JR.send(this$tsUtil, "jm_compareTo_2", type, JR.send(JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setType_1", JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", type, JR.send(JR.get(openGLFeatureFactory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setType_1", JR.get(openGLFeatureFactory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS"))
        } else {
            JR.throw(Exception.jnew_1("OpenGLConfiguration: Error reading image color"))
        }
        imageColor <- JR.send(dataInputStream, "jm_readUTF_0")
        if (JR.send(this$tsUtil, "jm_compareTo_2", imageColor, JR.send(JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setImageColor_1", JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"))
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", imageColor, JR.send(JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setImageColor_1", JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"))
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", imageColor, JR.send(JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setImageColor_1", JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"))
        } else {
            JR.throw(Exception.jnew_1(JR.concat("OpenGLConfiguration: Error reading image color: ", JR.str(imageColor))))
        }
        color <- JR.send(dataInputStream, "jm_readUTF_0")
        if (JR.send(this$tsUtil, "jm_compareTo_2", color, JR.send(JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_4444"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setColor_1", JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_4444"))
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", color, JR.send(JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_565"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setColor_1", JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_565"))
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", color, JR.send(JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_8888"), "jm_getName_0")) == 0) {
            JR.send(this, "jm_setColor_1", JR.get(openGLFeatureFactory, "OPENGL_COLOR_DEPTH_8888"))
        } else {
            JR.throw(Exception.jnew_1(JR.concat("OpenGLConfiguration: Error reading color: ", JR.str(color))))
        }
        PreLogUtil.jm_put_3(JR.concat("Read Configuration: ", JR.str(JR.send(this, "jm_toString_0"))), this, "read")
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_read_0", OpenGLConfiguration.jvm_read_0)

OpenGLConfiguration.jvm_write_0 <- function(this) {
        closeable <- NullCloseable.jstatic_NULL_CLOSEABLE()
        tryCatch({
            jcaught1 <- tryCatch({
            PreLogUtil.jm_put_3(JR.concat("Write Configuration: ", JR.str(JR.send(this, "jm_toString_0"))), this, "write")
            fileInputStreamFactory <- FileStreamFactory.jm_getInstance_0()
            fileOutputStream <- JR.send(fileInputStreamFactory, "jm_getFileOutputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$FILE)
            dataOutputStream <- AbDataOutputStream.jnew_1(fileOutputStream)
            closeable <- dataOutputStream
            if (JR.send(this, "jm_isOpenGL_0")) {
                JR.send(dataOutputStream, "jm_writeInt_1", 1)
            } else {
                JR.send(dataOutputStream, "jm_writeInt_1", 0)
            }
            JR.send(dataOutputStream, "jm_writeUTF_1", JR.send(JR.send(this, "jm_getVersionSelector_0"), "jm_getName_0"))
            JR.send(dataOutputStream, "jm_writeUTF_1", JR.send(JR.send(this, "jm_getType_0"), "jm_getName_0"))
            JR.send(dataOutputStream, "jm_writeUTF_1", JR.send(JR.send(this, "jm_getImageColor_0"), "jm_getName_0"))
            JR.send(dataOutputStream, "jm_writeUTF_1", JR.send(JR.send(this, "jm_getColor_0"), "jm_getName_0"))
            JR.send(dataOutputStream, "jm_flush_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", closeable)
        })
}
JR.defineMethod(OpenGLConfiguration.jclass, "jm_write_0", OpenGLConfiguration.jvm_write_0)

OpenGLConfiguration.jvm_init_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "STATIC"))) {
            openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
            if (JR.send(this, "jm_isOpenGL_0")) {
                if (JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL_2D")) || JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL_3D")) || JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL_2D_AND_3D"))) {
                    if (!JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Turning on OpenGL as Default", this, JR.get(this$commonStrings, "INIT"))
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
                    JR.send(this$logUtil, "jm_putF_3", "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, JR.get(this$commonStrings, "INIT"))
                }
            } else {
                JR.send(this$logUtil, "jm_putF_3", "OpenGL is Off", this, JR.get(this$commonStrings, "INIT"))
            }
        } else {
            if (JR.send(this, "jm_isOpenGL_0") && !JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
                PreLogUtil.jm_put_3("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, JR.get(this$commonStrings, "INIT"))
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
        if (modified) {
            JR.send(this, "jm_write_0")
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



