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
# package org.allbinary.data.tree.dom

ModDomHelper.jclass <- JR.newClass("ModDomHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
ModDomHelper.jclinitDone <- FALSE
ModDomHelper.jclinit <- function() {
    if (!ModDomHelper.jclinitDone) {
        ModDomHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ModDomHelper.jfields <- function(this) {
    invisible(NULL)
}

ModDomHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ModDomHelper.jfields(this)
    invisible(this)
}
ModDomHelper.jnew_0 <- function() { this <- JR.newObject(ModDomHelper.jclass); ModDomHelper.jinit_0(this); this }

ModDomHelper.jm_createTextNode_3 <- function(document, name, text) {
        newValueNode <- JR.send(document, "jm_createElement_1", name)
        newValueTextNode <- JR.send(document, "jm_createTextNode_1", text)
        JR.send(newValueNode, "jm_appendChild_1", newValueTextNode)
        return(newValueNode)
}

ModDomHelper.jm_createValueNode_2 <- function(document, text) {
        return(ModDomHelper.jm_createTextNode_3(document, DomData.jstatic_VALUE(), text))
}

ModDomHelper.jm_createNameNode_2 <- function(document, text) {
        return(ModDomHelper.jm_createTextNode_3(document, DomData.jstatic_NAME(), text))
}

ModDomHelper.jm_createIndexNode_2 <- function(document, index) {
        return(ModDomHelper.jm_createTextNode_3(document, DomData.jstatic_INDEX(), JR.toString(index)))
}

ModDomHelper.jm_createNameValueNodes_4 <- function(jp1, jp2, jp3, jp4) {
}

ModDomHelper.jm_createNameValueNodes_3 <- function(jp1, jp2, jp3) {
}

ModDomHelper.jm_createNameValueIndexNodes_4 <- function(jp1, jp2, jp3, jp4) {
}

ModDomHelper.jm_createNodeWithValueNodes_3 <- function(jp1, jp2, jp3) {
}



