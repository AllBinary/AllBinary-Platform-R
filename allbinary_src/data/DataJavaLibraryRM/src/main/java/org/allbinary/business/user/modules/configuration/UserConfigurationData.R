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
# package org.allbinary.business.user.modules.configuration

UserConfigurationData.jclass <- JR.newClass("UserConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
UserConfigurationData.jcell_NAME <- NULL
UserConfigurationData.jcell_UNCRYPTED_EXTENSION <- NULL
UserConfigurationData.jcell_ENCRYPTED_EXTENSION <- NULL
UserConfigurationData.jclinitDone <- FALSE
UserConfigurationData.jclinit <- function() {
    if (!UserConfigurationData.jclinitDone) {
        UserConfigurationData.jclinitDone <<- TRUE
        UserConfigurationData.jcell_NAME <<- "USER_CONFIGURATION_NAME"
        UserConfigurationData.jcell_UNCRYPTED_EXTENSION <<- JR.get(CommonDataFileStrings.jm_getInstance_0(), "UNCRYPTED_EXTENSION")
        UserConfigurationData.jcell_ENCRYPTED_EXTENSION <<- JR.get(CommonDataFileStrings.jm_getInstance_0(), "ENCRYPTED_EXTENSION")
    }
    invisible(NULL)
}
UserConfigurationData.jstatic_NAME <- function() { UserConfigurationData.jclinit(); UserConfigurationData.jcell_NAME }
UserConfigurationData.jsetstatic_NAME <- function(jvalue) { UserConfigurationData.jclinit(); UserConfigurationData.jcell_NAME <<- jvalue; invisible(jvalue) }
UserConfigurationData.jstatic_UNCRYPTED_EXTENSION <- function() { UserConfigurationData.jclinit(); UserConfigurationData.jcell_UNCRYPTED_EXTENSION }
UserConfigurationData.jsetstatic_UNCRYPTED_EXTENSION <- function(jvalue) { UserConfigurationData.jclinit(); UserConfigurationData.jcell_UNCRYPTED_EXTENSION <<- jvalue; invisible(jvalue) }
UserConfigurationData.jstatic_ENCRYPTED_EXTENSION <- function() { UserConfigurationData.jclinit(); UserConfigurationData.jcell_ENCRYPTED_EXTENSION }
UserConfigurationData.jsetstatic_ENCRYPTED_EXTENSION <- function(jvalue) { UserConfigurationData.jclinit(); UserConfigurationData.jcell_ENCRYPTED_EXTENSION <<- jvalue; invisible(jvalue) }

UserConfigurationData.jfields <- function(this) {
    invisible(NULL)
}

UserConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserConfigurationData.jfields(this)
    invisible(this)
}
UserConfigurationData.jnew_0 <- function() { this <- JR.newObject(UserConfigurationData.jclass); UserConfigurationData.jinit_0(this); this }



