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

GenericProfileActions.jclass <- JR.newClass("GenericProfileActions", function() JObject.jclass, function() list(DomNodeInterface.jclass, DomDocumentMappingInterface.jclass),
    list(logUtil = NULL, commonFileStrings = NULL, name = NULL, genericProfileActionsJPanel = NULL, actionsDefaultListModelHelper = NULL, hashMap = NULL), FALSE)
GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH <- NULL
GenericProfileActions.jclinitDone <- FALSE
GenericProfileActions.jclinit <- function() {
    if (!GenericProfileActions.jclinitDone) {
        GenericProfileActions.jclinitDone <<- TRUE
        GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH <<- JR.concat(JR.str(GenericProfiles.jstatic_DEFAULT_PROFILES_PATH()), "actions/")
    }
    invisible(NULL)
}
GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH <- function() { GenericProfileActions.jclinit(); GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH }
GenericProfileActions.jsetstatic_DEFAULT_PROFILE_ACTIONS_PATH <- function(jvalue) { GenericProfileActions.jclinit(); GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH <<- jvalue; invisible(jvalue) }

GenericProfileActions.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonFileStrings <- CommonDataFileStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfileActions.jinit_2 <- function(this, genericProfileActionsJPanel, name) {
    JObject.jinit_0(this)
    GenericProfileActions.jfields(this)
        JR.send(this, "jm_setName_1", name)
        JR.send(this, "jm_init_1", genericProfileActionsJPanel)
        JR.send(this, "jm_load_0")
    invisible(this)
}
GenericProfileActions.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GenericProfileActions.jclass); GenericProfileActions.jinit_2(this, jp1, jp2); this }

GenericProfileActions.jinit_3 <- function(this, jp1, jp2, jp3) {
    invisible(this)
}
GenericProfileActions.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GenericProfileActions.jclass); GenericProfileActions.jinit_3(this, jp1, jp2, jp3); this }

GenericProfileActions.jvm_init_1 <- function(this, genericProfileActionsJPanel) {
        JR.send(this, "jm_setGenericProfileActionsJPanel_1", genericProfileActionsJPanel)
        this$actionsDefaultListModelHelper <- DefaultListModelHelper.jnew_0()
        JR.send(this, "jm_setHashMap_1", HashMap.jnew_0())
}
JR.defineMethod(GenericProfileActions.jclass, "jm_init_1", GenericProfileActions.jvm_init_1)

GenericProfileActions.jvm_save_0 <- function(this) {
        idFile <- FileOutputStream.jnew_1(JR.concat(JR.str(JR.concat(JR.str(GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH()), JR.str(JR.send(this, "jm_getName_0")))), JR.str(JR.get(this$commonFileStrings, "j_XML"))))
        idOutData <- DataOutputStream.jnew_1(idFile)
        JR.send(idOutData, "jm_writeBytes_1", XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_toXmlDoc_0")))
}
JR.defineMethod(GenericProfileActions.jclass, "jm_save_0", GenericProfileActions.jvm_save_0)

GenericProfileActions.jvm_getFile_1 <- function(this, name) {
        fileName <- JR.concat(JR.str(JR.concat(JR.str(GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH()), JR.str(name))), JR.str(JR.get(this$commonFileStrings, "j_XML")))
        return(File.jnew_1(fileName))
}
JR.defineMethod(GenericProfileActions.jclass, "jm_getFile_1", GenericProfileActions.jvm_getFile_1)

GenericProfileActions.jvm_load_0 <- function(this) {
        file <- JR.send(this, "jm_getFile_1", JR.send(this, "jm_getName_0"))
        if (JR.send(file, "jm_isFile_0")) {
            idFile <- FileInputStream.jnew_1(file)
            JR.send(this, "jm_fileInit_1", idFile)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No Profile: ", JR.str(JR.send(file, "jm_getAbsolutePath_0"))), this, "Contructor")
        }
}
JR.defineMethod(GenericProfileActions.jclass, "jm_load_0", GenericProfileActions.jvm_load_0)

GenericProfileActions.jvm_fileInit_1 <- function(this, fileInputStream) {
        bytes <- JR.newArray(0, 100000)
        length <- JR.send(fileInputStream, "jm_read_1", bytes)
        data <- JR.newString(bytes)
        endIndex <- JR.lastIndexOf(data, utf8ToInt(">"))
        document <- DomDocumentHelper.jm_create_1(JR.substring(data, 0, JR.i32(endIndex + 1)))
        nameNodeList <- JR.send(document, "jm_getElementsByTagName_1", GenericProfileActionsData.jstatic_NAME())
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Profiles Specified: ", JR.str(JR.send(nameNodeList, "jm_getLength_0"))), this, "Contructor")
        {
            index <- 0
            while (index < JR.send(nameNodeList, "jm_getLength_0")) {
            node <- JR.send(nameNodeList, "jm_item_1", index)
            nodeList <- JR.send(node, "jm_getChildNodes_0")
            if (!is.null(nodeList)) {
                JR.send(this, "jm_initActions_1", nodeList)
            } else {
                JR.throw(Exception.jnew_1(JR.concat(JR.str(GenericProfileActionData.jstatic_NAME()), " Name Node Node Children")))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Loaded: ", JR.str(JR.send(JR.send(this, "jm_getHashMap_0"), "jm_size_0")))), " Configuration Profile Action(s)"), this, "Contructor")
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_initDefaultModelList_0")
}
JR.defineMethod(GenericProfileActions.jclass, "jm_fileInit_1", GenericProfileActions.jvm_fileInit_1)

GenericProfileActions.jvm_initActions_1 <- function(this, nodeList) {
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            actionNode <- JR.send(nodeList, "jm_item_1", index)
            if (!is.null(actionNode)) {
                genericConfigurationProfileAction <- GenericProfileAction.jnew_2(JR.send(JR.send(this, "jm_getGenericProfileActionsJPanel_0"), "jm_getGenericProfileActionJPanel_0"), actionNode)
                JR.send(JR.send(this, "jm_getHashMap_0"), "jm_put_2", JR.send(genericConfigurationProfileAction, "jm_getName_0"), genericConfigurationProfileAction)
                JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_add_1", JR.send(genericConfigurationProfileAction, "jm_getName_0"))
            } else {
                JR.throw(Exception.jnew_1(JR.concat(JR.str(GenericProfileActionData.jstatic_NAME()), " Node Null")))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GenericProfileActions.jclass, "jm_initActions_1", GenericProfileActions.jvm_initActions_1)

GenericProfileActions.jvm_getDefaultListModelHelper_0 <- function(this) {
        return(this$actionsDefaultListModelHelper)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_getDefaultListModelHelper_0", GenericProfileActions.jvm_getDefaultListModelHelper_0)

GenericProfileActions.jvm_getAction_1 <- function(this, string) {
        return(JR.send(JR.send(this, "jm_getHashMap_0"), "jm_get_1", string))
}
JR.defineMethod(GenericProfileActions.jclass, "jm_getAction_1", GenericProfileActions.jvm_getAction_1)

GenericProfileActions.jvm_add_1 <- function(this, name) {
        genericProfileAction <- GenericProfileAction.jnew_1(name)
        JR.send(JR.send(this, "jm_getHashMap_0"), "jm_put_2", JR.send(genericProfileAction, "jm_getName_0"), genericProfileAction)
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_add_1", JR.send(genericProfileAction, "jm_getName_0"))
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_initDefaultModelList_0")
        JR.send(this, "jm_save_0")
}
JR.defineMethod(GenericProfileActions.jclass, "jm_add_1", GenericProfileActions.jvm_add_1)

GenericProfileActions.jvm_remove_1 <- function(this, name) {
        JR.send(JR.send(this, "jm_getHashMap_0"), "jm_remove_1", name)
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_remove_1", name)
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_initDefaultModelList_0")
        JR.send(this, "jm_save_0")
}
JR.defineMethod(GenericProfileActions.jclass, "jm_remove_1", GenericProfileActions.jvm_remove_1)

GenericProfileActions.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_toHashMap_0", GenericProfileActions.jvm_toHashMap_0)

GenericProfileActions.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionsData.jstatic_NAME())
        set <- JR.send(JR.send(this, "jm_getHashMap_0"), "jm_keySet_0")
        actionNameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(actionNameArray)
        {
            index <- 0
            while (index < size) {
            nextActionName <- JR.aget(actionNameArray, index)
            nextGenericProfileAction <- JR.send(this, "jm_getAction_1", nextActionName)
            JR.send(node, "jm_appendChild_1", JR.send(nextGenericProfileAction, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_toXmlNode_1", GenericProfileActions.jvm_toXmlNode_1)

GenericProfileActions.jvm_toXmlDoc_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        node <- JR.send(this, "jm_toXmlNode_1", document)
        JR.send(document, "jm_appendChild_1", node)
        return(document)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_toXmlDoc_0", GenericProfileActions.jvm_toXmlDoc_0)

GenericProfileActions.jvm_getGenericProfileActionsJPanel_0 <- function(this) {
        return(this$genericProfileActionsJPanel)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_getGenericProfileActionsJPanel_0", GenericProfileActions.jvm_getGenericProfileActionsJPanel_0)

GenericProfileActions.jvm_setGenericProfileActionsJPanel_1 <- function(this, genericProfileActionsJPanel) {
        this$genericProfileActionsJPanel <- genericProfileActionsJPanel
}
JR.defineMethod(GenericProfileActions.jclass, "jm_setGenericProfileActionsJPanel_1", GenericProfileActions.jvm_setGenericProfileActionsJPanel_1)

GenericProfileActions.jvm_getHashMap_0 <- function(this) {
        return(this$hashMap)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_getHashMap_0", GenericProfileActions.jvm_getHashMap_0)

GenericProfileActions.jvm_setHashMap_1 <- function(this, hashMap) {
        this$hashMap <- hashMap
}
JR.defineMethod(GenericProfileActions.jclass, "jm_setHashMap_1", GenericProfileActions.jvm_setHashMap_1)

GenericProfileActions.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GenericProfileActions.jclass, "jm_getName_0", GenericProfileActions.jvm_getName_0)

GenericProfileActions.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GenericProfileActions.jclass, "jm_setName_1", GenericProfileActions.jvm_setName_1)



