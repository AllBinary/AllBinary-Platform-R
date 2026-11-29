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

UserEmailEventListenerFactory.jclass <- JR.newClass("UserEmailEventListenerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
UserEmailEventListenerFactory.jclinitDone <- FALSE
UserEmailEventListenerFactory.jclinit <- function() {
    if (!UserEmailEventListenerFactory.jclinitDone) {
        UserEmailEventListenerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventListenerFactory.jfields <- function(this) {
    invisible(NULL)
}

UserEmailEventListenerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventListenerFactory.jfields(this)
    invisible(this)
}
UserEmailEventListenerFactory.jnew_0 <- function() { this <- JR.newObject(UserEmailEventListenerFactory.jclass); UserEmailEventListenerFactory.jinit_0(this); this }

UserEmailEventListenerFactory.jm_getInstance_3 <- function(abeClientInformation, userEmailEventConfigurationInterface, userInterface) {
        params <- JR.newArray(NULL, 1)
        classes <- JR.newArray(NULL, 1)
        JR.aset(classes, 0, "UserInterface")
        JR.aset(params, 0, userInterface)
        return(JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, JR.send(userEmailEventConfigurationInterface, "jm_getEventListenerClassPath_0"), classes, params))
}



