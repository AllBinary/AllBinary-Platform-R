# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.data.tree.dom.document

XmlDocumentHelper.jclass <- JR.newClass("XmlDocumentHelper", function() JObject.jclass, function() list(),
    list(logUtil = NULL, INDENT_NUMBER = NULL, indent = 0, ignoreDeclaration = FALSE), FALSE)
XmlDocumentHelper.jcell_instance <- NULL
XmlDocumentHelper.jclinitDone <- FALSE
XmlDocumentHelper.jclinit <- function() {
    if (!XmlDocumentHelper.jclinitDone) {
        XmlDocumentHelper.jclinitDone <<- TRUE
        XmlDocumentHelper.jcell_instance <<- XmlDocumentHelper.jnew_0()
    }
    invisible(NULL)
}
XmlDocumentHelper.jstatic_instance <- function() { XmlDocumentHelper.jclinit(); XmlDocumentHelper.jcell_instance }
XmlDocumentHelper.jsetstatic_instance <- function(jvalue) { XmlDocumentHelper.jclinit(); XmlDocumentHelper.jcell_instance <<- jvalue; invisible(jvalue) }

XmlDocumentHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$INDENT_NUMBER <- "indent-number"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

XmlDocumentHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XmlDocumentHelper.jfields(this)
        JR.send(this, "jm_init_2", 4, TRUE)
    invisible(this)
}
XmlDocumentHelper.jnew_0 <- function() { this <- JR.newObject(XmlDocumentHelper.jclass); XmlDocumentHelper.jinit_0(this); this }

XmlDocumentHelper.jm_getInstance_0 <- function() {
        return(XmlDocumentHelper.jstatic_instance())
}

XmlDocumentHelper.jvm_init_2 <- function(this, indent, ignoreDeclaration) {
        this$indent <- indent
        this$ignoreDeclaration <- ignoreDeclaration
}
JR.defineMethod(XmlDocumentHelper.jclass, "jm_init_2", XmlDocumentHelper.jvm_init_2)

XmlDocumentHelper.jvm_createTransformer_2 <- function(this, indent, ignoreDeclaration) {
        booleanFactory <- BooleanFactory.jm_getInstance_0()
        transformerFactory <- TransformerFactory.jm_newInstance_0()
        JR.send(transformerFactory, "jm_setAttribute_2", this$INDENT_NUMBER, indent)
        transformer <- JR.send(transformerFactory, "jm_newTransformer_0")
        JR.send(transformer, "jm_setOutputProperty_2", OutputKeys.jstatic_ENCODING(), JR.get(CharacterSetData.jm_getInstance_0(), "UTF_8"))
        JR.send(transformer, "jm_setOutputProperty_2", OutputKeys.jstatic_OMIT_XML_DECLARATION(), (if (ignoreDeclaration) JR.get(booleanFactory, "YES") else JR.get(booleanFactory, "NO")))
        JR.send(transformer, "jm_setOutputProperty_2", OutputKeys.jstatic_INDENT(), JR.get(booleanFactory, "YES"))
        return(transformer)
}
JR.defineMethod(XmlDocumentHelper.jclass, "jm_createTransformer_2", XmlDocumentHelper.jvm_createTransformer_2)

XmlDocumentHelper.jvm_createTransformer_0 <- function(this) {
        currentIndent <- 0
        currentIgnoreDeclaration <- FALSE
        {
            currentIndent <- this$indent
            currentIgnoreDeclaration <- this$ignoreDeclaration
        }
        return(JR.send(this, "jm_createTransformer_2", currentIndent, currentIgnoreDeclaration))
}
JR.defineMethod(XmlDocumentHelper.jclass, "jm_createTransformer_0", XmlDocumentHelper.jvm_createTransformer_0)

XmlDocumentHelper.jvm_format_1 <- function(this, xmlString) {
        return(JR.send(this, "jm_formatWithTransformer_2", xmlString, JR.send(this, "jm_createTransformer_0")))
}
JR.defineMethod(XmlDocumentHelper.jclass, "jm_format_1", XmlDocumentHelper.jvm_format_1)

XmlDocumentHelper.jvm_formatWithTransformer_2 <- function(this, xmlString, transformer) {
        src <- InputSource.jnew_1(StringReader.jnew_1(xmlString))
        document <- JR.send(JR.send(DocumentBuilderFactory.jm_newInstance_0(), "jm_newDocumentBuilder_0"), "jm_parse_1", src)
        out <- StringWriter.jnew_0()
        JR.send(transformer, "jm_transform_2", DOMSource.jnew_1(document), StreamResult.jnew_1(out))
        return(JR.toString(out))
}
JR.defineMethod(XmlDocumentHelper.jclass, "jm_formatWithTransformer_2", XmlDocumentHelper.jvm_formatWithTransformer_2)

XmlDocumentHelper.jm_toString_1 <- function(document) {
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



