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

TransformHttpRequestDocument.jclass <- JR.newClass("TransformHttpRequestDocument", function() JObject.jclass, function() list(TransformDocumentInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, baseNode = NULL, document = NULL), FALSE)
TransformHttpRequestDocument.jcell_language <- NULL
TransformHttpRequestDocument.jcell_local <- NULL
TransformHttpRequestDocument.jclinitDone <- FALSE
TransformHttpRequestDocument.jclinit <- function() {
    if (!TransformHttpRequestDocument.jclinitDone) {
        TransformHttpRequestDocument.jclinitDone <<- TRUE
        TransformHttpRequestDocument.jcell_language <<- "en"
        TransformHttpRequestDocument.jcell_local <<- "US"
    }
    invisible(NULL)
}
TransformHttpRequestDocument.jstatic_language <- function() { TransformHttpRequestDocument.jclinit(); TransformHttpRequestDocument.jcell_language }
TransformHttpRequestDocument.jsetstatic_language <- function(jvalue) { TransformHttpRequestDocument.jclinit(); TransformHttpRequestDocument.jcell_language <<- jvalue; invisible(jvalue) }
TransformHttpRequestDocument.jstatic_local <- function() { TransformHttpRequestDocument.jclinit(); TransformHttpRequestDocument.jcell_local }
TransformHttpRequestDocument.jsetstatic_local <- function(jvalue) { TransformHttpRequestDocument.jclinit(); TransformHttpRequestDocument.jcell_local <<- jvalue; invisible(jvalue) }

TransformHttpRequestDocument.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformHttpRequestDocument.jinit_2 <- function(this, pageContext, weblisketSession) {
    JObject.jinit_0(this)
    TransformHttpRequestDocument.jfields(this)
        jcaught1 <- tryCatch({
            contentType <- JR.send(AcceptableResponseGenerator.jm_getInstance_0(), "jm_get_1", JR.send(pageContext, "jm_getRequest_0"))
            this$document <- DomDocumentHelper.jm_create_0()
            contentTypeNode <- JR.send(this$document, "jm_createElement_1", contentType)
            languageTypeNode <- JR.send(this$document, "jm_createElement_1", TransformHttpRequestDocument.jstatic_language())
            localTypeNode <- JR.send(this$document, "jm_createElement_1", TransformHttpRequestDocument.jstatic_local())
            this$baseNode <- localTypeNode
            JR.send(languageTypeNode, "jm_appendChild_1", localTypeNode)
            JR.send(contentTypeNode, "jm_appendChild_1", languageTypeNode)
            JR.send(this$document, "jm_appendChild_1", contentTypeNode)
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
TransformHttpRequestDocument.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformHttpRequestDocument.jclass); TransformHttpRequestDocument.jinit_2(this, jp1, jp2); this }

TransformHttpRequestDocument.jinit_1 <- function(this, searchRequest) {
    JObject.jinit_0(this)
    TransformHttpRequestDocument.jfields(this)
        jcaught1 <- tryCatch({
            contentType <- JR.send(searchRequest, "jm_getContentType_0")
            this$document <- DomDocumentHelper.jm_create_0()
            contentTypeNode <- JR.send(this$document, "jm_createElement_1", contentType)
            languageTypeNode <- JR.send(this$document, "jm_createElement_1", TransformHttpRequestDocument.jstatic_language())
            localTypeNode <- JR.send(this$document, "jm_createElement_1", TransformHttpRequestDocument.jstatic_local())
            this$baseNode <- localTypeNode
            JR.send(languageTypeNode, "jm_appendChild_1", localTypeNode)
            JR.send(contentTypeNode, "jm_appendChild_1", languageTypeNode)
            JR.send(this$document, "jm_appendChild_1", contentTypeNode)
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
TransformHttpRequestDocument.jnew_1 <- function(jp1) { this <- JR.newObject(TransformHttpRequestDocument.jclass); TransformHttpRequestDocument.jinit_1(this, jp1); this }

TransformHttpRequestDocument.jvm_getBaseNode_0 <- function(this) {
        return(this$baseNode)
}
JR.defineMethod(TransformHttpRequestDocument.jclass, "jm_getBaseNode_0", TransformHttpRequestDocument.jvm_getBaseNode_0)

TransformHttpRequestDocument.jvm_getDoc_0 <- function(this) {
        return(this$document)
}
JR.defineMethod(TransformHttpRequestDocument.jclass, "jm_getDoc_0", TransformHttpRequestDocument.jvm_getDoc_0)

TransformHttpRequestDocument.jvm_log_0 <- function(this) {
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
JR.defineMethod(TransformHttpRequestDocument.jclass, "jm_log_0", TransformHttpRequestDocument.jvm_log_0)



