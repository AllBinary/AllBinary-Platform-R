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
# package org.allbinary.logic.communication.smtp.info

StoreEmailInfo.jclass <- JR.newClass("StoreEmailInfo", function() BasicEmailInfo.jclass, function() list(),
    list(logUtil = NULL, storeFrontInterface = NULL), FALSE)
StoreEmailInfo.jclinitDone <- FALSE
StoreEmailInfo.jclinit <- function() {
    if (!StoreEmailInfo.jclinitDone) {
        StoreEmailInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreEmailInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreEmailInfo.jinit_3 <- function(this, storeFrontInterface, subject, textBody) {
        BasicEmailInfo.jinit_2(this, subject, textBody)
        StoreEmailInfo.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
        this$storeFrontInterface <- storeFrontInterface
        JR.send(this, "jm_init_0")
    invisible(this)
}
StoreEmailInfo.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(StoreEmailInfo.jclass); StoreEmailInfo.jinit_3(this, jp1, jp2, jp3); this }

StoreEmailInfo.jvm_init_0 <- function(this) {
        contextConfigurationInterface <- JR.send(this$storeFrontInterface, "jm_getContextConfigurationInterface_0")
        emailServerConfigurationInterface <- JR.send(contextConfigurationInterface, "jm_getEmailServerConfigurationInterface_0")
        JR.send(this, "jm_setEmailServerConfigurationInterface_1", emailServerConfigurationInterface)
}
JR.defineMethod(StoreEmailInfo.jclass, "jm_init_0", StoreEmailInfo.jvm_init_0)



