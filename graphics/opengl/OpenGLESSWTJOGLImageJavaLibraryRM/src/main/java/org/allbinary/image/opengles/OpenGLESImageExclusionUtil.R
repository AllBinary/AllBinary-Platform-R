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
    list(EXCLUSION = NULL, list = NULL), FALSE)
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
    this$EXCLUSION <- "font"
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
        imageName <- JR.send(image, "jm_getName_0")
        isNormalScaling <- JR.send(this$list, "jm_size_0") == 0 || JR.startsWith(imageName, this$EXCLUSION)
        if (isNormalScaling) {
            return(FALSE)
        } else {
            size <- JR.send(this$list, "jm_size_0")
            name <- NULL
            {
                index <- 0
                while (index < size) {
                name <- JR.send(this$list, "jm_get_1", index)
                if (JR.startsWith(imageName, name)) {
                    isNormalScaling <- TRUE
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
        if (isNormalScaling) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(OpenGLESImageExclusionUtil.jclass, "jm_isCustomScaling_1", OpenGLESImageExclusionUtil.jvm_isCustomScaling_1)



