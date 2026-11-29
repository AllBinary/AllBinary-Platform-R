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
# package org.allbinary.input.automation.module.configuration

InputAutomationModuleConfigurations.jclass <- JR.newClass("InputAutomationModuleConfigurations", function() JObject.jclass, function() list(),
    list(logUtil = NULL, hashMap = NULL), FALSE)
InputAutomationModuleConfigurations.jclinitDone <- FALSE
InputAutomationModuleConfigurations.jclinit <- function() {
    if (!InputAutomationModuleConfigurations.jclinitDone) {
        InputAutomationModuleConfigurations.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleConfigurations.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InputAutomationModuleConfigurations.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
InputAutomationModuleConfigurations.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InputAutomationModuleConfigurations.jclass); InputAutomationModuleConfigurations.jinit_2(this, jp1, jp2); this }

InputAutomationModuleConfigurations.jinit_1 <- function(this, inputAutomationModuleConfigurationList) {
    JObject.jinit_0(this)
    InputAutomationModuleConfigurations.jfields(this)
        JR.send(this, "jm_setHashMap_1", HashMap.jnew_0())
        size <- JR.send(inputAutomationModuleConfigurationList, "jm_size_0")
        inputAutomationModuleConfiguration <- NULL
        {
            index <- 0
            while (index < size) {
            inputAutomationModuleConfiguration <- JR.send(inputAutomationModuleConfigurationList, "jm_get_1", index)
            JR.send(this, "jm_add_1", inputAutomationModuleConfiguration)
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
InputAutomationModuleConfigurations.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationModuleConfigurations.jclass); InputAutomationModuleConfigurations.jinit_1(this, jp1); this }

InputAutomationModuleConfigurations.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModuleConfigurations.jfields(this)
        JR.send(this, "jm_setHashMap_1", HashMap.jnew_0())
    invisible(this)
}
InputAutomationModuleConfigurations.jnew_0 <- function() { this <- JR.newObject(InputAutomationModuleConfigurations.jclass); InputAutomationModuleConfigurations.jinit_0(this); this }

InputAutomationModuleConfigurations.jvm_add_1 <- function(this, inputAutomationModuleConfiguration) {
        JR.send(JR.send(this, "jm_getHashMap_0"), "jm_put_2", JR.send(inputAutomationModuleConfiguration, "jm_getClassName_0"), inputAutomationModuleConfiguration)
}
JR.defineMethod(InputAutomationModuleConfigurations.jclass, "jm_add_1", InputAutomationModuleConfigurations.jvm_add_1)

InputAutomationModuleConfigurations.jvm_remove_1 <- function(this, inputAutomationModuleConfiguration) {
        JR.send(JR.send(this, "jm_getHashMap_0"), "jm_remove_1", JR.send(inputAutomationModuleConfiguration, "jm_getClassName_0"))
}
JR.defineMethod(InputAutomationModuleConfigurations.jclass, "jm_remove_1", InputAutomationModuleConfigurations.jvm_remove_1)

InputAutomationModuleConfigurations.jvm_getHashMap_0 <- function(this) {
        return(this$hashMap)
}
JR.defineMethod(InputAutomationModuleConfigurations.jclass, "jm_getHashMap_0", InputAutomationModuleConfigurations.jvm_getHashMap_0)

InputAutomationModuleConfigurations.jvm_setHashMap_1 <- function(this, hashMap) {
        this$hashMap <- hashMap
}
JR.defineMethod(InputAutomationModuleConfigurations.jclass, "jm_setHashMap_1", InputAutomationModuleConfigurations.jvm_setHashMap_1)



