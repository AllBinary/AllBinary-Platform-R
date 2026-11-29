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
# package org.allbinary.graphics.threed

#SWTWithoutJOGL
SWTJOGLProcessor.jclass <- JR.newClass("SWTJOGLProcessor", function() JObject.jclass, function() list(Runnable.jclass),
    list(glHolder = NULL), FALSE)
SWTJOGLProcessor.jcell_instance <- NULL
SWTJOGLProcessor.jclinitDone <- FALSE
SWTJOGLProcessor.jclinit <- function() {
    if (!SWTJOGLProcessor.jclinitDone) {
        SWTJOGLProcessor.jclinitDone <<- TRUE
        SWTJOGLProcessor.jcell_instance <<- SWTJOGLProcessor.jnew_0()
    }
    invisible(NULL)
}
SWTJOGLProcessor.jstatic_instance <- function() { SWTJOGLProcessor.jclinit(); SWTJOGLProcessor.jcell_instance }
SWTJOGLProcessor.jsetstatic_instance <- function(jvalue) { SWTJOGLProcessor.jclinit(); SWTJOGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

SWTJOGLProcessor.jfields <- function(this) {
    this$glHolder <- local({
        jaclass <- JR.newClass("SWTJOGLProcessor$Anonymous", function() GLHolder.jclass, function() list(), list(), FALSE)
        JR.defineMethod(jaclass, "jm_run_1", function(this, renderer) {
})
        jself <- JR.newObject(jaclass)
        jself$.jouter <- this
        GLHolder.jinit_0(jself)
        jself
    })
    invisible(NULL)
}
SWTJOGLProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SWTJOGLProcessor.jfields(this)
    invisible(this)
}
SWTJOGLProcessor.jnew_0 <- function() { this <- JR.newObject(SWTJOGLProcessor.jclass); SWTJOGLProcessor.jinit_0(this); this }

SWTJOGLProcessor.jm_getInstance_0 <- function() {
        return(SWTJOGLProcessor.jstatic_instance())
}

SWTJOGLProcessor.jvm_init_2 <- function(this, display, comp) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_init_2", SWTJOGLProcessor.jvm_init_2)

SWTJOGLProcessor.jvm_isHolderCreated_0 <- function(this) {
        return(JR.get(this$glHolder, "isCreated"))
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_isHolderCreated_0", SWTJOGLProcessor.jvm_isHolderCreated_0)

SWTJOGLProcessor.jvm_setRenderer_1 <- function(this, renderer) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_setRenderer_1", SWTJOGLProcessor.jvm_setRenderer_1)

SWTJOGLProcessor.jvm_isJOGL_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_isJOGL_0", SWTJOGLProcessor.jvm_isJOGL_0)

SWTJOGLProcessor.jvm_createSurface_0 <- function(this) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_createSurface_0", SWTJOGLProcessor.jvm_createSurface_0)

SWTJOGLProcessor.jvm_onSurfaceCreated_0 <- function(this) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_onSurfaceCreated_0", SWTJOGLProcessor.jvm_onSurfaceCreated_0)

SWTJOGLProcessor.jvm_onSurfaceChangedForEvent_1 <- function(this, event) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_onSurfaceChangedForEvent_1", SWTJOGLProcessor.jvm_onSurfaceChangedForEvent_1)

SWTJOGLProcessor.jvm_onSurfaceChanged_0 <- function(this) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_onSurfaceChanged_0", SWTJOGLProcessor.jvm_onSurfaceChanged_0)

SWTJOGLProcessor.jvm_onSurfaceChangedWH_2 <- function(this, width, height) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_onSurfaceChangedWH_2", SWTJOGLProcessor.jvm_onSurfaceChangedWH_2)

SWTJOGLProcessor.jvm_addListener_0 <- function(this) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_addListener_0", SWTJOGLProcessor.jvm_addListener_0)

SWTJOGLProcessor.jvm_addListeners_1 <- function(this, midlet) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_addListeners_1", SWTJOGLProcessor.jvm_addListeners_1)

SWTJOGLProcessor.jvm_run_0 <- function(this) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_run_0", SWTJOGLProcessor.jvm_run_0)

SWTJOGLProcessor.jvm_clear_0 <- function(this) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_clear_0", SWTJOGLProcessor.jvm_clear_0)

SWTJOGLProcessor.jvm_setCustom_3 <- function(this, width, height, ratio) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_setCustom_3", SWTJOGLProcessor.jvm_setCustom_3)

SWTJOGLProcessor.jvm_setRatioProcessor_1 <- function(this, ratioProcessor) {
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_setRatioProcessor_1", SWTJOGLProcessor.jvm_setRatioProcessor_1)

SWTJOGLProcessor.jvm_charWidth_2 <- function(this, font, ch) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_charWidth_2", SWTJOGLProcessor.jvm_charWidth_2)

SWTJOGLProcessor.jvm_charsWidth_4 <- function(this, font, ch, offset, length) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_charsWidth_4", SWTJOGLProcessor.jvm_charsWidth_4)

SWTJOGLProcessor.jvm_stringWidth_2 <- function(this, font, str) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_stringWidth_2", SWTJOGLProcessor.jvm_stringWidth_2)

SWTJOGLProcessor.jvm_substringWidth_4 <- function(this, font, str, offset, len) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(SWTJOGLProcessor.jclass, "jm_substringWidth_4", SWTJOGLProcessor.jvm_substringWidth_4)



