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
# package org.allbinary.logic.visual.transform.info.objectConfig

TransformInfoObjectConfigAndManipulatorFactoryBase.jclass <- JR.newClass("TransformInfoObjectConfigAndManipulatorFactoryBase", function() JObject.jclass, function() list(TransformInfoObjectConfigAndManipulatorFactoryInterface.jclass),
    list(commonStrings = NULL), FALSE)
TransformInfoObjectConfigAndManipulatorFactoryBase.jclinitDone <- FALSE
TransformInfoObjectConfigAndManipulatorFactoryBase.jclinit <- function() {
    if (!TransformInfoObjectConfigAndManipulatorFactoryBase.jclinitDone) {
        TransformInfoObjectConfigAndManipulatorFactoryBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoObjectConfigAndManipulatorFactoryBase.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectConfigAndManipulatorFactoryBase.jfields(this)
    invisible(this)
}
TransformInfoObjectConfigAndManipulatorFactoryBase.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectConfigAndManipulatorFactoryBase.jclass); TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0(this); this }

TransformInfoObjectConfigAndManipulatorFactoryBase.jvm_getInstance_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(TransformInfoObjectConfigAndManipulatorFactoryBase.jclass, "jm_getInstance_3", TransformInfoObjectConfigAndManipulatorFactoryBase.jvm_getInstance_3)

TransformInfoObjectConfigAndManipulatorFactoryBase.jvm_getInstance_2 <- function(this, abeClientInformation, transformInfoInterface) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TransformInfoObjectConfigAndManipulatorFactoryBase.jclass, "jm_getInstance_2", TransformInfoObjectConfigAndManipulatorFactoryBase.jvm_getInstance_2)



