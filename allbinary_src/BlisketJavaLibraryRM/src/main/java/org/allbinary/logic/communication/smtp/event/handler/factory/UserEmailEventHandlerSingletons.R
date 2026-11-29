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
# package org.allbinary.logic.communication.smtp.event.handler.factory

UserEmailEventHandlerSingletons.jclass <- JR.newClass("UserEmailEventHandlerSingletons", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, userEmailEventHandlerHashMap = NULL), FALSE)
UserEmailEventHandlerSingletons.jcell_instance <- NULL
UserEmailEventHandlerSingletons.jclinitDone <- FALSE
UserEmailEventHandlerSingletons.jclinit <- function() {
    if (!UserEmailEventHandlerSingletons.jclinitDone) {
        UserEmailEventHandlerSingletons.jclinitDone <<- TRUE
        UserEmailEventHandlerSingletons.jcell_instance <<- UserEmailEventHandlerSingletons.jnew_0()
    }
    invisible(NULL)
}
UserEmailEventHandlerSingletons.jstatic_instance <- function() { UserEmailEventHandlerSingletons.jclinit(); UserEmailEventHandlerSingletons.jcell_instance }
UserEmailEventHandlerSingletons.jsetstatic_instance <- function(jvalue) { UserEmailEventHandlerSingletons.jclinit(); UserEmailEventHandlerSingletons.jcell_instance <<- jvalue; invisible(jvalue) }

UserEmailEventHandlerSingletons.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$userEmailEventHandlerHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(NULL)
}

UserEmailEventHandlerSingletons.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventHandlerSingletons.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
UserEmailEventHandlerSingletons.jnew_0 <- function() { this <- JR.newObject(UserEmailEventHandlerSingletons.jclass); UserEmailEventHandlerSingletons.jinit_0(this); this }

UserEmailEventHandlerSingletons.jm_getInstance_0 <- function() {
        return(UserEmailEventHandlerSingletons.jstatic_instance())
}

UserEmailEventHandlerSingletons.jvm_getInstance_3 <- function(this, abeClientInformation, userEmailEventNameData, userInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "GET_INSTANCE"))
        }
        userEmailEventHandler <- JR.send(this$userEmailEventHandlerHashMap, "jm_get_1", userEmailEventNameData)
        if (is.null(userEmailEventHandler)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Creating New Named UserEmailEventHandler", this, JR.get(this$commonStrings, "GET_INSTANCE"))
            }
            newUserEmailEventHandler <- UserEmailEventHandler.jnew_0()
            vector <- EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface)
            JR.send(newUserEmailEventHandler, "jm_addListener_1", vector)
            JR.send(newUserEmailEventHandler, "jm_addListener_1", LogUserEmailEventListenerModule.jnew_0())
            JR.send(this$userEmailEventHandlerHashMap, "jm_put_2", userEmailEventNameData, newUserEmailEventHandler)
            return(newUserEmailEventHandler)
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Returning existing UserEmailEventHandler", this, JR.get(this$commonStrings, "GET_INSTANCE"))
            }
            return(userEmailEventHandler)
        }
}
JR.defineMethod(UserEmailEventHandlerSingletons.jclass, "jm_getInstance_3", UserEmailEventHandlerSingletons.jvm_getInstance_3)



