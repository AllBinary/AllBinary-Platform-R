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
# package org.allbinary.input.automation.module.configuration

InputAutomationModuleConfiguration.jclass <- JR.newClass("InputAutomationModuleConfiguration", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, className = NULL, name = NULL, inputAutomationModuleInterface = NULL), FALSE)
InputAutomationModuleConfiguration.jclinitDone <- FALSE
InputAutomationModuleConfiguration.jclinit <- function() {
    if (!InputAutomationModuleConfiguration.jclinitDone) {
        InputAutomationModuleConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationModuleConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModuleConfiguration.jfields(this)
    invisible(this)
}
InputAutomationModuleConfiguration.jnew_0 <- function() { this <- JR.newObject(InputAutomationModuleConfiguration.jclass); InputAutomationModuleConfiguration.jinit_0(this); this }

InputAutomationModuleConfiguration.jinit_2 <- function(this, abeClientInformation, node) {
    JObject.jinit_0(this)
    InputAutomationModuleConfiguration.jfields(this)
        JR.send(this, "jm_init_2", abeClientInformation, node)
    invisible(this)
}
InputAutomationModuleConfiguration.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InputAutomationModuleConfiguration.jclass); InputAutomationModuleConfiguration.jinit_2(this, jp1, jp2); this }

InputAutomationModuleConfiguration.jinit_3 <- function(this, abeClientInformation, name, className) {
    JObject.jinit_0(this)
    InputAutomationModuleConfiguration.jfields(this)
        JR.send(this, "jm_setName_1", name)
        JR.send(this, "jm_setClassName_1", className)
        JR.send(this, "jm_init_1", abeClientInformation)
    invisible(this)
}
InputAutomationModuleConfiguration.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(InputAutomationModuleConfiguration.jclass); InputAutomationModuleConfiguration.jinit_3(this, jp1, jp2, jp3); this }

InputAutomationModuleConfiguration.jinit_1 <- function(this, inputAutomationModuleInterface) {
    JObject.jinit_0(this)
    InputAutomationModuleConfiguration.jfields(this)
        JR.send(this, "jm_setInputAutomationModuleInterface_1", inputAutomationModuleInterface)
        JR.send(this, "jm_setClassName_1", JR.className(this$inputAutomationModuleInterface))
    invisible(this)
}
InputAutomationModuleConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationModuleConfiguration.jclass); InputAutomationModuleConfiguration.jinit_1(this, jp1); this }

InputAutomationModuleConfiguration.jvm_init_2 <- function(this, abeClientInformation, node) {
        nodeList <- JR.send(node, "jm_getChildNodes_0")
        if (!is.null(nodeList)) {
            classNameNode <- DomSearchHelper.jm_getNode_2(DynamicObjectData.jstatic_NAME(), nodeList)
            if (!is.null(classNameNode)) {
                JR.send(this, "jm_setClassName_1", DomNodeHelper.jm_getTextNodeValue_1(classNameNode))
                JR.send(this, "jm_init_1", abeClientInformation)
            } else {
                JR.send(this$logUtil, "jm_putF_3", "Class Node Null", this, JR.get(this$commonStrings, "INIT"))
            }
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(InputAutomationData.jstatic_NAME()), " Node Has No Children"), this, "Contructor")
        }
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_init_2", InputAutomationModuleConfiguration.jvm_init_2)

InputAutomationModuleConfiguration.jvm_init_1 <- function(this, abeClientInformation) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Name: ", JR.str(JR.send(this, "jm_getName_0"))), this, JR.get(this$commonStrings, "INIT"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("ClassName: ", JR.str(this$className)), this, JR.get(this$commonStrings, "INIT"))
            JR.send(this, "jm_setInputAutomationModuleInterface_1", JR.send(JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_0"), "jm_getInstance_2", abeClientInformation, JR.send(this, "jm_getClassName_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_init_1", InputAutomationModuleConfiguration.jvm_init_1)

InputAutomationModuleConfiguration.jvm_toDomNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", InputAutomationModuleData.jstatic_NAME())
        classNameNode <- ModDomHelper.jm_createTextNode_3(document, DynamicObjectData.jstatic_NAME(), JR.send(this, "jm_getClassName_0"))
        JR.send(node, "jm_appendChild_1", classNameNode)
        return(node)
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_toDomNode_1", InputAutomationModuleConfiguration.jvm_toDomNode_1)

InputAutomationModuleConfiguration.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_getName_0", InputAutomationModuleConfiguration.jvm_getName_0)

InputAutomationModuleConfiguration.jvm_setName_1 <- function(this, name) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Name: ", JR.str(name)), this, "setName")
        this$name <- name
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_setName_1", InputAutomationModuleConfiguration.jvm_setName_1)

InputAutomationModuleConfiguration.jvm_getClassName_0 <- function(this) {
        return(this$className)
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_getClassName_0", InputAutomationModuleConfiguration.jvm_getClassName_0)

InputAutomationModuleConfiguration.jvm_setClassName_1 <- function(this, className) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("ClassName : ", JR.str(className)), this, "setClassName")
        this$className <- className
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_setClassName_1", InputAutomationModuleConfiguration.jvm_setClassName_1)

InputAutomationModuleConfiguration.jvm_getInputAutomationModuleInterface_0 <- function(this) {
        return(this$inputAutomationModuleInterface)
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_getInputAutomationModuleInterface_0", InputAutomationModuleConfiguration.jvm_getInputAutomationModuleInterface_0)

InputAutomationModuleConfiguration.jvm_setInputAutomationModuleInterface_1 <- function(this, inputAutomationModuleInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("InputAutomationModuleFactoryInterface : ", JR.str(inputAutomationModuleInterface)), this, "setInputAutomationModuleInterface")
        this$inputAutomationModuleInterface <- inputAutomationModuleInterface
        JR.send(this, "jm_setName_1", JR.send(this$inputAutomationModuleInterface, "jm_getName_0"))
}
JR.defineMethod(InputAutomationModuleConfiguration.jclass, "jm_setInputAutomationModuleInterface_1", InputAutomationModuleConfiguration.jvm_setInputAutomationModuleInterface_1)



