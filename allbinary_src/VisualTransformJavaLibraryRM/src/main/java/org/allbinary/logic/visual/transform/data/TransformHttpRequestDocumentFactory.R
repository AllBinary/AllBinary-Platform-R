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

TransformHttpRequestDocumentFactory.jclass <- JR.newClass("TransformHttpRequestDocumentFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformHttpRequestDocumentFactory.jclinitDone <- FALSE
TransformHttpRequestDocumentFactory.jclinit <- function() {
    if (!TransformHttpRequestDocumentFactory.jclinitDone) {
        TransformHttpRequestDocumentFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformHttpRequestDocumentFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformHttpRequestDocumentFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformHttpRequestDocumentFactory.jfields(this)
    invisible(this)
}
TransformHttpRequestDocumentFactory.jnew_0 <- function() { this <- JR.newObject(TransformHttpRequestDocumentFactory.jclass); TransformHttpRequestDocumentFactory.jinit_0(this); this }

TransformHttpRequestDocumentFactory.jm_getInstance_2 <- function(pageContext, weblisketSession) {
        return(TransformHttpRequestDocument.jnew_2(pageContext, weblisketSession))
}



