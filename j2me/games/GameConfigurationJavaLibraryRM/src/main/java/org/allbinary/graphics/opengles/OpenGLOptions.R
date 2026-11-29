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

OpenGLOptions.jclass <- JR.newClass("OpenGLOptions", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLOptions.jclinitDone <- FALSE
OpenGLOptions.jclinit <- function() {
    if (!OpenGLOptions.jclinitDone) {
        OpenGLOptions.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLOptions.jfields <- function(this) {
    invisible(NULL)
}
OpenGLOptions.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLOptions.jfields(this)
    invisible(this)
}
OpenGLOptions.jnew_0 <- function() { this <- JR.newObject(OpenGLOptions.jclass); OpenGLOptions.jinit_0(this); this }

OpenGLOptions.jvm_init_0 <- function(this) {
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL_OPTIONS"))) {
            openGLMultipleList <- BasicArrayListD.jnew_0()
            JR.send(openGLMultipleList, "jm_add_1", JR.get(openGLFeatureFactory, "OPENGL"))
            JR.send(GameFeatureChoiceGroups.jm_getMultipleInstance_0(), "jm_add_2", "OpenGL (Complete Restart)", openGLMultipleList)
            openGLVersionSelectorMultipleList <- BasicArrayListD.jnew_0()
            JR.send(openGLVersionSelectorMultipleList, "jm_add_1", JR.get(openGLFeatureFactory, "OPENGL_AUTO_SELECT"))
            JR.send(openGLVersionSelectorMultipleList, "jm_add_1", JR.get(openGLFeatureFactory, "OPENGL_MINIMUM"))
            JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_add_2", "OpenGL Version Selector", openGLVersionSelectorMultipleList)
            openGLImageColorMultipleList <- BasicArrayListD.jnew_0()
            JR.send(openGLImageColorMultipleList, "jm_add_1", JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_4444"))
            JR.send(openGLImageColorMultipleList, "jm_add_1", JR.get(openGLFeatureFactory, "IMAGE_COLOR_DEPTH_8888"))
            JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_add_2", "OpenGL Image Color RGBA", openGLImageColorMultipleList)
        }
}
JR.defineMethod(OpenGLOptions.jclass, "jm_init_0", OpenGLOptions.jvm_init_0)



