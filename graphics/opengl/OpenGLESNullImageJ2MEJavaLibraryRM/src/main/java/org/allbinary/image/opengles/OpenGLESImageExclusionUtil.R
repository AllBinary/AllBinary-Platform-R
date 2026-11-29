# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.opengles

OpenGLESImageExclusionUtil.jclass <- JR.newClass("OpenGLESImageExclusionUtil", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
OpenGLESImageExclusionUtil.jcell_instance <- NULL
OpenGLESImageExclusionUtil.jclinitDone <- FALSE
OpenGLESImageExclusionUtil.jclinit <- function() {
    if (!OpenGLESImageExclusionUtil.jclinitDone) {
        OpenGLESImageExclusionUtil.jclinitDone <<- TRUE
        OpenGLESImageExclusionUtil.jcell_instance <<- OpenGLESImageExclusionUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLESImageExclusionUtil.jstatic_instance <- function() { OpenGLESImageExclusionUtil.jclinit(); OpenGLESImageExclusionUtil.jcell_instance }
OpenGLESImageExclusionUtil.jsetstatic_instance <- function(jvalue) { OpenGLESImageExclusionUtil.jclinit(); OpenGLESImageExclusionUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLESImageExclusionUtil.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
OpenGLESImageExclusionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESImageExclusionUtil.jfields(this)
    invisible(this)
}
OpenGLESImageExclusionUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLESImageExclusionUtil.jclass); OpenGLESImageExclusionUtil.jinit_0(this); this }

OpenGLESImageExclusionUtil.jm_getInstance_0 <- function() {
        return(OpenGLESImageExclusionUtil.jstatic_instance())
}

OpenGLESImageExclusionUtil.jvm_isCustomScaling_1 <- function(this, image) {
        return(FALSE)
}
JR.defineMethod(OpenGLESImageExclusionUtil.jclass, "jm_isCustomScaling_1", OpenGLESImageExclusionUtil.jvm_isCustomScaling_1)



