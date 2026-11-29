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

DomNodeHelper.jclass <- JR.newClass("DomNodeHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
DomNodeHelper.jclinitDone <- FALSE
DomNodeHelper.jclinit <- function() {
    if (!DomNodeHelper.jclinitDone) {
        DomNodeHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DomNodeHelper.jfields <- function(this) {
    invisible(NULL)
}

DomNodeHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomNodeHelper.jfields(this)
    invisible(this)
}
DomNodeHelper.jnew_0 <- function() { this <- JR.newObject(DomNodeHelper.jclass); DomNodeHelper.jinit_0(this); this }

DomNodeHelper.jm_getFirstChildElement_1 <- function(parentNode) {
        node <- JR.send(parentNode, "jm_getFirstChild_0")
        if (!is.null(node) && !JR.same(JR.send(node, "jm_getNodeType_0"), Node.jstatic_ELEMENT_NODE())) {
            nodeList <- JR.send(parentNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                node <- JR.send(nodeList, "jm_item_1", index)
                if (JR.same(JR.send(node, "jm_getNodeType_0"), 1)) {
                    break
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(node)
}

DomNodeHelper.jm_getTextNodeValue_1 <- function(node) {
        nodeTextNode <- JR.send(node, "jm_getFirstChild_0")
        if (!is.null(nodeTextNode)) {
            return(JR.send(nodeTextNode, "jm_getNodeValue_0"))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}

DomNodeHelper.jm_getTextNodeValue_2 <- function(nodeName, nodeList) {
        node <- DomSearchHelper.jm_getNode_2(nodeName, nodeList)
        return(DomNodeHelper.jm_getTextNodeValue_1(node))
}

DomNodeHelper.jm_getTextNodesValue_1 <- function(node) {
        stringBuffer <- StringMaker.jnew_0()
        nodeList <- JR.send(node, "jm_getChildNodes_0")
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            nodeTextNode <- JR.send(nodeList, "jm_item_1", index)
            if (JR.same(JR.send(nodeTextNode, "jm_getNodeType_0"), Node.jstatic_TEXT_NODE())) {
                if (!is.null(nodeTextNode)) {
                    JR.send(stringBuffer, "jm_append_1", JR.send(nodeTextNode, "jm_getNodeValue_0"))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}



