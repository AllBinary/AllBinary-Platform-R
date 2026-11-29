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
# package admin.taghelpers

TagHelper.jclass <- JR.newClass("TagHelper", function() JObject.jclass, function() list(TagHelperInterface.jclass),
    list(commonStrings = NULL), FALSE)
TagHelper.jclinitDone <- FALSE
TagHelper.jclinit <- function() {
    if (!TagHelper.jclinitDone) {
        TagHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TagHelper.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
TagHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TagHelper.jfields(this)
    invisible(this)
}
TagHelper.jnew_0 <- function() { this <- JR.newObject(TagHelper.jclass); TagHelper.jinit_0(this); this }



