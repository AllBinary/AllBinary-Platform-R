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
# package org.allbinary.logic.communication.log.config

LogConfig.jclass <- JR.newClass("LogConfig", function() JObject.jclass, function() list(),
    list(isEnabled = FALSE, name = NULL, description = NULL, path = NULL, fileName = NULL), FALSE)
LogConfig.jclinitDone <- FALSE
LogConfig.jclinit <- function() {
    if (!LogConfig.jclinitDone) {
        LogConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogConfig.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LogConfig.jinit_4 <- function(this, aName, aDescription, aPath, aFileName) {
    JObject.jinit_0(this)
    LogConfig.jfields(this)
        this$isEnabled <- FALSE
        this$name <- aName
        this$description <- aDescription
        this$path <- aPath
        this$fileName <- aFileName
    invisible(this)
}
LogConfig.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(LogConfig.jclass); LogConfig.jinit_4(this, jp1, jp2, jp3, jp4); this }

LogConfig.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    LogConfig.jfields(this)
        enabledValueNode <- DomSearchHelper.jm_getNode_2(JR.get(EntryData.jm_getInstance_0(), "ENABLE"), JR.send(node, "jm_getChildNodes_0"))
        isEnabledString <- DomNodeHelper.jm_getTextNodeValue_1(enabledValueNode)
        this$isEnabled <- JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", isEnabledString)
        logConfigData <- LogConfigData.jm_getInstance_0()
        nameValueNode <- DomSearchHelper.jm_getNode_2(JR.get(logConfigData, "NAME"), JR.send(node, "jm_getChildNodes_0"))
        this$name <- DomNodeHelper.jm_getTextNodeValue_1(nameValueNode)
        descriptionValueNode <- DomSearchHelper.jm_getNode_2(JR.get(logConfigData, "DESCRIPTION"), JR.send(node, "jm_getChildNodes_0"))
        this$description <- DomNodeHelper.jm_getTextNodeValue_1(descriptionValueNode)
        fileValueNode <- DomSearchHelper.jm_getNode_2(JR.get(logConfigData, "FILE"), JR.send(node, "jm_getChildNodes_0"))
        this$fileName <- DomNodeHelper.jm_getTextNodeValue_1(fileValueNode)
    invisible(this)
}
LogConfig.jnew_1 <- function(jp1) { this <- JR.newObject(LogConfig.jclass); LogConfig.jinit_1(this, jp1); this }

LogConfig.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(LogConfig.jclass, "jm_getName_0", LogConfig.jvm_getName_0)

LogConfig.jvm_isEnabled_0 <- function(this) {
        return(this$isEnabled)
}
JR.defineMethod(LogConfig.jclass, "jm_isEnabled_0", LogConfig.jvm_isEnabled_0)

LogConfig.jvm_enable_0 <- function(this) {
        this$isEnabled <- TRUE
}
JR.defineMethod(LogConfig.jclass, "jm_enable_0", LogConfig.jvm_enable_0)

LogConfig.jvm_disable_0 <- function(this) {
        this$isEnabled <- FALSE
}
JR.defineMethod(LogConfig.jclass, "jm_disable_0", LogConfig.jvm_disable_0)

LogConfig.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(LogConfig.jclass, "jm_getDescription_0", LogConfig.jvm_getDescription_0)

LogConfig.jvm_getFileName_0 <- function(this) {
        return(this$fileName)
}
JR.defineMethod(LogConfig.jclass, "jm_getFileName_0", LogConfig.jvm_getFileName_0)

LogConfig.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(LogConfig.jclass, "jm_setName_1", LogConfig.jvm_setName_1)

LogConfig.jvm_setDescription_1 <- function(this, value) {
        this$description <- value
}
JR.defineMethod(LogConfig.jclass, "jm_setDescription_1", LogConfig.jvm_setDescription_1)

LogConfig.jvm_setPath_1 <- function(this, value) {
        this$path <- value
}
JR.defineMethod(LogConfig.jclass, "jm_setPath_1", LogConfig.jvm_setPath_1)

LogConfig.jvm_setFileName_1 <- function(this, value) {
        this$fileName <- value
}
JR.defineMethod(LogConfig.jclass, "jm_setFileName_1", LogConfig.jvm_setFileName_1)

LogConfig.jvm_getDoc_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getFileName_0"))
        file <- AbFile.jm_createAbFile_1(JR.toString(stringBuffer))
        document <- DomDocumentHelper.jm_create_1(AbFileLocalInputStream.jnew_1(file))
        return(document)
}
JR.defineMethod(LogConfig.jclass, "jm_getDoc_0", LogConfig.jvm_getDoc_0)

LogConfig.jvm_getTypeVector_0 <- function(this) {
        logKeyVector <- BasicArrayListD.jnew_0()
        document <- JR.send(this, "jm_getDoc_0")
        logConfigTypesNodeList <- JR.send(document, "jm_getElementsByTagName_1", JR.get(LogConfigTypesData.jm_getInstance_0(), "NAME"))
        logConfigTypesNode <- JR.send(logConfigTypesNodeList, "jm_item_1", 0)
        logConfigTypeNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(LogConfigTypeData.jm_getInstance_0(), "NAME"), JR.send(logConfigTypesNode, "jm_getChildNodes_0"))
        size <- JR.send(logConfigTypeNodeVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            node <- JR.send(logConfigTypeNodeVector, "jm_get_1", i)
            logType <- LogConfigTypes.jm_getInstance_1(node)
            JR.send(logKeyVector, "jm_add_1", logType)
                i <- JR.i32(i + 1)
            }
        }
        return(logKeyVector)
}
JR.defineMethod(LogConfig.jclass, "jm_getTypeVector_0", LogConfig.jvm_getTypeVector_0)



