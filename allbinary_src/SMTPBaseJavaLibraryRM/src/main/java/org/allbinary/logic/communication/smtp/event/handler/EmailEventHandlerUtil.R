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
# package org.allbinary.logic.communication.smtp.event.handler

EmailEventHandlerUtil.jclass <- JR.newClass("EmailEventHandlerUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
EmailEventHandlerUtil.jcell_instance <- NULL
EmailEventHandlerUtil.jclinitDone <- FALSE
EmailEventHandlerUtil.jclinit <- function() {
    if (!EmailEventHandlerUtil.jclinitDone) {
        EmailEventHandlerUtil.jclinitDone <<- TRUE
        EmailEventHandlerUtil.jcell_instance <<- EmailEventHandlerUtil.jnew_0()
    }
    invisible(NULL)
}
EmailEventHandlerUtil.jstatic_instance <- function() { EmailEventHandlerUtil.jclinit(); EmailEventHandlerUtil.jcell_instance }
EmailEventHandlerUtil.jsetstatic_instance <- function(jvalue) { EmailEventHandlerUtil.jclinit(); EmailEventHandlerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

EmailEventHandlerUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

EmailEventHandlerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmailEventHandlerUtil.jfields(this)
    invisible(this)
}
EmailEventHandlerUtil.jnew_0 <- function() { this <- JR.newObject(EmailEventHandlerUtil.jclass); EmailEventHandlerUtil.jinit_0(this); this }

EmailEventHandlerUtil.jm_getInstance_0 <- function() {
        return(EmailEventHandlerUtil.jstatic_instance())
}

EmailEventHandlerUtil.jvm_getEventHandler_3 <- function(this, abeClientInformation, userEmailEventNameData, userVector) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Returning UserEmailEventHandler for ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(userVector, "jm_size_0"))
            JR.send(stringBuffer, "jm_append_1", " users.")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "getEventHandler")
        }
        userEmailEventHandler <- UserEmailEventHandler.jnew_0()
        JR.send(userEmailEventHandler, "jm_addListener_1", LogUserEmailEventListenerModule.jnew_0())
        size <- JR.send(userVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            userInterface <- JR.send(userVector, "jm_get_1", index)
            vector <- EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface)
            JR.send(userEmailEventHandler, "jm_addListener_1", vector)
                index <- JR.i32(index + 1)
            }
        }
        return(userEmailEventHandler)
}
JR.defineMethod(EmailEventHandlerUtil.jclass, "jm_getEventHandler_3", EmailEventHandlerUtil.jvm_getEventHandler_3)

EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3 <- function(abeClientInformation, userEmailEventNameData, userInterface) {
        userConfigurationInterface <- JR.send(userInterface, "jm_getUserConfigurationInterface_0")
        userEmailConfigurationInterface <- JR.send(userConfigurationInterface, "jm_getUserEmailConfigurationInterface_0")
        userEmailEventsConfigurationInterface <- JR.send(userEmailConfigurationInterface, "jm_getUserEmailEventsConfigurationInterface_0")
        userEmailEventListenerInterface <- JR.send(userEmailEventsConfigurationInterface, "jm_getEventListener_3", abeClientInformation, userEmailEventNameData, userInterface)
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", userEmailEventListenerInterface)
        return(vector)
}



