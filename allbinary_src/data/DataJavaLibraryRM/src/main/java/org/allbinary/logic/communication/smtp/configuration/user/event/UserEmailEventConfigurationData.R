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
# package org.allbinary.logic.communication.smtp.configuration.user.event

UserEmailEventConfigurationData.jclass <- JR.newClass("UserEmailEventConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
UserEmailEventConfigurationData.jcell_NAME <- NULL
UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH <- NULL
UserEmailEventConfigurationData.jclinitDone <- FALSE
UserEmailEventConfigurationData.jclinit <- function() {
    if (!UserEmailEventConfigurationData.jclinitDone) {
        UserEmailEventConfigurationData.jclinitDone <<- TRUE
        UserEmailEventConfigurationData.jcell_NAME <<- "EMAIL_EVENT_CONFIGURATION_NAME"
        UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH <<- "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"
    }
    invisible(NULL)
}
UserEmailEventConfigurationData.jstatic_NAME <- function() { UserEmailEventConfigurationData.jclinit(); UserEmailEventConfigurationData.jcell_NAME }
UserEmailEventConfigurationData.jsetstatic_NAME <- function(jvalue) { UserEmailEventConfigurationData.jclinit(); UserEmailEventConfigurationData.jcell_NAME <<- jvalue; invisible(jvalue) }
UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH <- function() { UserEmailEventConfigurationData.jclinit(); UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH }
UserEmailEventConfigurationData.jsetstatic_LISTENER_CLASSPATH <- function(jvalue) { UserEmailEventConfigurationData.jclinit(); UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH <<- jvalue; invisible(jvalue) }

UserEmailEventConfigurationData.jfields <- function(this) {
    invisible(NULL)
}

UserEmailEventConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventConfigurationData.jfields(this)
    invisible(this)
}
UserEmailEventConfigurationData.jnew_0 <- function() { this <- JR.newObject(UserEmailEventConfigurationData.jclass); UserEmailEventConfigurationData.jinit_0(this); this }



