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
# package org.allbinary.input.automation.module.generic.configuration.profile

GenericProfiles.jclass <- JR.newClass("GenericProfiles", function() JObject.jclass, function() list(DomNodeInterface.jclass, DomDocumentMappingInterface.jclass),
    list(logUtil = NULL, hashMap = NULL, profilesDefaultListModelHelper = NULL, fileName = NULL), FALSE)
GenericProfiles.jcell_DEFAULT_PROFILES_PATH <- NULL
GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH <- NULL
GenericProfiles.jcell_DEFAULT_FILE <- NULL
GenericProfiles.jclinitDone <- FALSE
GenericProfiles.jclinit <- function() {
    if (!GenericProfiles.jclinitDone) {
        GenericProfiles.jclinitDone <<- TRUE
        GenericProfiles.jcell_DEFAULT_PROFILES_PATH <<- "./modules/configs/profiles/"
        GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH <<- JR.concat(JR.str(GenericProfiles.jstatic_DEFAULT_PROFILES_PATH()), "actions/")
        GenericProfiles.jcell_DEFAULT_FILE <<- JR.concat(JR.str(GenericProfiles.jstatic_DEFAULT_PROFILES_PATH()), "profiles.xml")
    }
    invisible(NULL)
}
GenericProfiles.jstatic_DEFAULT_PROFILES_PATH <- function() { GenericProfiles.jclinit(); GenericProfiles.jcell_DEFAULT_PROFILES_PATH }
GenericProfiles.jsetstatic_DEFAULT_PROFILES_PATH <- function(jvalue) { GenericProfiles.jclinit(); GenericProfiles.jcell_DEFAULT_PROFILES_PATH <<- jvalue; invisible(jvalue) }
GenericProfiles.jstatic_DEFAULT_PROFILE_ACTIONS_PATH <- function() { GenericProfiles.jclinit(); GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH }
GenericProfiles.jsetstatic_DEFAULT_PROFILE_ACTIONS_PATH <- function(jvalue) { GenericProfiles.jclinit(); GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH <<- jvalue; invisible(jvalue) }
GenericProfiles.jstatic_DEFAULT_FILE <- function() { GenericProfiles.jclinit(); GenericProfiles.jcell_DEFAULT_FILE }
GenericProfiles.jsetstatic_DEFAULT_FILE <- function(jvalue) { GenericProfiles.jclinit(); GenericProfiles.jcell_DEFAULT_FILE <<- jvalue; invisible(jvalue) }

GenericProfiles.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfiles.jinit_1 <- function(this, fileName) {
    JObject.jinit_0(this)
    GenericProfiles.jfields(this)
        this$fileName <- fileName
        this$profilesDefaultListModelHelper <- DefaultListModelHelper.jnew_0()
        this$hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        if (JR.send(File.jnew_1(fileName), "jm_isFile_0")) {
            bytes <- JR.newArray(0, 100000)
            idFile <- FileInputStream.jnew_1(fileName)
            length <- JR.send(idFile, "jm_read_1", bytes)
            data <- JR.newString(bytes)
            endIndex <- JR.lastIndexOf(data, utf8ToInt(">"))
            document <- DomDocumentHelper.jm_create_1(JR.substring(data, 0, JR.i32(endIndex + 1)))
            nodeList <- JR.send(document, "jm_getElementsByTagName_1", GenericProfilesData.jstatic_NAME())
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Profiles Specified: ", JR.str(JR.send(nodeList, "jm_getLength_0"))), this, "Contructor")
            if (!is.null(nodeList)) {
                JR.send(this, "jm_initProfiles_1", JR.send(nodeList, "jm_item_1", 0))
            } else {
                JR.throw(Exception.jnew_1(JR.concat(JR.str(GenericProfileActionData.jstatic_NAME()), " Name Node Node Children")))
            }
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Loaded: ", JR.str(JR.send(this$hashMap, "jm_size_0")))), " Configuration Profile Actions"), this, "Contructor")
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No Generic Profile: ", JR.str(fileName)), this, "Contructor")
        }
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_initDefaultModelList_0")
    invisible(this)
}
GenericProfiles.jnew_1 <- function(jp1) { this <- JR.newObject(GenericProfiles.jclass); GenericProfiles.jinit_1(this, jp1); this }

GenericProfiles.jvm_initProfiles_1 <- function(this, node) {
        nodeList <- JR.send(node, "jm_getChildNodes_0")
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            profileNameNode <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(profileNameNode, "jm_getNodeName_0"), "jm_compareTo_1", GenericProfileData.jstatic_NAME()) == 0) {
                genericProfile <- GenericProfile.jnew_1(profileNameNode)
                JR.send(this$hashMap, "jm_put_2", JR.send(genericProfile, "jm_getName_0"), genericProfile)
                JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_add_1", JR.send(genericProfile, "jm_getName_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GenericProfiles.jclass, "jm_initProfiles_1", GenericProfiles.jvm_initProfiles_1)

GenericProfiles.jvm_getDefaultListModelHelper_0 <- function(this) {
        return(this$profilesDefaultListModelHelper)
}
JR.defineMethod(GenericProfiles.jclass, "jm_getDefaultListModelHelper_0", GenericProfiles.jvm_getDefaultListModelHelper_0)

GenericProfiles.jvm_get_1 <- function(this, name) {
        genericProfile <- JR.send(this$hashMap, "jm_get_1", name)
        if (is.null(genericProfile)) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("No Generic Profile Named: ", JR.str(name))), " availability was: ")), JR.str(this$hashMap)), this, JR.get(commonStrings, "GET"))
        }
        return(genericProfile)
}
JR.defineMethod(GenericProfiles.jclass, "jm_get_1", GenericProfiles.jvm_get_1)

GenericProfiles.jvm_add_1 <- function(this, name) {
        JR.send(this$hashMap, "jm_put_2", name, GenericProfile.jnew_1(name))
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_add_1", name)
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_initDefaultModelList_0")
        JR.send(this, "jm_save_0")
}
JR.defineMethod(GenericProfiles.jclass, "jm_add_1", GenericProfiles.jvm_add_1)

GenericProfiles.jvm_remove_1 <- function(this, name) {
        JR.send(this$hashMap, "jm_remove_1", name)
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_remove_1", name)
        JR.send(JR.send(this, "jm_getDefaultListModelHelper_0"), "jm_initDefaultModelList_0")
        JR.send(this, "jm_save_0")
}
JR.defineMethod(GenericProfiles.jclass, "jm_remove_1", GenericProfiles.jvm_remove_1)

GenericProfiles.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfilesData.jstatic_NAME())
        set <- JR.send(this$hashMap, "jm_keySet_0")
        nameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(nameArray)
        {
            index <- 0
            while (index < size) {
            genericProfile <- JR.send(this$hashMap, "jm_get_1", JR.aget(nameArray, index))
            JR.send(node, "jm_appendChild_1", JR.send(genericProfile, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(GenericProfiles.jclass, "jm_toXmlNode_1", GenericProfiles.jvm_toXmlNode_1)

GenericProfiles.jvm_toXmlDoc_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        node <- JR.send(this, "jm_toXmlNode_1", document)
        JR.send(document, "jm_appendChild_1", node)
        return(document)
}
JR.defineMethod(GenericProfiles.jclass, "jm_toXmlDoc_0", GenericProfiles.jvm_toXmlDoc_0)

GenericProfiles.jvm_save_0 <- function(this) {
        idFile <- FileOutputStream.jnew_1(this$fileName)
        idOutData <- DataOutputStream.jnew_1(idFile)
        documentString <- XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_toXmlDoc_0"))
        JR.send(idOutData, "jm_writeBytes_1", documentString)
}
JR.defineMethod(GenericProfiles.jclass, "jm_save_0", GenericProfiles.jvm_save_0)



