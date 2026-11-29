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
# package org.allbinary.input.automation.actions.script.condition.processors

BasicProfileActionScriptProcessor.jclass <- JR.newClass("BasicProfileActionScriptProcessor", function() ProfileActionScriptItem.jclass, function() list(ProfileActionScriptProcessorInterface.jclass),
    list(), FALSE)
BasicProfileActionScriptProcessor.jclinitDone <- FALSE
BasicProfileActionScriptProcessor.jclinit <- function() {
    if (!BasicProfileActionScriptProcessor.jclinitDone) {
        BasicProfileActionScriptProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptProcessor.jfields <- function(this) {
    invisible(NULL)
}

BasicProfileActionScriptProcessor.jinit_2 <- function(this, label, node) {
        ProfileActionScriptItem.jinit_2(this, label, node)
        BasicProfileActionScriptProcessor.jfields(this)
    invisible(this)
}
BasicProfileActionScriptProcessor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicProfileActionScriptProcessor.jclass); BasicProfileActionScriptProcessor.jinit_2(this, jp1, jp2); this }

BasicProfileActionScriptProcessor.jinit_1 <- function(this, label) {
        ProfileActionScriptItem.jinit_1(this, label)
        BasicProfileActionScriptProcessor.jfields(this)
    invisible(this)
}
BasicProfileActionScriptProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptProcessor.jclass); BasicProfileActionScriptProcessor.jinit_1(this, jp1); this }

BasicProfileActionScriptProcessor.jvm_actionPerformed_1 <- function(this, actionEvent) {
        JR.sendSuper(BasicProfileActionScriptProcessor.jclass, this, "jm_actionPerformed_1", actionEvent)
        if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_DELETE()) == 0) {
            if (JR.instanceOf(JR.send(this, "jm_getParent_0"), ProfileActionScriptConditionInterface.jclass)) {
                profileActionScriptConditionInterface <- JR.send(this, "jm_getParent_0")
                JR.send(profileActionScriptConditionInterface, "jm_removeProcessor_1", this)
                JR.send(JR.send(JTreeInterfaceFactory.jm_getInstance_0(), "jm_getJTreeInterface_0"), "jm_updateJTree_0")
            }
        }
}
JR.defineMethod(BasicProfileActionScriptProcessor.jclass, "jm_actionPerformed_1", BasicProfileActionScriptProcessor.jvm_actionPerformed_1)

BasicProfileActionScriptProcessor.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionScriptProcessorData.jstatic_NAME())
        return(node)
}
JR.defineMethod(BasicProfileActionScriptProcessor.jclass, "jm_toXmlNode_1", BasicProfileActionScriptProcessor.jvm_toXmlNode_1)



