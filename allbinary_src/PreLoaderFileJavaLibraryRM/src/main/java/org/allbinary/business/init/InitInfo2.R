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
# package org.allbinary.business.init

InitInfo2.jclass <- JR.newClass("InitInfo2", function() JObject.jclass, function() list(),
    list(directory = NULL), FALSE)
InitInfo2.jcell_instance <- NULL
InitInfo2.jclinitDone <- FALSE
InitInfo2.jclinit <- function() {
    if (!InitInfo2.jclinitDone) {
        InitInfo2.jclinitDone <<- TRUE
        InitInfo2.jcell_instance <<- InitInfo2.jnew_0()
    }
    invisible(NULL)
}
InitInfo2.jstatic_instance <- function() { InitInfo2.jclinit(); InitInfo2.jcell_instance }
InitInfo2.jsetstatic_instance <- function(jvalue) { InitInfo2.jclinit(); InitInfo2.jcell_instance <<- jvalue; invisible(jvalue) }

InitInfo2.jfields <- function(this) {
    this$directory <- Directory.jm_getInstance_0()
    invisible(NULL)
}
InitInfo2.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitInfo2.jfields(this)
    invisible(this)
}
InitInfo2.jnew_0 <- function() { this <- JR.newObject(InitInfo2.jclass); InitInfo2.jinit_0(this); this }

InitInfo2.jm_getInstance_0 <- function() {
        return(InitInfo2.jstatic_instance())
}

InitInfo2.jvm_isTestHtmlPathValid_1 <- function(this, value) {
        return(JR.send(this$directory, "jm_create_1", value))
}
JR.defineMethod(InitInfo2.jclass, "jm_isTestHtmlPathValid_1", InitInfo2.jvm_isTestHtmlPathValid_1)

InitInfo2.jvm_isMainPathValid_1 <- function(this, value) {
        return(JR.send(this$directory, "jm_create_1", value))
}
JR.defineMethod(InitInfo2.jclass, "jm_isMainPathValid_1", InitInfo2.jvm_isMainPathValid_1)



