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

BasicProfileActionScriptProcessorNode.jclass <- JR.newClass("BasicProfileActionScriptProcessorNode", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicProfileActionScriptProcessorNode.jclinitDone <- FALSE
BasicProfileActionScriptProcessorNode.jclinit <- function() {
    if (!BasicProfileActionScriptProcessorNode.jclinitDone) {
        BasicProfileActionScriptProcessorNode.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptProcessorNode.jfields <- function(this) {
    invisible(NULL)
}

BasicProfileActionScriptProcessorNode.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    BasicProfileActionScriptProcessorNode.jfields(this)
        actionNode <- DomSearchHelper.jm_getNode_2(GenericProfileActionScriptProcessorData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
    invisible(this)
}
BasicProfileActionScriptProcessorNode.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptProcessorNode.jclass); BasicProfileActionScriptProcessorNode.jinit_1(this, jp1); this }

BasicProfileActionScriptProcessorNode.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicProfileActionScriptProcessorNode.jfields(this)
    invisible(this)
}
BasicProfileActionScriptProcessorNode.jnew_0 <- function() { this <- JR.newObject(BasicProfileActionScriptProcessorNode.jclass); BasicProfileActionScriptProcessorNode.jinit_0(this); this }

BasicProfileActionScriptProcessorNode.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionScriptProcessorData.jstatic_NAME())
        return(node)
}
JR.defineMethod(BasicProfileActionScriptProcessorNode.jclass, "jm_toXmlNode_1", BasicProfileActionScriptProcessorNode.jvm_toXmlNode_1)



