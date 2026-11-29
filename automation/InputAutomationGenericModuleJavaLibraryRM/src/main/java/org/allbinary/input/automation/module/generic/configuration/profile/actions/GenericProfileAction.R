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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

GenericProfileAction.jclass <- JR.newClass("GenericProfileAction", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, name = NULL, genericProfileActionScript = NULL, genericProfileActionJPanel = NULL), FALSE)
GenericProfileAction.jclinitDone <- FALSE
GenericProfileAction.jclinit <- function() {
    if (!GenericProfileAction.jclinitDone) {
        GenericProfileAction.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericProfileAction.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfileAction.jinit_2 <- function(this, genericProfileActionJPanel, node) {
    JObject.jinit_0(this)
    GenericProfileAction.jfields(this)
        actionNameNode <- DomSearchHelper.jm_getNode_2(GenericProfileActionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNameNode)) {
            this$name <- DomNodeHelper.jm_getTextNodeValue_1(actionNameNode)
        } else {
            JR.throw(Exception.jnew_1("Profile Action Name Node Null"))
        }
        JR.send(this, "jm_setGenericProfileActionScript_1", GenericProfileActionScript.jnew_2(this$genericProfileActionJPanel, node))
    invisible(this)
}
GenericProfileAction.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GenericProfileAction.jclass); GenericProfileAction.jinit_2(this, jp1, jp2); this }

GenericProfileAction.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    GenericProfileAction.jfields(this)
        this$name <- name
        JR.send(this, "jm_setGenericProfileActionScript_1", GenericProfileActionScript.jnew_1(this$genericProfileActionJPanel))
    invisible(this)
}
GenericProfileAction.jnew_1 <- function(jp1) { this <- JR.newObject(GenericProfileAction.jclass); GenericProfileAction.jinit_1(this, jp1); this }

GenericProfileAction.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GenericProfileAction.jclass, "jm_getName_0", GenericProfileAction.jvm_getName_0)

GenericProfileAction.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GenericProfileAction.jclass, "jm_setName_1", GenericProfileAction.jvm_setName_1)

GenericProfileAction.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", GenericProfileActionData.jstatic_NAME(), this$name)
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(GenericProfileAction.jclass, "jm_toHashMap_0", GenericProfileAction.jvm_toHashMap_0)

GenericProfileAction.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNodeWithValueNodes_3(document, GenericProfileActionData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0"))
        JR.send(node, "jm_appendChild_1", JR.send(JR.send(this, "jm_getGenericProfileActionScript_0"), "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(GenericProfileAction.jclass, "jm_toXmlNode_1", GenericProfileAction.jvm_toXmlNode_1)

GenericProfileAction.jvm_getGenericProfileActionScript_0 <- function(this) {
        return(this$genericProfileActionScript)
}
JR.defineMethod(GenericProfileAction.jclass, "jm_getGenericProfileActionScript_0", GenericProfileAction.jvm_getGenericProfileActionScript_0)

GenericProfileAction.jvm_setGenericProfileActionScript_1 <- function(this, genericProfileActionScript) {
        this$genericProfileActionScript <- genericProfileActionScript
}
JR.defineMethod(GenericProfileAction.jclass, "jm_setGenericProfileActionScript_1", GenericProfileAction.jvm_setGenericProfileActionScript_1)



