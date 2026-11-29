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

UserConfigurationInterfaceFactory.jclass <- JR.newClass("UserConfigurationInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
UserConfigurationInterfaceFactory.jcell_configurationName <- NULL
UserConfigurationInterfaceFactory.jclinitDone <- FALSE
UserConfigurationInterfaceFactory.jclinit <- function() {
    if (!UserConfigurationInterfaceFactory.jclinitDone) {
        UserConfigurationInterfaceFactory.jclinitDone <<- TRUE
        UserConfigurationInterfaceFactory.jcell_configurationName <<- "DefaultUserConfiguration"
    }
    invisible(NULL)
}
UserConfigurationInterfaceFactory.jstatic_configurationName <- function() { UserConfigurationInterfaceFactory.jclinit(); UserConfigurationInterfaceFactory.jcell_configurationName }
UserConfigurationInterfaceFactory.jsetstatic_configurationName <- function(jvalue) { UserConfigurationInterfaceFactory.jclinit(); UserConfigurationInterfaceFactory.jcell_configurationName <<- jvalue; invisible(jvalue) }

UserConfigurationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

UserConfigurationInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserConfigurationInterfaceFactory.jfields(this)
    invisible(this)
}
UserConfigurationInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(UserConfigurationInterfaceFactory.jclass); UserConfigurationInterfaceFactory.jinit_0(this); this }

UserConfigurationInterfaceFactory.jm_getInstance_1 <- function(jp1) {
}

UserConfigurationInterfaceFactory.jm_getInstance_0 <- function() {
        return(UserConfiguration.jnew_0())
}



