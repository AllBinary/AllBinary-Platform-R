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

AdminEmailInfo.jclass <- JR.newClass("AdminEmailInfo", function() BasicEmailInfo.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AdminEmailInfo.jclinitDone <- FALSE
AdminEmailInfo.jclinit <- function() {
    if (!AdminEmailInfo.jclinitDone) {
        AdminEmailInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdminEmailInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AdminEmailInfo.jinit_2 <- function(this, subject, textBody) {
        BasicEmailInfo.jinit_2(this, subject, textBody)
        AdminEmailInfo.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_init_0")
    invisible(this)
}
AdminEmailInfo.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AdminEmailInfo.jclass); AdminEmailInfo.jinit_2(this, jp1, jp2); this }

AdminEmailInfo.jvm_init_0 <- function(this) {
        adminConfigurationInterface <- AdminConfiguration.jnew_0()
        contextConfigurationInterface <- JR.send(adminConfigurationInterface, "jm_getContextConfigurationInterface_0")
        emailServerConfigurationInterface <- JR.send(contextConfigurationInterface, "jm_getEmailServerConfigurationInterface_0")
        JR.send(this, "jm_setEmailServerConfigurationInterface_1", emailServerConfigurationInterface)
}
JR.defineMethod(AdminEmailInfo.jclass, "jm_init_0", AdminEmailInfo.jvm_init_0)



