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
# package org.allbinary.data.tree.dom.document

DocumentToNode.jclass <- JR.newClass("DocumentToNode", function() JObject.jclass, function() list(),
    list(), FALSE)
DocumentToNode.jcell_XMLROOT <- NULL
DocumentToNode.jcell_XMLROOTSTART <- NULL
DocumentToNode.jcell_XMLROOTEND <- NULL
DocumentToNode.jcell_XMLJSPROOTSTART <- NULL
DocumentToNode.jcell_XMLEND <- NULL
DocumentToNode.jcell_XMLJSPROOTENDSTART <- NULL
DocumentToNode.jclinitDone <- FALSE
DocumentToNode.jclinit <- function() {
    if (!DocumentToNode.jclinitDone) {
        DocumentToNode.jclinitDone <<- TRUE
        DocumentToNode.jcell_XMLROOT <<- "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
        DocumentToNode.jcell_XMLROOTSTART <<- "<?xml"
        DocumentToNode.jcell_XMLROOTEND <<- "?>"
        DocumentToNode.jcell_XMLJSPROOTSTART <<- "<jsp:root"
        DocumentToNode.jcell_XMLEND <<- ">"
        DocumentToNode.jcell_XMLJSPROOTENDSTART <<- "</jsp:root"
    }
    invisible(NULL)
}
DocumentToNode.jstatic_XMLROOT <- function() { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLROOT }
DocumentToNode.jsetstatic_XMLROOT <- function(jvalue) { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLROOT <<- jvalue; invisible(jvalue) }
DocumentToNode.jstatic_XMLROOTSTART <- function() { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLROOTSTART }
DocumentToNode.jsetstatic_XMLROOTSTART <- function(jvalue) { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLROOTSTART <<- jvalue; invisible(jvalue) }
DocumentToNode.jstatic_XMLROOTEND <- function() { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLROOTEND }
DocumentToNode.jsetstatic_XMLROOTEND <- function(jvalue) { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLROOTEND <<- jvalue; invisible(jvalue) }
DocumentToNode.jstatic_XMLJSPROOTSTART <- function() { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLJSPROOTSTART }
DocumentToNode.jsetstatic_XMLJSPROOTSTART <- function(jvalue) { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLJSPROOTSTART <<- jvalue; invisible(jvalue) }
DocumentToNode.jstatic_XMLEND <- function() { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLEND }
DocumentToNode.jsetstatic_XMLEND <- function(jvalue) { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLEND <<- jvalue; invisible(jvalue) }
DocumentToNode.jstatic_XMLJSPROOTENDSTART <- function() { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLJSPROOTENDSTART }
DocumentToNode.jsetstatic_XMLJSPROOTENDSTART <- function(jvalue) { DocumentToNode.jclinit(); DocumentToNode.jcell_XMLJSPROOTENDSTART <<- jvalue; invisible(jvalue) }

DocumentToNode.jfields <- function(this) {
    invisible(NULL)
}

DocumentToNode.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DocumentToNode.jfields(this)
    invisible(this)
}
DocumentToNode.jnew_0 <- function() { this <- JR.newObject(DocumentToNode.jclass); DocumentToNode.jinit_0(this); this }

DocumentToNode.jm_convertDocumentToNodeString_1 <- function(documentString) {
        documentString <- DocumentToNode.jm_remove_3(documentString, DocumentToNode.jstatic_XMLJSPROOTSTART(), DocumentToNode.jstatic_XMLEND())
        documentString <- DocumentToNode.jm_remove_3(documentString, DocumentToNode.jstatic_XMLJSPROOTENDSTART(), DocumentToNode.jstatic_XMLEND())
        replaceXmlRoot <- Replace.jnew_2(DocumentToNode.jstatic_XMLROOT(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        return(JR.send(replaceXmlRoot, "jm_all_1", documentString))
}

DocumentToNode.jm_removeXmlDefinitionFromDocumentString_1 <- function(documentString) {
        return(DocumentToNode.jm_remove_3(documentString, DocumentToNode.jstatic_XMLROOTSTART(), DocumentToNode.jstatic_XMLROOTEND()))
}

DocumentToNode.jm_remove_3 <- function(documentString, start, end) {
        startIndex <- 0
        while (!JR.same(({ jvalue <- JR.indexOf(documentString, start); startIndex <- jvalue; jvalue }), JR.i32(-1))) {
            if (startIndex >= 0) {
                endIndex <- JR.indexOf(documentString, end, startIndex)
                if (endIndex >= 0) {
                    startString <- JR.substring(documentString, 0, startIndex)
                    resultString <- JR.substring(documentString, JR.i32(endIndex + 1))
                    return(JR.concat(JR.str(startString), JR.str(resultString)))
                }
            }
        }
        return(documentString)
}



