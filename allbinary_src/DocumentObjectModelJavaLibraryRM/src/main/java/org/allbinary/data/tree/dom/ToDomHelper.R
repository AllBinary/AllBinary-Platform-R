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
# package org.allbinary.data.tree.dom

ToDomHelper.jclass <- JR.newClass("ToDomHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
ToDomHelper.jclinitDone <- FALSE
ToDomHelper.jclinit <- function() {
    if (!ToDomHelper.jclinitDone) {
        ToDomHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ToDomHelper.jfields <- function(this) {
    invisible(NULL)
}

ToDomHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ToDomHelper.jfields(this)
    invisible(this)
}
ToDomHelper.jnew_0 <- function() { this <- JR.newObject(ToDomHelper.jclass); ToDomHelper.jinit_0(this); this }

ToDomHelper.jm_convertNull_1 <- function(value) {
        if (is.null(value)) {
            value <- JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING")
        }
        return(value)
}



