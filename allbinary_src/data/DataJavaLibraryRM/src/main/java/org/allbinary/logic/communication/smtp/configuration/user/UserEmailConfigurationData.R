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
# package org.allbinary.logic.communication.smtp.configuration.user

UserEmailConfigurationData.jclass <- JR.newClass("UserEmailConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
UserEmailConfigurationData.jcell_NAME <- NULL
UserEmailConfigurationData.jclinitDone <- FALSE
UserEmailConfigurationData.jclinit <- function() {
    if (!UserEmailConfigurationData.jclinitDone) {
        UserEmailConfigurationData.jclinitDone <<- TRUE
        UserEmailConfigurationData.jcell_NAME <<- "USER_EMAIL_CONFIGURATION_NAME"
    }
    invisible(NULL)
}
UserEmailConfigurationData.jstatic_NAME <- function() { UserEmailConfigurationData.jclinit(); UserEmailConfigurationData.jcell_NAME }
UserEmailConfigurationData.jsetstatic_NAME <- function(jvalue) { UserEmailConfigurationData.jclinit(); UserEmailConfigurationData.jcell_NAME <<- jvalue; invisible(jvalue) }

UserEmailConfigurationData.jfields <- function(this) {
    invisible(NULL)
}

UserEmailConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailConfigurationData.jfields(this)
    invisible(this)
}
UserEmailConfigurationData.jnew_0 <- function() { this <- JR.newObject(UserEmailConfigurationData.jclass); UserEmailConfigurationData.jinit_0(this); this }



