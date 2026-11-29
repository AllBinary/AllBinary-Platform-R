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
# package org.allbinary.data.tree.dom

URIResolverStrings.jclass <- JR.newClass("URIResolverStrings", function() JObject.jclass, function() list(),
    list(IMPORT_URL = NULL, ATTEMPT = NULL, BASE = NULL, NEW_PATH = NULL, NOTE = NULL, URL_GLOBAL = NULL, REQUIRED_EXTENSION = NULL, RESOLVE = NULL), FALSE)
URIResolverStrings.jcell_instance <- NULL
URIResolverStrings.jclinitDone <- FALSE
URIResolverStrings.jclinit <- function() {
    if (!URIResolverStrings.jclinitDone) {
        URIResolverStrings.jclinitDone <<- TRUE
        URIResolverStrings.jcell_instance <<- URIResolverStrings.jnew_0()
    }
    invisible(NULL)
}
URIResolverStrings.jstatic_instance <- function() { URIResolverStrings.jclinit(); URIResolverStrings.jcell_instance }
URIResolverStrings.jsetstatic_instance <- function(jvalue) { URIResolverStrings.jclinit(); URIResolverStrings.jcell_instance <<- jvalue; invisible(jvalue) }

URIResolverStrings.jfields <- function(this) {
    this$IMPORT_URL <- "/{import url}"
    this$ATTEMPT <- "attempt to use xsl:import: href="
    this$BASE <- "\nBase= "
    this$NEW_PATH <- "\nNew path= "
    this$NOTE <- "\nNote: "
    this$URL_GLOBAL <- " is a urlglobal"
    this$REQUIRED_EXTENSION <- "\nRequired Extension: "
    this$RESOLVE <- "resolve"
    invisible(NULL)
}
URIResolverStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    URIResolverStrings.jfields(this)
    invisible(this)
}
URIResolverStrings.jnew_0 <- function() { this <- JR.newObject(URIResolverStrings.jclass); URIResolverStrings.jinit_0(this); this }

URIResolverStrings.jm_getInstance_0 <- function() {
        return(URIResolverStrings.jstatic_instance())
}



