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

UserEmailEventsConfigurationData.jclass <- JR.newClass("UserEmailEventsConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
UserEmailEventsConfigurationData.jcell_NAME <- NULL
UserEmailEventsConfigurationData.jclinitDone <- FALSE
UserEmailEventsConfigurationData.jclinit <- function() {
    if (!UserEmailEventsConfigurationData.jclinitDone) {
        UserEmailEventsConfigurationData.jclinitDone <<- TRUE
        UserEmailEventsConfigurationData.jcell_NAME <<- "EMAIL_EVENTS_CONFIGURATION_NAME"
    }
    invisible(NULL)
}
UserEmailEventsConfigurationData.jstatic_NAME <- function() { UserEmailEventsConfigurationData.jclinit(); UserEmailEventsConfigurationData.jcell_NAME }
UserEmailEventsConfigurationData.jsetstatic_NAME <- function(jvalue) { UserEmailEventsConfigurationData.jclinit(); UserEmailEventsConfigurationData.jcell_NAME <<- jvalue; invisible(jvalue) }

UserEmailEventsConfigurationData.jfields <- function(this) {
    invisible(NULL)
}

UserEmailEventsConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventsConfigurationData.jfields(this)
    invisible(this)
}
UserEmailEventsConfigurationData.jnew_0 <- function() { this <- JR.newObject(UserEmailEventsConfigurationData.jclass); UserEmailEventsConfigurationData.jinit_0(this); this }



