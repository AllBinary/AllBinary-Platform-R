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
# package org.allbinary.logic.communication.smtp.event

UserEmailEventListenerInterface.jclass <- JR.newClass("UserEmailEventListenerInterface", function() NULL, function() list(EventListener.jclass),
    list(), TRUE)
UserEmailEventListenerInterface.jclinitDone <- FALSE
UserEmailEventListenerInterface.jclinit <- function() {
    if (!UserEmailEventListenerInterface.jclinitDone) {
        UserEmailEventListenerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(UserEmailEventListenerInterface.jclass, "jm_onEmailSendRequest_1")



