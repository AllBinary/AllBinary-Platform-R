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
# package org.allbinary.logic.communication.smtp.configuration.server

EmailServerConfigurationMapping.jclass <- JR.newClass("EmailServerConfigurationMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(emailServerConfigurationInterface = NULL), FALSE)
EmailServerConfigurationMapping.jclinitDone <- FALSE
EmailServerConfigurationMapping.jclinit <- function() {
    if (!EmailServerConfigurationMapping.jclinitDone) {
        EmailServerConfigurationMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmailServerConfigurationMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

EmailServerConfigurationMapping.jinit_1 <- function(this, emailServerConfigurationInterface) {
    JObject.jinit_0(this)
    EmailServerConfigurationMapping.jfields(this)
        this$emailServerConfigurationInterface <- emailServerConfigurationInterface
    invisible(this)
}
EmailServerConfigurationMapping.jnew_1 <- function(jp1) { this <- JR.newObject(EmailServerConfigurationMapping.jclass); EmailServerConfigurationMapping.jinit_1(this, jp1); this }

EmailServerConfigurationMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", EmailServerConfigurationData.jstatic_SERVER(), JR.send(this$emailServerConfigurationInterface, "jm_getSmtpServer_0"))
        JR.send(hashMap, "jm_put_2", EmailServerConfigurationData.jstatic_ACCOUNT(), JR.send(this$emailServerConfigurationInterface, "jm_getAccountName_0"))
        JR.send(hashMap, "jm_put_2", EmailServerConfigurationData.jstatic_PASSWORD(), JR.send(this$emailServerConfigurationInterface, "jm_getPassword_0"))
        return(hashMap)
}
JR.defineMethod(EmailServerConfigurationMapping.jclass, "jm_toHashMap_0", EmailServerConfigurationMapping.jvm_toHashMap_0)

EmailServerConfigurationMapping.jvm_getKey_0 <- function(this) {
        return(EmailServerConfigurationData.jstatic_NAME())
}
JR.defineMethod(EmailServerConfigurationMapping.jclass, "jm_getKey_0", EmailServerConfigurationMapping.jvm_getKey_0)

EmailServerConfigurationMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", JR.send(this$emailServerConfigurationInterface, "jm_getSmtpServer_0"))
        return(vector)
}
JR.defineMethod(EmailServerConfigurationMapping.jclass, "jm_toVector_0", EmailServerConfigurationMapping.jvm_toVector_0)



