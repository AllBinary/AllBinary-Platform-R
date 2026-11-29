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

DomSearchHelper.jclass <- JR.newClass("DomSearchHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
DomSearchHelper.jclinitDone <- FALSE
DomSearchHelper.jclinit <- function() {
    if (!DomSearchHelper.jclinitDone) {
        DomSearchHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DomSearchHelper.jfields <- function(this) {
    invisible(NULL)
}

DomSearchHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomSearchHelper.jfields(this)
    invisible(this)
}
DomSearchHelper.jnew_0 <- function() { this <- JR.newObject(DomSearchHelper.jclass); DomSearchHelper.jinit_0(this); this }

DomSearchHelper.jm_getNodeNoThrow_2 <- function(nodeName, nodeList) {
        numberOfNodes <- JR.send(nodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < numberOfNodes) {
            node <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(node, "jm_getNodeName_0"), "jm_compareTo_1", nodeName) == 0) {
                return(node)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(NULL)
}

DomSearchHelper.jm_getNode_2 <- function(nodeName, nodeList) {
        node <- DomSearchHelper.jm_getNodeNoThrow_2(nodeName, nodeList)
        if (!is.null(node)) {
            return(node)
        } else {
            JR.throw(Exception.jnew_1(JR.concat(JR.str(nodeName), " Node Not Found in search")))
        }
}

DomSearchHelper.jm_getChildNodeList_2 <- function(nodeName, nodeList) {
        node <- DomSearchHelper.jm_getNode_2(nodeName, nodeList)
        return(JR.send(node, "jm_getChildNodes_0"))
}

DomSearchHelper.jm_getAllNodes_2 <- function(nodeName, nodeList) {
        vector <- DomSearchHelper.jm_getAllNodesNoThrow_2(nodeName, nodeList)
        if (is.null(vector)) {
            JR.throw(Exception.jnew_1(JR.concat(JR.str(nodeName), " Node Not Found in search")))
        } else {
            return(vector)
        }
}

DomSearchHelper.jm_getAllNodesNoThrow_2 <- function(nodeName, nodeList) {
        nodeVector <- BasicArrayListD.jnew_0()
        numberOfNodes <- JR.send(nodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < numberOfNodes) {
            node <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(node, "jm_getNodeName_0"), "jm_compareTo_1", nodeName) == 0) {
                JR.send(nodeVector, "jm_add_1", node)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(nodeVector)
}



