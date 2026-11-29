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

TransformStoreDocumentFactory.jclass <- JR.newClass("TransformStoreDocumentFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformStoreDocumentFactory.jclinitDone <- FALSE
TransformStoreDocumentFactory.jclinit <- function() {
    if (!TransformStoreDocumentFactory.jclinitDone) {
        TransformStoreDocumentFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformStoreDocumentFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformStoreDocumentFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformStoreDocumentFactory.jfields(this)
    invisible(this)
}
TransformStoreDocumentFactory.jnew_0 <- function() { this <- JR.newObject(TransformStoreDocumentFactory.jclass); TransformStoreDocumentFactory.jinit_0(this); this }

TransformStoreDocumentFactory.jm_getInstance_2 <- function(pageContext, weblisketSession) {
        return(TransformStoreDocument.jnew_2(pageContext, weblisketSession))
}

TransformStoreDocumentFactory.jm_getInstance_1 <- function(searchRequest) {
        return(TransformStoreDocument.jnew_1(searchRequest))
}



