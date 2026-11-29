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

EmailServerConfigurationData.jclass <- JR.newClass("EmailServerConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
EmailServerConfigurationData.jcell_NAME <- NULL
EmailServerConfigurationData.jcell_SERVER <- NULL
EmailServerConfigurationData.jcell_ACCOUNT <- NULL
EmailServerConfigurationData.jcell_PASSWORD <- NULL
EmailServerConfigurationData.jclinitDone <- FALSE
EmailServerConfigurationData.jclinit <- function() {
    if (!EmailServerConfigurationData.jclinitDone) {
        EmailServerConfigurationData.jclinitDone <<- TRUE
        EmailServerConfigurationData.jcell_NAME <<- "EMAIL_SERVER_CONFIGURATION_NAME"
        EmailServerConfigurationData.jcell_SERVER <<- "EMAIL_SERVER_CONFIGURATION_SERVER"
        EmailServerConfigurationData.jcell_ACCOUNT <<- "EMAIL_SERVER_CONFIGURATION_ACCOUNT"
        EmailServerConfigurationData.jcell_PASSWORD <<- "EMAIL_SERVER_CONFIGURATION_PASSWORD"
    }
    invisible(NULL)
}
EmailServerConfigurationData.jstatic_NAME <- function() { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_NAME }
EmailServerConfigurationData.jsetstatic_NAME <- function(jvalue) { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_NAME <<- jvalue; invisible(jvalue) }
EmailServerConfigurationData.jstatic_SERVER <- function() { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_SERVER }
EmailServerConfigurationData.jsetstatic_SERVER <- function(jvalue) { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_SERVER <<- jvalue; invisible(jvalue) }
EmailServerConfigurationData.jstatic_ACCOUNT <- function() { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_ACCOUNT }
EmailServerConfigurationData.jsetstatic_ACCOUNT <- function(jvalue) { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_ACCOUNT <<- jvalue; invisible(jvalue) }
EmailServerConfigurationData.jstatic_PASSWORD <- function() { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_PASSWORD }
EmailServerConfigurationData.jsetstatic_PASSWORD <- function(jvalue) { EmailServerConfigurationData.jclinit(); EmailServerConfigurationData.jcell_PASSWORD <<- jvalue; invisible(jvalue) }

EmailServerConfigurationData.jfields <- function(this) {
    invisible(NULL)
}

EmailServerConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmailServerConfigurationData.jfields(this)
    invisible(this)
}
EmailServerConfigurationData.jnew_0 <- function() { this <- JR.newObject(EmailServerConfigurationData.jclass); EmailServerConfigurationData.jinit_0(this); this }



