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

#import org.allbinary.logic.communication.log.PreLogUtil;
AppletUtil.jclass <- JR.newClass("AppletUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AppletUtil.jcell_applet <- FALSE
AppletUtil.jclinitDone <- FALSE
AppletUtil.jclinit <- function() {
    if (!AppletUtil.jclinitDone) {
        AppletUtil.jclinitDone <<- TRUE
        AppletUtil.jcell_applet <<- FALSE
    }
    invisible(NULL)
}
AppletUtil.jstatic_applet <- function() { AppletUtil.jclinit(); AppletUtil.jcell_applet }
AppletUtil.jsetstatic_applet <- function(jvalue) { AppletUtil.jclinit(); AppletUtil.jcell_applet <<- jvalue; invisible(jvalue) }

AppletUtil.jfields <- function(this) {
    invisible(NULL)
}

AppletUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AppletUtil.jfields(this)
    invisible(this)
}
AppletUtil.jnew_0 <- function() { this <- JR.newObject(AppletUtil.jclass); AppletUtil.jinit_0(this); this }

AppletUtil.jm_setApplet_0 <- function() {
        AppletUtil.jsetstatic_applet(TRUE)
}

AppletUtil.jm_isAppletLoader_1 <- function(anyType) {
        return(AppletUtil.jstatic_applet())
}



