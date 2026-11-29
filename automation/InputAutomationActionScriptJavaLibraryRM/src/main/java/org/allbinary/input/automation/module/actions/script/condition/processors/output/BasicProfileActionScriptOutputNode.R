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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

BasicProfileActionScriptOutputNode.jclass <- JR.newClass("BasicProfileActionScriptOutputNode", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicProfileActionScriptOutputNode.jclinitDone <- FALSE
BasicProfileActionScriptOutputNode.jclinit <- function() {
    if (!BasicProfileActionScriptOutputNode.jclinitDone) {
        BasicProfileActionScriptOutputNode.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptOutputNode.jfields <- function(this) {
    invisible(NULL)
}

BasicProfileActionScriptOutputNode.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    BasicProfileActionScriptOutputNode.jfields(this)
        actionNode <- DomSearchHelper.jm_getNode_2(GenericProfileActionScriptOutputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
    invisible(this)
}
BasicProfileActionScriptOutputNode.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptOutputNode.jclass); BasicProfileActionScriptOutputNode.jinit_1(this, jp1); this }

BasicProfileActionScriptOutputNode.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicProfileActionScriptOutputNode.jfields(this)
    invisible(this)
}
BasicProfileActionScriptOutputNode.jnew_0 <- function() { this <- JR.newObject(BasicProfileActionScriptOutputNode.jclass); BasicProfileActionScriptOutputNode.jinit_0(this); this }

BasicProfileActionScriptOutputNode.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionScriptOutputData.jstatic_NAME())
        return(node)
}
JR.defineMethod(BasicProfileActionScriptOutputNode.jclass, "jm_toXmlNode_1", BasicProfileActionScriptOutputNode.jvm_toXmlNode_1)



