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

UserEmailEventsConfigurationView.jclass <- JR.newClass("UserEmailEventsConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, userEmailEventsConfigurationInterface = NULL), FALSE)
UserEmailEventsConfigurationView.jclinitDone <- FALSE
UserEmailEventsConfigurationView.jclinit <- function() {
    if (!UserEmailEventsConfigurationView.jclinitDone) {
        UserEmailEventsConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventsConfigurationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventsConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
UserEmailEventsConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventsConfigurationView.jclass); UserEmailEventsConfigurationView.jinit_1(this, jp1); this }

UserEmailEventsConfigurationView.jvm_getUserEmailEventsConfigurationInterface_0 <- function(this) {
        return(this$userEmailEventsConfigurationInterface)
}
JR.defineMethod(UserEmailEventsConfigurationView.jclass, "jm_getUserEmailEventsConfigurationInterface_0", UserEmailEventsConfigurationView.jvm_getUserEmailEventsConfigurationInterface_0)

UserEmailEventsConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        userEmailConfigurationMapping <- UserEmailEventsConfigurationMapping.jnew_1(this$userEmailEventsConfigurationInterface)
        node <- JR.send(document, "jm_createElement_1", UserEmailEventsConfigurationData.jstatic_NAME())
        emailEventHashMap <- JR.send(JR.send(this, "jm_getUserEmailEventsConfigurationInterface_0"), "jm_getEventConfigurationHashMap_0")
        set <- JR.send(emailEventHashMap, "jm_keySet_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Email Events Specified in file: ", JR.str(JR.send(set, "jm_size_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        eventNameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(eventNameArray)
        {
            index <- 0
            while (index < size) {
            eventName <- JR.aget(eventNameArray, index)
            userEmailEventsConfigurationInterface <- JR.send(emailEventHashMap, "jm_get_1", eventName)
            userEmailEventConfigurationView <- UserEmailEventConfigurationView.jnew_1(userEmailEventsConfigurationInterface)
            JR.send(node, "jm_appendChild_1", JR.send(userEmailEventConfigurationView, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(UserEmailEventsConfigurationView.jclass, "jm_toXmlNode_1", UserEmailEventsConfigurationView.jvm_toXmlNode_1)



