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
# package org.allbinary.business

DynamicObjectData.jclass <- JR.newClass("DynamicObjectData", function() JObject.jclass, function() list(),
    list(), FALSE)
DynamicObjectData.jcell_NAME <- NULL
DynamicObjectData.jclinitDone <- FALSE
DynamicObjectData.jclinit <- function() {
    if (!DynamicObjectData.jclinitDone) {
        DynamicObjectData.jclinitDone <<- TRUE
        DynamicObjectData.jcell_NAME <<- "DYNAMICCOMPONENT_NAME"
    }
    invisible(NULL)
}
DynamicObjectData.jstatic_NAME <- function() { DynamicObjectData.jclinit(); DynamicObjectData.jcell_NAME }
DynamicObjectData.jsetstatic_NAME <- function(jvalue) { DynamicObjectData.jclinit(); DynamicObjectData.jcell_NAME <<- jvalue; invisible(jvalue) }

DynamicObjectData.jfields <- function(this) {
    invisible(NULL)
}

DynamicObjectData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DynamicObjectData.jfields(this)
    invisible(this)
}
DynamicObjectData.jnew_0 <- function() { this <- JR.newObject(DynamicObjectData.jclass); DynamicObjectData.jinit_0(this); this }



