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
# package org.allbinary.business.context.configuration

ContextConfigurationTableMapping.jclass <- JR.newClass("ContextConfigurationTableMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(contextConfigurationInterface = NULL), FALSE)
ContextConfigurationTableMapping.jclinitDone <- FALSE
ContextConfigurationTableMapping.jclinit <- function() {
    if (!ContextConfigurationTableMapping.jclinitDone) {
        ContextConfigurationTableMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ContextConfigurationTableMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ContextConfigurationTableMapping.jinit_1 <- function(this, contextConfigurationInterface) {
    JObject.jinit_0(this)
    ContextConfigurationTableMapping.jfields(this)
        this$contextConfigurationInterface <- contextConfigurationInterface
    invisible(this)
}
ContextConfigurationTableMapping.jnew_1 <- function(jp1) { this <- JR.newObject(ContextConfigurationTableMapping.jclass); ContextConfigurationTableMapping.jinit_1(this, jp1); this }

ContextConfigurationTableMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(hashMap)
}
JR.defineMethod(ContextConfigurationTableMapping.jclass, "jm_toHashMap_0", ContextConfigurationTableMapping.jvm_toHashMap_0)

ContextConfigurationTableMapping.jvm_getKey_0 <- function(this) {
        return(JR.get(ContextConfigurationData.jm_getInstance_0(), "NAME"))
}
JR.defineMethod(ContextConfigurationTableMapping.jclass, "jm_getKey_0", ContextConfigurationTableMapping.jvm_getKey_0)

ContextConfigurationTableMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        return(vector)
}
JR.defineMethod(ContextConfigurationTableMapping.jclass, "jm_toVector_0", ContextConfigurationTableMapping.jvm_toVector_0)



