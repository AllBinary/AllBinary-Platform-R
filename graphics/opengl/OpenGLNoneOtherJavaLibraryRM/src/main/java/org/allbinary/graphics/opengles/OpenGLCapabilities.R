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
    list(CUSTOM_GL_SURFACE_VIEW = FALSE, VERSION_1_0 = NULL, VERSION_1_1 = NULL, VERSION_2_0 = NULL, VERSION_3_0 = NULL, VERSION_3_1 = NULL, VERSION_3_2 = NULL, VERSION_HIGHER_THAN_EXISTS = NULL, glVersion = NULL, shaderVersion = 0, glInstanceVersion = NULL, maxTextureSize = 0), FALSE)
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
    this$CUSTOM_GL_SURFACE_VIEW <- TRUE
    this$VERSION_1_0 <- "1.0"
    this$VERSION_1_1 <- "1.1"
    this$VERSION_2_0 <- "2.0"
    this$VERSION_3_0 <- "3.0"
    this$VERSION_3_1 <- "3.1"
    this$VERSION_3_2 <- "3.2"
    this$VERSION_HIGHER_THAN_EXISTS <- "999.999"
    this$glVersion <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$shaderVersion <- 0
    this$glInstanceVersion <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$maxTextureSize <- 64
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
        return(TRUE)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isInitialized_0", OpenGLCapabilities.jvm_isInitialized_0)

OpenGLCapabilities.jvm_initCapabilities_1 <- function(this, gl) {
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_initCapabilities_1", OpenGLCapabilities.jvm_initCapabilities_1)

OpenGLCapabilities.jvm_isGlExtensionDrawTexture_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isGlExtensionDrawTexture_0", OpenGLCapabilities.jvm_isGlExtensionDrawTexture_0)

OpenGLCapabilities.jvm_getGlVersion_0 <- function(this) {
        return(this$glVersion)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_getGlVersion_0", OpenGLCapabilities.jvm_getGlVersion_0)

OpenGLCapabilities.jvm_isVertexBufferObjectSupport_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isVertexBufferObjectSupport_0", OpenGLCapabilities.jvm_isVertexBufferObjectSupport_0)

OpenGLCapabilities.jvm_isTextureSizeValid_1 <- function(this, widthAndHeight) {
        return(TRUE)
}
JR.defineMethod(OpenGLCapabilities.jclass, "jm_isTextureSizeValid_1", OpenGLCapabilities.jvm_isTextureSizeValid_1)



