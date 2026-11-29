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

CustomTagSupport.jclass <- JR.newClass("CustomTagSupport", function() TagSupport.jclass, function() list(),
    list(commonStrings = NULL, tagStrings = NULL), FALSE)
CustomTagSupport.jclinitDone <- FALSE
CustomTagSupport.jclinit <- function() {
    if (!CustomTagSupport.jclinitDone) {
        CustomTagSupport.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTagSupport.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$tagStrings <- TagStrings.jm_getInstance_0()
    invisible(NULL)
}
CustomTagSupport.jinit_0 <- function(this) {
    TagSupport.jinit_0(this)
    CustomTagSupport.jfields(this)
    invisible(this)
}
CustomTagSupport.jnew_0 <- function() { this <- JR.newObject(CustomTagSupport.jclass); CustomTagSupport.jinit_0(this); this }



