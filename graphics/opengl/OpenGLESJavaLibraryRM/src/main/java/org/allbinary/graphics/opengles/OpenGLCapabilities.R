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

OpenGLCapabilities.jclass <- JR.newClass("OpenGLCapabilities", function() JObject.jclass, function() list(),
    list(logUtil = NULL, CUSTOM_GL_SURFACE_VIEW = FALSE, stringUtil = NULL, initialized = FALSE, glVersionString = NULL, glShaderVersionString = NULL, shaderVersion = 0, glRenderer = NULL, glVendor = NULL, glExtensions = NULL, possiblyAccelerated = FALSE, acceleratedString = NULL, maxTextureSize = 0, VERSION_1_0 = NULL, VERSION_1_1 = NULL, VERSION_2_0 = NULL, VERSION_3_0 = NULL, VERSION_3_1 = NULL, VERSION_3_2 = NULL, VERSION_HIGHER_THAN_EXISTS = NULL, VERSION_UNK = NULL, GL_EXT_GPU_SHADER_100 = NULL, GL_EXT_GPU_SHADER4 = NULL, glVersion = NULL, glInstanceVersion = NULL, glExtensionDrawTexture = FALSE, glThreedDrawTexture = FALSE, glExtensionGPUShader4 = FALSE, glExtensionGPUShader100 = FALSE, vertexBufferObjectSupport = FALSE), FALSE)
OpenGLCapabilities.jcell_instance <- NULL
OpenGLCapabilities.jclinitDone <- FALSE
OpenGLCapabilities.jclinit <- function() {
    if (!OpenGLCapabilities.jclinitDone) {
        OpenGLCapabilities.jclinitDone <<- TRUE
        OpenGLCapabilities.jcell_instance <<- OpenGLCapabilities.jnew_0()
    }
    invisible(NULL)
}
OpenGLCapabilities.jstatic_instance <- function() { OpenGLCapabilities.jclinit(); OpenGLCapabilities.jcell_instance }
OpenGLCapabilities.jsetstatic_instance <- function(jvalue) { OpenGLCapabilities.jclinit(); OpenGLCapabilities.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLCapabilities.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$CUSTOM_GL_SURFACE_VIEW <- TRUE
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$initialized <- FALSE
    this$glVersionString <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$glShaderVersionString <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$shaderVersion <- 0
    this$glRenderer <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$glVendor <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$glExtensions <- JR.get(this$stringUtil, "EMPTY_STRING")
    invisible(NULL)
    this$acceleratedString <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$maxTextureSize <- 64
    this$VERSION_1_0 <- "1.0"
    this$VERSION_1_1 <- "1.1"
    this$VERSION_2_0 <- "2.0"
    this$VERSION_3_0 <- "3.0"
    this$VERSION_3_1 <- "3.1"
    this$VERSION_3_2 <- "3.2"
    this$VERSION_HIGHER_THAN_EXISTS <- "999.999"
    this$VERSION_UNK <- "Unk"
    this$GL_EXT_GPU_SHADER_100 <- "GL_ARB_shading_language_100"
    this$GL_EXT_GPU_SHADER4 <- "GL_EXT_gpu_shader4"
    this$glVersion <- this$glVersionString
    this$glInstanceVersion <- this$VERSION_UNK
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OpenGLCapabilities.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLCapabilities.jfields(this)
    invisible(this)
}
OpenGLCapabilities.jnew_0 <- function() { this <- JR.newObject(OpenGLCapabilities.jclass); OpenGLCapabilities.jinit_0(this); this }

OpenGLCapabilities.jm_getInstance_0 <- function() {
        return(OpenGLCapabilities.jstatic_instance())
}

OpenGLCapabilities.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isInitialized_0", OpenGLCapabilities.jvm_isInitialized_0)

OpenGLCapabilities.jvm_requireInitialization_0 <- function(this) {
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_requireInitialization_0", OpenGLCapabilities.jvm_requireInitialization_0)

OpenGLCapabilities.jvm_initCapabilities_1 <- function(this, gl) {
        METHOD_NAME <- "initGLCapabilities"
        jcaught1 <- tryCatch({
            features <- Features.jm_getInstance_0()
            openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
            openGLImageSpecificFactory <- OpenGLImageSpecificFactory.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            this$glVersionString <- JR.send(gl, "jm_glGetString_1", GL10.jstatic_GL_VERSION())
            GL_SHADING_LANGUAGE_VERSION <- 0x8b8c
            this$glShaderVersionString <- JR.send(gl, "jm_glGetString_1", GL_SHADING_LANGUAGE_VERSION)
            if (is.null(this$glShaderVersionString)) {
                this$glShaderVersionString <- JR.get(this$stringUtil, "EMPTY_STRING")
            }
            jcaught2 <- tryCatch({
                if (!is.null(this$glShaderVersionString) && JR.indexOf(this$glShaderVersionString, utf8ToInt(".")) >= 0) {
                    startIndex <- JR.lastIndexOf(this$glShaderVersionString, 32)
                    if (startIndex >= 0) {
                        this$glShaderVersionString <- JR.substring(this$glShaderVersionString, JR.i32(startIndex + 1))
                    }
                    this$shaderVersion <- Integer.jm_parseInt_1(JR.replace(this$glShaderVersionString, JR.get(CommonSeps.jm_getInstance_0(), "PERIOD"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e <- jcaught2
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, METHOD_NAME, e)
                } else JR.throw(jcaught2)
            }
            this$glRenderer <- JR.send(gl, "jm_glGetString_1", GL10.jstatic_GL_RENDERER())
            this$glVendor <- JR.send(gl, "jm_glGetString_1", GL10.jstatic_GL_VENDOR())
            this$glExtensions <- JR.send(gl, "jm_glGetString_1", GL10.jstatic_GL_EXTENSIONS())
            if (JR.indexOf(this$glExtensions, this$GL_EXT_GPU_SHADER_100) >= 0) {
                this$glExtensionGPUShader100 <- TRUE
            } else {
                this$glExtensionGPUShader100 <- FALSE
            }
            if (JR.indexOf(this$glExtensions, this$GL_EXT_GPU_SHADER4) >= 0) {
                this$glExtensionGPUShader4 <- TRUE
            } else {
                this$glExtensionGPUShader4 <- FALSE
            }
            if (is.null(this$glRenderer)) {
                this$glRenderer <- JR.get(this$stringUtil, "EMPTY_STRING")
            }
            if (JR.indexOf(JR.toLowerCase(this$glRenderer), "pixelflinger") >= 0) {
                this$acceleratedString <- JR.concat("Probably Not for ", JR.str(this$glRenderer))
                this$possiblyAccelerated <- FALSE
            } else {
                this$acceleratedString <- JR.concat("Probably for ", JR.str(this$glRenderer))
                this$possiblyAccelerated <- TRUE
            }
            this$glExtensionDrawTexture <- FALSE
            if (is.null(this$glVersionString)) {
                this$glVersionString <- JR.get(this$stringUtil, "EMPTY_STRING")
                this$glVersion <- this$VERSION_UNK
            } else if (JR.indexOf(this$glVersionString, " 1.0") >= 0) {
                this$glVersion <- this$VERSION_1_0
            } else if (JR.indexOf(this$glVersionString, " 1.1") >= 0) {
                this$glVersion <- this$VERSION_1_1
            } else {
                this$glVersion <- this$VERSION_UNK
            }
            if (JR.instanceOf(gl, GL11.jclass)) {
                this$glInstanceVersion <- this$VERSION_1_1
            } else if (JR.instanceOf(gl, GL10.jclass)) {
                this$glInstanceVersion <- this$VERSION_1_0
            }
            if (is.null(this$glVendor)) {
                this$glVendor <- JR.get(this$stringUtil, "EMPTY_STRING")
            }
            if (is.null(this$glExtensions)) {
                this$glExtensions <- JR.get(this$stringUtil, "EMPTY_STRING")
            }
            if (this$possiblyAccelerated) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "VBO:?"), "jm_appendboolean_1", (JR.same(this$glInstanceVersion, this$VERSION_1_1))), "jm_append_1", "||"), "jm_appendboolean_1", JR.send(this, "jm_isExtension_1", JR.get(openGLFeatureFactory, "OPENGL_VERTEX_BUFFER_OBJECT")))), this, METHOD_NAME)
                if ((JR.same(this$glInstanceVersion, this$VERSION_1_1) || JR.send(this, "jm_isExtension_1", JR.get(openGLFeatureFactory, "OPENGL_VERTEX_BUFFER_OBJECT")))) {
                    if (AndroidUtil.jm_isAndroid_0()) {
                        PreLogUtil.jm_put_3("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME)
                    } else {
                        PreLogUtil.jm_put_3("VBO implementation was detected, but disabled for now", this, METHOD_NAME)
                    }
                }
            }
            stringUtil <- StringUtil.jm_getInstance_0()
            if (JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL_AUTO_SELECT"))) {
                if (this$vertexBufferObjectSupport) {
                    JR.send(openGLImageSpecificFactory, "jm_setImageFactory_1", OpenGLESGL11VBOImageFactory.jnew_0())
                } else {
                    JR.send(stringBuffer, "jm_append_1", "OpenGL is on but ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.get(openGLFeatureFactory, "OPENGL_DRAW_TEXTURE")))
                    JR.send(stringBuffer, "jm_append_1", " was not available")
                    PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, METHOD_NAME)
                    JR.send(openGLImageSpecificFactory, "jm_setImageFactory_1", OpenGLESGL10ImageFactory.jnew_0())
                }
            } else {
                JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", JR.get(openGLFeatureFactory, "OPENGL_AUTO_SELECT")))
                JR.send(stringBuffer, "jm_append_1", " is not on")
                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, METHOD_NAME)
                JR.send(openGLImageSpecificFactory, "jm_setImageFactory_1", OpenGLESGL10ImageFactory.jnew_0())
            }
            maxTextureSizeArray <- JR.newArray(0, 1)
            JR.send(gl, "jm_glGetIntegerv_3", GL10.jstatic_GL_MAX_TEXTURE_SIZE(), maxTextureSizeArray, 0)
            this$maxTextureSize <- JR.aget(maxTextureSizeArray, 0)
            this$initialized <- TRUE
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, METHOD_NAME, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_initCapabilities_1", OpenGLCapabilities.jvm_initCapabilities_1)

OpenGLCapabilities.jvm_isExtension_1 <- function(this, gameFeature) {
        index <- JR.indexOf(this$glExtensions, JR.send(gameFeature, "jm_getName_0"))
        if (index >= 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isExtension_1", OpenGLCapabilities.jvm_isExtension_1)

OpenGLCapabilities.jvm_isGlExtensionDrawTexture_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glExtensionDrawTexture)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isGlExtensionDrawTexture_0", OpenGLCapabilities.jvm_isGlExtensionDrawTexture_0)

OpenGLCapabilities.jvm_isGlExtensionGPUShader100_0 <- function(this) {
        return(this$glExtensionGPUShader100)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isGlExtensionGPUShader100_0", OpenGLCapabilities.jvm_isGlExtensionGPUShader100_0)

OpenGLCapabilities.jvm_isGlExtensionGPUShader4_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glExtensionGPUShader4)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isGlExtensionGPUShader4_0", OpenGLCapabilities.jvm_isGlExtensionGPUShader4_0)

OpenGLCapabilities.jvm_getGlVersion_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glVersion)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_getGlVersion_0", OpenGLCapabilities.jvm_getGlVersion_0)

OpenGLCapabilities.jvm_getGlVersionString_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glVersionString)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_getGlVersionString_0", OpenGLCapabilities.jvm_getGlVersionString_0)

OpenGLCapabilities.jvm_getGlShaderVersion_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glShaderVersionString)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_getGlShaderVersion_0", OpenGLCapabilities.jvm_getGlShaderVersion_0)

OpenGLCapabilities.jvm_isGlThreedDrawTexture_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glThreedDrawTexture)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isGlThreedDrawTexture_0", OpenGLCapabilities.jvm_isGlThreedDrawTexture_0)

OpenGLCapabilities.jvm_getGlRenderer_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$glRenderer)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_getGlRenderer_0", OpenGLCapabilities.jvm_getGlRenderer_0)

OpenGLCapabilities.jvm_isVertexBufferObjectSupport_0 <- function(this) {
        JR.send(this, "jm_requireInitialization_0")
        return(this$vertexBufferObjectSupport)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isVertexBufferObjectSupport_0", OpenGLCapabilities.jvm_isVertexBufferObjectSupport_0)

OpenGLCapabilities.jvm_isTextureSizeValid_1 <- function(this, widthAndHeight) {
        JR.send(this, "jm_requireInitialization_0")
        if (this$maxTextureSize >= widthAndHeight) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isTextureSizeValid_1", OpenGLCapabilities.jvm_isTextureSizeValid_1)

OpenGLCapabilities.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "GL_VERSION: ")
        JR.send(stringBuffer, "jm_append_1", this$glVersionString)
        JR.send(stringBuffer, "jm_append_1", " GL_SHADING_LANGUAGE_VERSION: ")
        JR.send(stringBuffer, "jm_append_1", this$glShaderVersionString)
        JR.send(stringBuffer, "jm_append_1", " GL_RENDERER: ")
        JR.send(stringBuffer, "jm_append_1", this$glRenderer)
        JR.send(stringBuffer, "jm_append_1", " GL_VENDOR: ")
        JR.send(stringBuffer, "jm_append_1", this$glVendor)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", " Is Accelerated: ")
        JR.send(stringBuffer, "jm_append_1", this$acceleratedString)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", " VBO Support: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isVertexBufferObjectSupport_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", " Max Texture Size: ")
        JR.send(stringBuffer, "jm_appendint_1", this$maxTextureSize)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", " GL_EXTENSIONS: ")
        jcaught1 <- tryCatch({
            tokenizer <- Tokenizer.jnew_1(JR.get(commonSeps, "SPACE"))
            list <- JR.send(tokenizer, "jm_getTokensFromString_2", this$glExtensions, BasicArrayListD.jnew_0())
            size <- JR.send(list, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
                JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", JR.aget(JR.get(list, "objectArray"), index)))
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "TOSTRING"), e)
            } else JR.throw(jcaught1)
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_toString_0", OpenGLCapabilities.jvm_toString_0)



