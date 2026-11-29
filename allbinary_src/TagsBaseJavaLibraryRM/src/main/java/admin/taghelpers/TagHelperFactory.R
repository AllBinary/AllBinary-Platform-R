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

TagHelperFactory.jclass <- JR.newClass("TagHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(commonStrings = NULL), FALSE)
TagHelperFactory.jclinitDone <- FALSE
TagHelperFactory.jclinit <- function() {
    if (!TagHelperFactory.jclinitDone) {
        TagHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TagHelperFactory.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
TagHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TagHelperFactory.jfields(this)
    invisible(this)
}
TagHelperFactory.jnew_0 <- function() { this <- JR.newObject(TagHelperFactory.jclass); TagHelperFactory.jinit_0(this); this }

TagHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TagHelperFactory.jclass, "jm_getInstance_2", TagHelperFactory.jvm_getInstance_2)



