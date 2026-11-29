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

ModelViewProjection.jclass <- JR.newClass("ModelViewProjection", function() JObject.jclass, function() list(),
    list(), FALSE)
ModelViewProjection.jcell_instance <- NULL
ModelViewProjection.jclinitDone <- FALSE
ModelViewProjection.jclinit <- function() {
    if (!ModelViewProjection.jclinitDone) {
        ModelViewProjection.jclinitDone <<- TRUE
        ModelViewProjection.jcell_instance <<- ModelViewProjection.jnew_0()
    }
    invisible(NULL)
}
ModelViewProjection.jstatic_instance <- function() { ModelViewProjection.jclinit(); ModelViewProjection.jcell_instance }
ModelViewProjection.jsetstatic_instance <- function(jvalue) { ModelViewProjection.jclinit(); ModelViewProjection.jcell_instance <<- jvalue; invisible(jvalue) }

ModelViewProjection.jfields <- function(this) {
    invisible(NULL)
}
ModelViewProjection.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ModelViewProjection.jfields(this)
    invisible(this)
}
ModelViewProjection.jnew_0 <- function() { this <- JR.newObject(ModelViewProjection.jclass); ModelViewProjection.jinit_0(this); this }

ModelViewProjection.jm_getInstance_0 <- function() {
        return(ModelViewProjection.jstatic_instance())
}

ModelViewProjection.jvm_get_0 <- function(this) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_FLOAT_ARRAY"))
}
JR.defineMethod(ModelViewProjection.jclass, "jm_get_0", ModelViewProjection.jvm_get_0)



