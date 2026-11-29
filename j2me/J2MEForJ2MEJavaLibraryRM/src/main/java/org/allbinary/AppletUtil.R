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
# package org.allbinary

AppletUtil.jclass <- JR.newClass("AppletUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AppletUtil.jclinitDone <- FALSE
AppletUtil.jclinit <- function() {
    if (!AppletUtil.jclinitDone) {
        AppletUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AppletUtil.jfields <- function(this) {
    invisible(NULL)
}

AppletUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AppletUtil.jfields(this)
    invisible(this)
}
AppletUtil.jnew_0 <- function() { this <- JR.newObject(AppletUtil.jclass); AppletUtil.jinit_0(this); this }

AppletUtil.jm_isAppletLoader_1 <- function(anyType) {
        return(FALSE)
}



