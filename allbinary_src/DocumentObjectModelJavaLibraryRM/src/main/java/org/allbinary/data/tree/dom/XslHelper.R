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

#import org.allbinary.data.tree.dom.document.DomDocumentHelper;
XslHelper.jclass <- JR.newClass("XslHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
XslHelper.jcell_instance <- NULL
XslHelper.jclinitDone <- FALSE
XslHelper.jclinit <- function() {
    if (!XslHelper.jclinitDone) {
        XslHelper.jclinitDone <<- TRUE
        XslHelper.jcell_instance <<- XslHelper.jnew_0()
    }
    invisible(NULL)
}
XslHelper.jstatic_instance <- function() { XslHelper.jclinit(); XslHelper.jcell_instance }
XslHelper.jsetstatic_instance <- function(jvalue) { XslHelper.jclinit(); XslHelper.jcell_instance <<- jvalue; invisible(jvalue) }

XslHelper.jfields <- function(this) {
    invisible(NULL)
}

XslHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XslHelper.jfields(this)
    invisible(this)
}
XslHelper.jnew_0 <- function() { this <- JR.newObject(XslHelper.jclass); XslHelper.jinit_0(this); this }

XslHelper.jm_getInstance_0 <- function() {
        return(XslHelper.jstatic_instance())
}

XslHelper.jvm_translate_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(XslHelper.jclass, "jm_translate_3", XslHelper.jvm_translate_3)

XslHelper.jvm_translate_4 <- function(this, resolver, xsltStreamSource, xmlStreamSource, streamResult) {
        jcaught1 <- tryCatch({
            tFactory <- TransformerFactory.jm_newInstance_0()
            JR.send(tFactory, "jm_setURIResolver_1", resolver)
            transformer <- JR.send(tFactory, "jm_newTransformer_1", xsltStreamSource)
            JR.send(transformer, "jm_transform_2", xmlStreamSource, streamResult)
            return(JR.send(streamResult, "jm_getOutputStream_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(XslHelper.jclass, "jm_translate_4", XslHelper.jvm_translate_4)

XslHelper.jvm_translateTemplate_2 <- function(this, templates, xmlStreamSource) {
        jcaught1 <- tryCatch({
            outputStream <- ByteArrayOutputStream.jnew_0()
            streamResult <- StreamResult.jnew_1(outputStream)
            JR.send(JR.send(templates, "jm_newTransformer_0"), "jm_transform_2", xmlStreamSource, streamResult)
            return(JR.toString(JR.send(streamResult, "jm_getOutputStream_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(XslHelper.jclass, "jm_translateTemplate_2", XslHelper.jvm_translateTemplate_2)

XslHelper.jvm_translate_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(XslHelper.jclass, "jm_translate_2", XslHelper.jvm_translate_2)

XslHelper.jvm_export_3 <- function(this, outputFile, xsltFilePath, xmlDocument) {
        jcaught1 <- tryCatch({
            JR.send(outputFile, "jm_createNewFile_0")
            JR.send(this, "jm_translate_3", StreamSource.jnew_1(xsltFilePath), StreamSource.jnew_1(StringBufferInputStream.jnew_1(XmlDocumentHelper.jm_toString_1(xmlDocument))), StreamResult.jnew_1(outputFile))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(XslHelper.jclass, "jm_export_3", XslHelper.jvm_export_3)



