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
# package org.allbinary.input.automation.actions.script.condition.processors.input

BasicProfileActionScriptInputNode.jclass <- JR.newClass("BasicProfileActionScriptInputNode", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicProfileActionScriptInputNode.jclinitDone <- FALSE
BasicProfileActionScriptInputNode.jclinit <- function() {
    if (!BasicProfileActionScriptInputNode.jclinitDone) {
        BasicProfileActionScriptInputNode.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptInputNode.jfields <- function(this) {
    invisible(NULL)
}

BasicProfileActionScriptInputNode.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    BasicProfileActionScriptInputNode.jfields(this)
        actionNode <- DomSearchHelper.jm_getNode_2(GenericProfileActionScriptInputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
    invisible(this)
}
BasicProfileActionScriptInputNode.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptInputNode.jclass); BasicProfileActionScriptInputNode.jinit_1(this, jp1); this }

BasicProfileActionScriptInputNode.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicProfileActionScriptInputNode.jfields(this)
    invisible(this)
}
BasicProfileActionScriptInputNode.jnew_0 <- function() { this <- JR.newObject(BasicProfileActionScriptInputNode.jclass); BasicProfileActionScriptInputNode.jinit_0(this); this }

BasicProfileActionScriptInputNode.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionScriptInputData.jstatic_NAME())
        return(node)
}
JR.defineMethod(BasicProfileActionScriptInputNode.jclass, "jm_toXmlNode_1", BasicProfileActionScriptInputNode.jvm_toXmlNode_1)



