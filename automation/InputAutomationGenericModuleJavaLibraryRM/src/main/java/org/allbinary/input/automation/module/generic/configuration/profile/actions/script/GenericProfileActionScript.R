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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

GenericProfileActionScript.jclass <- JR.newClass("GenericProfileActionScript", function() DefaultMutableTreeNode.jclass, function() list(ProfileActionScriptNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, genericProfileActionJPanel = NULL, profileActionConditionInterfaceVector = NULL), FALSE)
GenericProfileActionScript.jcell_NAME <- NULL
GenericProfileActionScript.jclinitDone <- FALSE
GenericProfileActionScript.jclinit <- function() {
    if (!GenericProfileActionScript.jclinitDone) {
        GenericProfileActionScript.jclinitDone <<- TRUE
        GenericProfileActionScript.jcell_NAME <<- "Root"
    }
    invisible(NULL)
}
GenericProfileActionScript.jstatic_NAME <- function() { GenericProfileActionScript.jclinit(); GenericProfileActionScript.jcell_NAME }
GenericProfileActionScript.jsetstatic_NAME <- function(jvalue) { GenericProfileActionScript.jclinit(); GenericProfileActionScript.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfileActionScript.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfileActionScript.jinit_2 <- function(this, genericProfileActionJPanel, node) {
        DefaultMutableTreeNode.jinit_1(this, GenericProfileActionScript.jstatic_NAME())
        GenericProfileActionScript.jfields(this)
        this$genericProfileActionJPanel <- genericProfileActionJPanel
        JR.send(this, "jm_setProfileActionConditionInterfaceVector_1", BasicArrayListD.jnew_0())
        actionScriptNode <- DomSearchHelper.jm_getNode_2(GenericProfileActionData.jstatic_SCRIPT(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionScriptNode)) {
            nodeList <- JR.send(actionScriptNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                actionConditionNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.same(JR.send(actionConditionNode, "jm_getNodeType_0"), Node.jstatic_ELEMENT_NODE())) {
                    JR.send(this, "jm_addCondition_1", ProfileActionScriptConditionFactory.jm_getInstance_1(actionConditionNode))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.throw(Exception.jnew_1("Profile Action Script Node Null"))
        }
    invisible(this)
}
GenericProfileActionScript.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GenericProfileActionScript.jclass); GenericProfileActionScript.jinit_2(this, jp1, jp2); this }

GenericProfileActionScript.jinit_1 <- function(this, genericProfileActionJPanel) {
    DefaultMutableTreeNode.jinit_0(this)
    GenericProfileActionScript.jfields(this)
        this$genericProfileActionJPanel <- genericProfileActionJPanel
        JR.send(this, "jm_setProfileActionConditionInterfaceVector_1", BasicArrayListD.jnew_0())
    invisible(this)
}
GenericProfileActionScript.jnew_1 <- function(jp1) { this <- JR.newObject(GenericProfileActionScript.jclass); GenericProfileActionScript.jinit_1(this, jp1); this }

GenericProfileActionScript.jvm_addCondition_1 <- function(this, profileActionScriptNodeInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "addCondition")
        JR.send(JR.send(this, "jm_getProfileActionConditionInterfaceVector_0"), "jm_add_1", profileActionScriptNodeInterface)
        JR.send(this, "jm_add_1", profileActionScriptNodeInterface)
}
JR.defineMethod(GenericProfileActionScript.jclass, "jm_addCondition_1", GenericProfileActionScript.jvm_addCondition_1)

GenericProfileActionScript.jvm_removeCondition_1 <- function(this, profileActionScriptNodeInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "removeCondition")
        JR.send(JR.send(this, "jm_getProfileActionConditionInterfaceVector_0"), "jm_remove_1", profileActionScriptNodeInterface)
        JR.send(this, "jm_remove_1", profileActionScriptNodeInterface)
}
JR.defineMethod(GenericProfileActionScript.jclass, "jm_removeCondition_1", GenericProfileActionScript.jvm_removeCondition_1)

GenericProfileActionScript.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(GenericProfileActionScript.jclass, "jm_toHashMap_0", GenericProfileActionScript.jvm_toHashMap_0)

GenericProfileActionScript.jvm_getProfileActionConditionInterfaceVector_0 <- function(this) {
        return(this$profileActionConditionInterfaceVector)
}
JR.defineMethod(GenericProfileActionScript.jclass, "jm_getProfileActionConditionInterfaceVector_0", GenericProfileActionScript.jvm_getProfileActionConditionInterfaceVector_0)

GenericProfileActionScript.jvm_setProfileActionConditionInterfaceVector_1 <- function(this, profileActionConditionInterfaceVector) {
        this$profileActionConditionInterfaceVector <- profileActionConditionInterfaceVector
}
JR.defineMethod(GenericProfileActionScript.jclass, "jm_setProfileActionConditionInterfaceVector_1", GenericProfileActionScript.jvm_setProfileActionConditionInterfaceVector_1)

GenericProfileActionScript.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionData.jstatic_SCRIPT())
        vector <- JR.send(this, "jm_getProfileActionConditionInterfaceVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            profileActionConditionInterface <- JR.send(vector, "jm_get_1", index)
            JR.send(node, "jm_appendChild_1", JR.send(profileActionConditionInterface, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(GenericProfileActionScript.jclass, "jm_toXmlNode_1", GenericProfileActionScript.jvm_toXmlNode_1)



