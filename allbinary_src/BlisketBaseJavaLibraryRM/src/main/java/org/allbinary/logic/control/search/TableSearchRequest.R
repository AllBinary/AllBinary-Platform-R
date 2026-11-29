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
# package org.allbinary.logic.control.search

TableSearchRequest.jclass <- JR.newClass("TableSearchRequest", function() JObject.jclass, function() list(),
    list(xslFile = NULL, pageName = NULL, contentType = NULL, keywords = NULL, searchParams = NULL), FALSE)
TableSearchRequest.jclinitDone <- FALSE
TableSearchRequest.jclinit <- function() {
    if (!TableSearchRequest.jclinitDone) {
        TableSearchRequest.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TableSearchRequest.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TableSearchRequest.jinit_4 <- function(this, keywords, searchParams, xslFile, contentType) {
    JObject.jinit_0(this)
    TableSearchRequest.jfields(this)
        this$keywords <- keywords
        this$searchParams <- searchParams
        this$xslFile <- xslFile
        this$pageName <- this$pageName
        this$contentType <- contentType
    invisible(this)
}
TableSearchRequest.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(TableSearchRequest.jclass); TableSearchRequest.jinit_4(this, jp1, jp2, jp3, jp4); this }

TableSearchRequest.jvm_setKeywords_1 <- function(this, value) {
        this$keywords <- value
}
JR.defineMethod(TableSearchRequest.jclass, "jm_setKeywords_1", TableSearchRequest.jvm_setKeywords_1)

TableSearchRequest.jvm_setParams_1 <- function(this, searchParams) {
        this$searchParams <- searchParams
}
JR.defineMethod(TableSearchRequest.jclass, "jm_setParams_1", TableSearchRequest.jvm_setParams_1)

TableSearchRequest.jvm_setXslFile_1 <- function(this, value) {
        this$xslFile <- value
}
JR.defineMethod(TableSearchRequest.jclass, "jm_setXslFile_1", TableSearchRequest.jvm_setXslFile_1)

TableSearchRequest.jvm_setFileBaseName_1 <- function(this, value) {
        this$pageName <- value
}
JR.defineMethod(TableSearchRequest.jclass, "jm_setFileBaseName_1", TableSearchRequest.jvm_setFileBaseName_1)

TableSearchRequest.jvm_setContentType_1 <- function(this, value) {
        this$contentType <- value
}
JR.defineMethod(TableSearchRequest.jclass, "jm_setContentType_1", TableSearchRequest.jvm_setContentType_1)

TableSearchRequest.jvm_getKeywords_0 <- function(this) {
        return(this$keywords)
}
JR.defineMethod(TableSearchRequest.jclass, "jm_getKeywords_0", TableSearchRequest.jvm_getKeywords_0)

TableSearchRequest.jvm_getParams_0 <- function(this) {
        return(this$searchParams)
}
JR.defineMethod(TableSearchRequest.jclass, "jm_getParams_0", TableSearchRequest.jvm_getParams_0)

TableSearchRequest.jvm_getXslFile_0 <- function(this) {
        path <- JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH")))), JR.str(this$xslFile))
        return(path)
}
JR.defineMethod(TableSearchRequest.jclass, "jm_getXslFile_0", TableSearchRequest.jvm_getXslFile_0)

TableSearchRequest.jvm_getFileBaseName_0 <- function(this) {
        return(this$pageName)
}
JR.defineMethod(TableSearchRequest.jclass, "jm_getFileBaseName_0", TableSearchRequest.jvm_getFileBaseName_0)

TableSearchRequest.jvm_getContentType_0 <- function(this) {
        return(this$contentType)
}
JR.defineMethod(TableSearchRequest.jclass, "jm_getContentType_0", TableSearchRequest.jvm_getContentType_0)

TableSearchRequest.jvm_getFileBaseNameNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_FILENAME(), JR.send(this, "jm_getFileBaseName_0")))
}
JR.defineMethod(TableSearchRequest.jclass, "jm_getFileBaseNameNode_1", TableSearchRequest.jvm_getFileBaseNameNode_1)



