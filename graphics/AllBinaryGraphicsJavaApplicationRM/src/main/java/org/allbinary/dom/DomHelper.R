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
# package org.allbinary.dom

DomHelper.jclass <- JR.newClass("DomHelper", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
DomHelper.jcell_instance <- NULL
DomHelper.jclinitDone <- FALSE
DomHelper.jclinit <- function() {
    if (!DomHelper.jclinitDone) {
        DomHelper.jclinitDone <<- TRUE
        DomHelper.jcell_instance <<- DomHelper.jnew_0()
    }
    invisible(NULL)
}
DomHelper.jstatic_instance <- function() { DomHelper.jclinit(); DomHelper.jcell_instance }
DomHelper.jsetstatic_instance <- function(jvalue) { DomHelper.jclinit(); DomHelper.jcell_instance <<- jvalue; invisible(jvalue) }

DomHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

DomHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomHelper.jfields(this)
    invisible(this)
}
DomHelper.jnew_0 <- function() { this <- JR.newObject(DomHelper.jclass); DomHelper.jinit_0(this); this }

DomHelper.jm_getInstance_0 <- function() {
        return(DomHelper.jstatic_instance())
}

DomHelper.jvm_createDocument_0 <- function(this) {
        jcaught1 <- tryCatch({
            factory <- DocumentBuilderFactory.jm_newInstance_0()
            builder <- JR.send(factory, "jm_newDocumentBuilder_0")
            document <- JR.send(builder, "jm_newDocument_0")
            return(document)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DomHelper.jclass, "jm_createDocument_0", DomHelper.jvm_createDocument_0)

DomHelper.jvm_createDocument_1 <- function(this, xmlFile) {
        jcaught1 <- tryCatch({
            factory <- DocumentBuilderFactory.jm_newInstance_0()
            builder <- JR.send(factory, "jm_newDocumentBuilder_0")
            document <- JR.send(builder, "jm_parse_1", xmlFile)
            return(document)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DomHelper.jclass, "jm_createDocument_1", DomHelper.jvm_createDocument_1)

DomHelper.jvm_toString_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            domSource <- DOMSource.jnew_1(document)
            byteArrayOutputStream <- ByteArrayOutputStream.jnew_0()
            streamResult <- StreamResult.jnew_1(byteArrayOutputStream)
            copyTransformerFactory <- TransformerFactory.jm_newInstance_0()
            copyTransformer <- JR.send(copyTransformerFactory, "jm_newTransformer_0")
            JR.send(copyTransformer, "jm_transform_2", domSource, streamResult)
            return(JR.toString(byteArrayOutputStream))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DomHelper.jclass, "jm_toString_1", DomHelper.jvm_toString_1)

DomHelper.jvm_save_2 <- function(this, file, document) {
        jcaught1 <- tryCatch({
            copyTransformerFactory <- TransformerFactory.jm_newInstance_0()
            copyTransformer <- JR.send(copyTransformerFactory, "jm_newTransformer_0")
            domSource <- DOMSource.jnew_1(document)
            JR.send(file, "jm_createNewFile_0")
            streamResult <- StreamResult.jnew_1(file)
            JR.send(copyTransformer, "jm_transform_2", domSource, streamResult)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DomHelper.jclass, "jm_save_2", DomHelper.jvm_save_2)

DomHelper.jvm_getChildNodeList_2 <- function(this, nodeName, nodeList) {
        numberOfNodes <- JR.send(nodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < numberOfNodes) {
            node <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(node, "jm_getNodeName_0"), "jm_compareTo_1", nodeName) == 0) {
                return(JR.send(node, "jm_getChildNodes_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.concat(JR.str(nodeName), " Node Not Found")))
}
JR.defineMethod(DomHelper.jclass, "jm_getChildNodeList_2", DomHelper.jvm_getChildNodeList_2)

DomHelper.jvm_getChildrenWithoutTextNodes_2 <- function(this, nodeName, nodeList) {
        list <- BasicArrayListD.jnew_0()
        childNodeList <- JR.send(this, "jm_getChildNodeList_2", nodeName, nodeList)
        numberOfChildren <- JR.send(childNodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < numberOfChildren) {
            node <- JR.send(childNodeList, "jm_item_1", index)
            if (!JR.same(JR.send(node, "jm_getNodeType_0"), Node.jstatic_TEXT_NODE())) {
                JR.send(list, "jm_add_1", node)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(list)
}
JR.defineMethod(DomHelper.jclass, "jm_getChildrenWithoutTextNodes_2", DomHelper.jvm_getChildrenWithoutTextNodes_2)

DomHelper.jvm_getWithoutTextNodes_1 <- function(this, nodeList) {
        list <- BasicArrayListD.jnew_0()
        numberOfChildren <- JR.send(nodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < numberOfChildren) {
            node <- JR.send(nodeList, "jm_item_1", index)
            if (!JR.same(JR.send(node, "jm_getNodeType_0"), Node.jstatic_TEXT_NODE())) {
                JR.send(list, "jm_add_1", node)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(list)
}
JR.defineMethod(DomHelper.jclass, "jm_getWithoutTextNodes_1", DomHelper.jvm_getWithoutTextNodes_1)

DomHelper.jvm_searchNodeList_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(DomHelper.jclass, "jm_searchNodeList_2", DomHelper.jvm_searchNodeList_2)



