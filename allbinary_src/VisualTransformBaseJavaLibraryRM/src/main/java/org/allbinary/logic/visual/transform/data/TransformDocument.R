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
# package org.allbinary.logic.visual.transform.data

TransformDocument.jclass <- JR.newClass("TransformDocument", function() JObject.jclass, function() list(TransformDocumentInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, baseNode = NULL, document = NULL), FALSE)
TransformDocument.jclinitDone <- FALSE
TransformDocument.jclinit <- function() {
    if (!TransformDocument.jclinitDone) {
        TransformDocument.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformDocument.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformDocument.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformDocument.jfields(this)
        jcaught1 <- tryCatch({
            this$document <- DomDocumentHelper.jm_create_0()
            allbinaryNode <- JR.send(this$document, "jm_createElement_1", "allbinary")
            this$baseNode <- allbinaryNode
            JR.send(this$document, "jm_appendChild_1", this$baseNode)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_log_0"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
TransformDocument.jnew_0 <- function() { this <- JR.newObject(TransformDocument.jclass); TransformDocument.jinit_0(this); this }

TransformDocument.jvm_getBaseNode_0 <- function(this) {
        return(this$baseNode)
}
JR.defineMethod(TransformDocument.jclass, "jm_getBaseNode_0", TransformDocument.jvm_getBaseNode_0)

TransformDocument.jvm_getDoc_0 <- function(this) {
        return(this$document)
}
JR.defineMethod(TransformDocument.jclass, "jm_getDoc_0", TransformDocument.jvm_getDoc_0)

TransformDocument.jvm_log_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        if (!is.null(this$baseNode)) {
            JR.send(stringBuffer, "jm_append_1", "BaseNode: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this$baseNode, "jm_getNodeName_0"))
        } else {
            JR.send(stringBuffer, "jm_append_1", "Log-Error: BaseNode is Null")
        }
        JR.send(stringBuffer, "jm_append_1", "\nDocument: ")
        JR.send(stringBuffer, "jm_append_1", XmlDocumentHelper.jm_toString_1(this$document))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformDocument.jclass, "jm_log_0", TransformDocument.jvm_log_0)



