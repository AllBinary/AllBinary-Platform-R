# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.osgi.framework

NullServiceReferenceFactory.jclass <- JR.newClass("NullServiceReferenceFactory", function() JObject.jclass, function() list(),
    list(NULL_SERVICE_REFERENCE = NULL), FALSE)
NullServiceReferenceFactory.jcell_instance <- NULL
NullServiceReferenceFactory.jclinitDone <- FALSE
NullServiceReferenceFactory.jclinit <- function() {
    if (!NullServiceReferenceFactory.jclinitDone) {
        NullServiceReferenceFactory.jclinitDone <<- TRUE
        NullServiceReferenceFactory.jcell_instance <<- NullServiceReferenceFactory.jnew_0()
    }
    invisible(NULL)
}
NullServiceReferenceFactory.jstatic_instance <- function() { NullServiceReferenceFactory.jclinit(); NullServiceReferenceFactory.jcell_instance }
NullServiceReferenceFactory.jsetstatic_instance <- function(jvalue) { NullServiceReferenceFactory.jclinit(); NullServiceReferenceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NullServiceReferenceFactory.jfields <- function(this) {
    this$NULL_SERVICE_REFERENCE <- NullServiceReference.jnew_0()
    invisible(NULL)
}
NullServiceReferenceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullServiceReferenceFactory.jfields(this)
    invisible(this)
}
NullServiceReferenceFactory.jnew_0 <- function() { this <- JR.newObject(NullServiceReferenceFactory.jclass); NullServiceReferenceFactory.jinit_0(this); this }

NullServiceReferenceFactory.jm_getInstance_0 <- function() {
        return(NullServiceReferenceFactory.jstatic_instance())
}



