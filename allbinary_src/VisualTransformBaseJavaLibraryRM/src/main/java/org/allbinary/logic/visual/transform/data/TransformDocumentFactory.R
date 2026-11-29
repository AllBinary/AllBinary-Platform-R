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

TransformDocumentFactory.jclass <- JR.newClass("TransformDocumentFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformDocumentFactory.jclinitDone <- FALSE
TransformDocumentFactory.jclinit <- function() {
    if (!TransformDocumentFactory.jclinitDone) {
        TransformDocumentFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformDocumentFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformDocumentFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformDocumentFactory.jfields(this)
    invisible(this)
}
TransformDocumentFactory.jnew_0 <- function() { this <- JR.newObject(TransformDocumentFactory.jclass); TransformDocumentFactory.jinit_0(this); this }

TransformDocumentFactory.jm_getInstance_0 <- function() {
        return(TransformDocument.jnew_0())
}



