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
# package org.allbinary.device

OpenGLESGraphicsCompositeFactory.jclass <- JR.newClass("OpenGLESGraphicsCompositeFactory", function() JObject.jclass, function() list(),
    list(openGLESGraphicsFactory = NULL), FALSE)
OpenGLESGraphicsCompositeFactory.jcell_instance <- NULL
OpenGLESGraphicsCompositeFactory.jclinitDone <- FALSE
OpenGLESGraphicsCompositeFactory.jclinit <- function() {
    if (!OpenGLESGraphicsCompositeFactory.jclinitDone) {
        OpenGLESGraphicsCompositeFactory.jclinitDone <<- TRUE
        OpenGLESGraphicsCompositeFactory.jcell_instance <<- OpenGLESGraphicsCompositeFactory.jnew_0()
    }
    invisible(NULL)
}
OpenGLESGraphicsCompositeFactory.jstatic_instance <- function() { OpenGLESGraphicsCompositeFactory.jclinit(); OpenGLESGraphicsCompositeFactory.jcell_instance }
OpenGLESGraphicsCompositeFactory.jsetstatic_instance <- function(jvalue) { OpenGLESGraphicsCompositeFactory.jclinit(); OpenGLESGraphicsCompositeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLESGraphicsCompositeFactory.jfields <- function(this) {
    this$openGLESGraphicsFactory <- OpenGLESGraphicsFactory.jnew_0()
    invisible(NULL)
}
OpenGLESGraphicsCompositeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESGraphicsCompositeFactory.jfields(this)
    invisible(this)
}
OpenGLESGraphicsCompositeFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLESGraphicsCompositeFactory.jclass); OpenGLESGraphicsCompositeFactory.jinit_0(this); this }

OpenGLESGraphicsCompositeFactory.jm_getInstance_0 <- function() {
        return(OpenGLESGraphicsCompositeFactory.jstatic_instance())
}

OpenGLESGraphicsCompositeFactory.jvm_set_1 <- function(this, openGLESGraphicsFactory) {
        this$openGLESGraphicsFactory <- openGLESGraphicsFactory
}
JR.defineMethod(OpenGLESGraphicsCompositeFactory.jclass, "jm_set_1", OpenGLESGraphicsCompositeFactory.jvm_set_1)

OpenGLESGraphicsCompositeFactory.jvm_get_0 <- function(this) {
        return(this$openGLESGraphicsFactory)
}
JR.defineMethod(OpenGLESGraphicsCompositeFactory.jclass, "jm_get_0", OpenGLESGraphicsCompositeFactory.jvm_get_0)



