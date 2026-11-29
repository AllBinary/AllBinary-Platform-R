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
# package org.allbinary.logic.visual.transform.info

TransformInfoHttpStoreNoManipulation.jclass <- JR.newClass("TransformInfoHttpStoreNoManipulation", function() TransformInfoHttpStore.jclass, function() list(),
    list(), FALSE)
TransformInfoHttpStoreNoManipulation.jclinitDone <- FALSE
TransformInfoHttpStoreNoManipulation.jclinit <- function() {
    if (!TransformInfoHttpStoreNoManipulation.jclinitDone) {
        TransformInfoHttpStoreNoManipulation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttpStoreNoManipulation.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoHttpStoreNoManipulation.jinit_2 <- function(this, propertiesHashMap, pageContext) {
        TransformInfoHttpStore.jinit_2(this, propertiesHashMap, pageContext)
        TransformInfoHttpStoreNoManipulation.jfields(this)
    invisible(this)
}
TransformInfoHttpStoreNoManipulation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoHttpStoreNoManipulation.jclass); TransformInfoHttpStoreNoManipulation.jinit_2(this, jp1, jp2); this }

TransformInfoHttpStoreNoManipulation.jvm_setObjectConfigFile_1 <- function(this, value) {
        JR.send(this, "jm_setObjectConfigFileName_1", value)
        JR.send(this, "jm_setObjectConfigInterface_1", JR.send(TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0(), "jm_getInstance_2", this, JR.send(this, "jm_getObjectConfigFilePath_0")))
}
JR.defineMethod(TransformInfoHttpStoreNoManipulation.jclass, "jm_setObjectConfigFile_1", TransformInfoHttpStoreNoManipulation.jvm_setObjectConfigFile_1)

TransformInfoHttpStoreNoManipulation.jvm_setObjectConfig_1 <- function(this, value) {
        JR.throw(Exception.jnew_1("Should not set from config"))
}
JR.defineMethod(TransformInfoHttpStoreNoManipulation.jclass, "jm_setObjectConfig_1", TransformInfoHttpStoreNoManipulation.jvm_setObjectConfig_1)



