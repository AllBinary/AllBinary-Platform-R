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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

TransformInfoObjectConfigGenerator.jclass <- JR.newClass("TransformInfoObjectConfigGenerator", function() JObject.jclass, function() list(TransformInfoObjectConfigGeneratorInterface.jclass),
    list(commonStrings = NULL), FALSE)
TransformInfoObjectConfigGenerator.jclinitDone <- FALSE
TransformInfoObjectConfigGenerator.jclinit <- function() {
    if (!TransformInfoObjectConfigGenerator.jclinitDone) {
        TransformInfoObjectConfigGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoObjectConfigGenerator.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
TransformInfoObjectConfigGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectConfigGenerator.jfields(this)
    invisible(this)
}
TransformInfoObjectConfigGenerator.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectConfigGenerator.jclass); TransformInfoObjectConfigGenerator.jinit_0(this); this }

TransformInfoObjectConfigGenerator.jvm_process_1 <- function(this, input) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TransformInfoObjectConfigGenerator.jclass, "jm_process_1", TransformInfoObjectConfigGenerator.jvm_process_1)



