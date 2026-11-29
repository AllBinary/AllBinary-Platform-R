# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.opengles.shader

CompositeShaderUpdater.jclass <- JR.newClass("CompositeShaderUpdater", function() ShaderUpdater.jclass, function() list(),
    list(commonSeps = NULL, shaderStrings = NULL, uniformBlockHandleArray = NULL, uniformBlockArray = NULL, uniformHandleArray = NULL, uniformArray = NULL, attributeHandleArray = NULL, attributeArray = NULL), FALSE)
CompositeShaderUpdater.jcell_instanceC <- NULL
CompositeShaderUpdater.jclinitDone <- FALSE
CompositeShaderUpdater.jclinit <- function() {
    if (!CompositeShaderUpdater.jclinitDone) {
        CompositeShaderUpdater.jclinitDone <<- TRUE
        CompositeShaderUpdater.jcell_instanceC <<- CompositeShaderUpdater.jnew_4(JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"), JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"), JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"), JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY"))
    }
    invisible(NULL)
}
CompositeShaderUpdater.jstatic_instanceC <- function() { CompositeShaderUpdater.jclinit(); CompositeShaderUpdater.jcell_instanceC }
CompositeShaderUpdater.jsetstatic_instanceC <- function(jvalue) { CompositeShaderUpdater.jclinit(); CompositeShaderUpdater.jcell_instanceC <<- jvalue; invisible(jvalue) }

CompositeShaderUpdater.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$shaderStrings <- ShaderStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CompositeShaderUpdater.jinit_4 <- function(this, uniformBlockArray, uniformArray, attributeArray, attributeHandleArray) {
    ShaderUpdater.jinit_0(this)
    CompositeShaderUpdater.jfields(this)
        this$uniformBlockArray <- uniformBlockArray
        this$uniformBlockHandleArray <- JR.newArray(0, JR.alength(this$uniformBlockArray))
        this$uniformArray <- uniformArray
        this$uniformHandleArray <- JR.newArray(0, JR.alength(this$uniformArray))
        this$attributeArray <- attributeArray
        this$attributeHandleArray <- attributeHandleArray
    invisible(this)
}
CompositeShaderUpdater.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CompositeShaderUpdater.jclass); CompositeShaderUpdater.jinit_4(this, jp1, jp2, jp3, jp4); this }

CompositeShaderUpdater.jm_getInstance_0 <- function() {
        return(CompositeShaderUpdater.jstatic_instanceC())
}

CompositeShaderUpdater.jvm_onSurfaceCreated_3 <- function(this, gl, eglConfig, programHandle) {
}
JR.defineMethod(CompositeShaderUpdater.jclass, "jm_onSurfaceCreated_3", CompositeShaderUpdater.jvm_onSurfaceCreated_3)

CompositeShaderUpdater.jvm_onSurfaceDestroyed_1 <- function(this, gl) {
}
JR.defineMethod(CompositeShaderUpdater.jclass, "jm_onSurfaceDestroyed_1", CompositeShaderUpdater.jvm_onSurfaceDestroyed_1)



