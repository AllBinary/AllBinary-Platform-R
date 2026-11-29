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
# package tags

TagStrings.jclass <- JR.newClass("TagStrings", function() JObject.jclass, function() list(),
    list(DO_START_TAG = NULL), FALSE)
TagStrings.jcell_instance <- NULL
TagStrings.jclinitDone <- FALSE
TagStrings.jclinit <- function() {
    if (!TagStrings.jclinitDone) {
        TagStrings.jclinitDone <<- TRUE
        TagStrings.jcell_instance <<- TagStrings.jnew_0()
    }
    invisible(NULL)
}
TagStrings.jstatic_instance <- function() { TagStrings.jclinit(); TagStrings.jcell_instance }
TagStrings.jsetstatic_instance <- function(jvalue) { TagStrings.jclinit(); TagStrings.jcell_instance <<- jvalue; invisible(jvalue) }

TagStrings.jfields <- function(this) {
    this$DO_START_TAG <- "doStartTag"
    invisible(NULL)
}
TagStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TagStrings.jfields(this)
    invisible(this)
}
TagStrings.jnew_0 <- function() { this <- JR.newObject(TagStrings.jclass); TagStrings.jinit_0(this); this }

TagStrings.jm_getInstance_0 <- function() {
        return(TagStrings.jstatic_instance())
}



