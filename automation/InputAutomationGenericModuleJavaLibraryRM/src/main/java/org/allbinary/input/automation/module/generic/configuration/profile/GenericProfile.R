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
# package org.allbinary.input.automation.module.generic.configuration.profile

GenericProfile.jclass <- JR.newClass("GenericProfile", function() JObject.jclass, function() list(),
    list(logUtil = NULL, name = NULL, vector = NULL, genericProfileActions = NULL), FALSE)
GenericProfile.jclinitDone <- FALSE
GenericProfile.jclinit <- function() {
    if (!GenericProfile.jclinitDone) {
        GenericProfile.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericProfile.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfile.jinit_1 <- function(this, jp1) {
    invisible(this)
}
GenericProfile.jnew_1 <- function(jp1) { this <- JR.newObject(GenericProfile.jclass); GenericProfile.jinit_1(this, jp1); this }

GenericProfile.jvm_getGenericProfileDataWorkerTypeVector_0 <- function(this) {
        return(this$vector)
}
JR.defineMethod(GenericProfile.jclass, "jm_getGenericProfileDataWorkerTypeVector_0", GenericProfile.jvm_getGenericProfileDataWorkerTypeVector_0)

GenericProfile.jvm_add_1 <- function(this, genericProfileDataWorkerType) {
        if (!JR.send(this$vector, "jm_contains_1", genericProfileDataWorkerType)) {
            JR.send(this$vector, "jm_add_1", genericProfileDataWorkerType)
        }
}
JR.defineMethod(GenericProfile.jclass, "jm_add_1", GenericProfile.jvm_add_1)

GenericProfile.jvm_remove_1 <- function(this, genericProfileDataWorkerType) {
        JR.send(this$vector, "jm_remove_1", genericProfileDataWorkerType)
}
JR.defineMethod(GenericProfile.jclass, "jm_remove_1", GenericProfile.jvm_remove_1)

GenericProfile.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createTextNode_3(document, GenericProfileData.jstatic_NAME(), this$name)
        size <- JR.send(this$vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            genericProfileDataWorkerType <- JR.send(this$vector, "jm_get_1", index)
            JR.send(node, "jm_appendChild_1", JR.send(genericProfileDataWorkerType, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(GenericProfile.jclass, "jm_toXmlNode_1", GenericProfile.jvm_toXmlNode_1)

GenericProfile.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GenericProfile.jclass, "jm_getName_0", GenericProfile.jvm_getName_0)

GenericProfile.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GenericProfile.jclass, "jm_setName_1", GenericProfile.jvm_setName_1)

GenericProfile.jvm_getGenericProfileActions_0 <- function(this) {
        return(this$genericProfileActions)
}
JR.defineMethod(GenericProfile.jclass, "jm_getGenericProfileActions_0", GenericProfile.jvm_getGenericProfileActions_0)

GenericProfile.jvm_setGenericProfileActions_1 <- function(this, genericProfileActions) {
        this$genericProfileActions <- genericProfileActions
}
JR.defineMethod(GenericProfile.jclass, "jm_setGenericProfileActions_1", GenericProfile.jvm_setGenericProfileActions_1)



