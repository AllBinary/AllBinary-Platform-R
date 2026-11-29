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

OpenGLFeatureUtil.jclass <- JR.newClass("OpenGLFeatureUtil", function() JObject.jclass, function() list(),
    list(anyThreed = FALSE), FALSE)
OpenGLFeatureUtil.jcell_instance <- NULL
OpenGLFeatureUtil.jclinitDone <- FALSE
OpenGLFeatureUtil.jclinit <- function() {
    if (!OpenGLFeatureUtil.jclinitDone) {
        OpenGLFeatureUtil.jclinitDone <<- TRUE
        OpenGLFeatureUtil.jcell_instance <<- OpenGLFeatureUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLFeatureUtil.jstatic_instance <- function() { OpenGLFeatureUtil.jclinit(); OpenGLFeatureUtil.jcell_instance }
OpenGLFeatureUtil.jsetstatic_instance <- function(jvalue) { OpenGLFeatureUtil.jclinit(); OpenGLFeatureUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLFeatureUtil.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

OpenGLFeatureUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLFeatureUtil.jfields(this)
        openGLConfiguration <- OpenGLConfiguration.jm_getInstance_0()
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        this$anyThreed <- JR.send(openGLConfiguration, "jm_isOpenGL_0") && (JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL_2D_AND_3D")) || JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL_3D")))
    invisible(this)
}
OpenGLFeatureUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLFeatureUtil.jclass); OpenGLFeatureUtil.jinit_0(this); this }

OpenGLFeatureUtil.jm_getInstance_0 <- function() {
        return(OpenGLFeatureUtil.jstatic_instance())
}

OpenGLFeatureUtil.jvm_isAnyThreed_0 <- function(this) {
        return(this$anyThreed)
}
JR.defineMethod(OpenGLFeatureUtil.jclass, "jm_isAnyThreed_0", OpenGLFeatureUtil.jvm_isAnyThreed_0)



