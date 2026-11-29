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

SearchRequest.jclass <- JR.newClass("SearchRequest", function() AbContext.jclass, function() list(),
    list(xslFile = NULL, pageName = NULL, contentType = NULL, searchParams = NULL, storeFront = NULL), FALSE)
SearchRequest.jclinitDone <- FALSE
SearchRequest.jclinit <- function() {
    if (!SearchRequest.jclinitDone) {
        SearchRequest.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SearchRequest.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SearchRequest.jinit_6 <- function(this, storeFront, searchParams, xslFile, contentType, propertiesHashMap, pageContext) {
        AbContext.jinit_2(this, propertiesHashMap, pageContext)
        SearchRequest.jfields(this)
        this$storeFront <- storeFront
        this$searchParams <- searchParams
        this$xslFile <- xslFile
        this$pageName <- this$pageName
        this$contentType <- contentType
    invisible(this)
}
SearchRequest.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(SearchRequest.jclass); SearchRequest.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

SearchRequest.jvm_setStoreFront_1 <- function(this, storeFront) {
        this$storeFront <- storeFront
}
JR.defineMethod(SearchRequest.jclass, "jm_setStoreFront_1", SearchRequest.jvm_setStoreFront_1)

SearchRequest.jvm_setParams_1 <- function(this, searchParams) {
        this$searchParams <- searchParams
}
JR.defineMethod(SearchRequest.jclass, "jm_setParams_1", SearchRequest.jvm_setParams_1)

SearchRequest.jvm_setXslFile_1 <- function(this, value) {
        this$xslFile <- value
}
JR.defineMethod(SearchRequest.jclass, "jm_setXslFile_1", SearchRequest.jvm_setXslFile_1)

SearchRequest.jvm_setFileBaseName_1 <- function(this, value) {
        this$pageName <- value
}
JR.defineMethod(SearchRequest.jclass, "jm_setFileBaseName_1", SearchRequest.jvm_setFileBaseName_1)

SearchRequest.jvm_setContentType_1 <- function(this, value) {
        this$contentType <- value
}
JR.defineMethod(SearchRequest.jclass, "jm_setContentType_1", SearchRequest.jvm_setContentType_1)

SearchRequest.jvm_getStoreFront_0 <- function(this) {
        return(this$storeFront)
}
JR.defineMethod(SearchRequest.jclass, "jm_getStoreFront_0", SearchRequest.jvm_getStoreFront_0)

SearchRequest.jvm_getParams_0 <- function(this) {
        return(this$searchParams)
}
JR.defineMethod(SearchRequest.jclass, "jm_getParams_0", SearchRequest.jvm_getParams_0)

SearchRequest.jvm_getXslFile_0 <- function(this) {
        return(this$xslFile)
}
JR.defineMethod(SearchRequest.jclass, "jm_getXslFile_0", SearchRequest.jvm_getXslFile_0)

SearchRequest.jvm_getFileBaseName_0 <- function(this) {
        return(this$pageName)
}
JR.defineMethod(SearchRequest.jclass, "jm_getFileBaseName_0", SearchRequest.jvm_getFileBaseName_0)

SearchRequest.jvm_getContentType_0 <- function(this) {
        return(this$contentType)
}
JR.defineMethod(SearchRequest.jclass, "jm_getContentType_0", SearchRequest.jvm_getContentType_0)

SearchRequest.jvm_getFileBaseNameNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_FILENAME(), JR.send(this, "jm_getFileBaseName_0")))
}
JR.defineMethod(SearchRequest.jclass, "jm_getFileBaseNameNode_1", SearchRequest.jvm_getFileBaseNameNode_1)



