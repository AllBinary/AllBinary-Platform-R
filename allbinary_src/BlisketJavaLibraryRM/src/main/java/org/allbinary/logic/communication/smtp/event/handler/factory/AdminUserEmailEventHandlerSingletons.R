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

AdminUserEmailEventHandlerSingletons.jclass <- JR.newClass("AdminUserEmailEventHandlerSingletons", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, userEmailEventHandlerHashMap = NULL), FALSE)
AdminUserEmailEventHandlerSingletons.jcell_instance <- NULL
AdminUserEmailEventHandlerSingletons.jclinitDone <- FALSE
AdminUserEmailEventHandlerSingletons.jclinit <- function() {
    if (!AdminUserEmailEventHandlerSingletons.jclinitDone) {
        AdminUserEmailEventHandlerSingletons.jclinitDone <<- TRUE
        AdminUserEmailEventHandlerSingletons.jcell_instance <<- AdminUserEmailEventHandlerSingletons.jnew_0()
    }
    invisible(NULL)
}
AdminUserEmailEventHandlerSingletons.jstatic_instance <- function() { AdminUserEmailEventHandlerSingletons.jclinit(); AdminUserEmailEventHandlerSingletons.jcell_instance }
AdminUserEmailEventHandlerSingletons.jsetstatic_instance <- function(jvalue) { AdminUserEmailEventHandlerSingletons.jclinit(); AdminUserEmailEventHandlerSingletons.jcell_instance <<- jvalue; invisible(jvalue) }

AdminUserEmailEventHandlerSingletons.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$userEmailEventHandlerHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(NULL)
}

AdminUserEmailEventHandlerSingletons.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminUserEmailEventHandlerSingletons.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
AdminUserEmailEventHandlerSingletons.jnew_0 <- function() { this <- JR.newObject(AdminUserEmailEventHandlerSingletons.jclass); AdminUserEmailEventHandlerSingletons.jinit_0(this); this }

AdminUserEmailEventHandlerSingletons.jm_getInstance_0 <- function() {
        return(AdminUserEmailEventHandlerSingletons.jstatic_instance())
}

AdminUserEmailEventHandlerSingletons.jvm_getInstance_2 <- function(this, abeClientInformation, userEmailEventNameData) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "GET_INSTANCE"))
        }
        userEmailEventHandler <- JR.send(this$userEmailEventHandlerHashMap, "jm_get_1", userEmailEventNameData)
        if (is.null(userEmailEventHandler)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Creating New Named UserEmailEventHandler", this, JR.get(this$commonStrings, "GET_INSTANCE"))
            }
            userVector <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getAdministrators_0")
            newUserEmailEventHandler <- JR.send(EmailEventHandlerUtil.jm_getInstance_0(), "jm_getEventHandler_3", abeClientInformation, userEmailEventNameData, userVector)
            JR.send(this$userEmailEventHandlerHashMap, "jm_put_2", userEmailEventNameData, newUserEmailEventHandler)
            return(newUserEmailEventHandler)
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Returning existing UserEmailEventHandler", this, JR.get(this$commonStrings, "GET_INSTANCE"))
            }
            return(userEmailEventHandler)
        }
}
JR.defineMethod(AdminUserEmailEventHandlerSingletons.jclass, "jm_getInstance_2", AdminUserEmailEventHandlerSingletons.jvm_getInstance_2)



