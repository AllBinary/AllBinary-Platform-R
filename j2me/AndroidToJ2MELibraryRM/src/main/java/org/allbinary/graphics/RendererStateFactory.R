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
# package org.allbinary.graphics

RendererStateFactory.jclass <- JR.newClass("RendererStateFactory", function() JObject.jclass, function() list(),
    list(loaded = FALSE, surfaceChanged = FALSE), FALSE)
RendererStateFactory.jcell_instance <- NULL
RendererStateFactory.jclinitDone <- FALSE
RendererStateFactory.jclinit <- function() {
    if (!RendererStateFactory.jclinitDone) {
        RendererStateFactory.jclinitDone <<- TRUE
        RendererStateFactory.jcell_instance <<- RendererStateFactory.jnew_0()
    }
    invisible(NULL)
}
RendererStateFactory.jstatic_instance <- function() { RendererStateFactory.jclinit(); RendererStateFactory.jcell_instance }
RendererStateFactory.jsetstatic_instance <- function(jvalue) { RendererStateFactory.jclinit(); RendererStateFactory.jcell_instance <<- jvalue; invisible(jvalue) }

RendererStateFactory.jfields <- function(this) {
    this$loaded <- FALSE
    this$surfaceChanged <- FALSE
    invisible(NULL)
}
RendererStateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RendererStateFactory.jfields(this)
    invisible(this)
}
RendererStateFactory.jnew_0 <- function() { this <- JR.newObject(RendererStateFactory.jclass); RendererStateFactory.jinit_0(this); this }

RendererStateFactory.jm_getInstance_0 <- function() {
        return(RendererStateFactory.jstatic_instance())
}

RendererStateFactory.jvm_setLoaded_1 <- function(this, loaded) {
        this$loaded <- loaded
}
JR.defineMethod(RendererStateFactory.jclass, "jm_setLoaded_1", RendererStateFactory.jvm_setLoaded_1)

RendererStateFactory.jvm_isLoaded_0 <- function(this) {
        return(this$loaded)
}
JR.defineMethod(RendererStateFactory.jclass, "jm_isLoaded_0", RendererStateFactory.jvm_isLoaded_0)

RendererStateFactory.jvm_setSurfaceChanged_1 <- function(this, initialized) {
        this$surfaceChanged <- initialized
}
JR.defineMethod(RendererStateFactory.jclass, "jm_setSurfaceChanged_1", RendererStateFactory.jvm_setSurfaceChanged_1)

RendererStateFactory.jvm_isSurfaceChanged_0 <- function(this) {
        return(this$surfaceChanged)
}
JR.defineMethod(RendererStateFactory.jclass, "jm_isSurfaceChanged_0", RendererStateFactory.jvm_isSurfaceChanged_0)



