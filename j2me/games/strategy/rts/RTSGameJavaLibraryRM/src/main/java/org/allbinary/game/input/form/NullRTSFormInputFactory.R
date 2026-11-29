# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input.form

NullRTSFormInputFactory.jclass <- JR.newClass("NullRTSFormInputFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
NullRTSFormInputFactory.jcell_SINGLETON <- NULL
NullRTSFormInputFactory.jclinitDone <- FALSE
NullRTSFormInputFactory.jclinit <- function() {
    if (!NullRTSFormInputFactory.jclinitDone) {
        NullRTSFormInputFactory.jclinitDone <<- TRUE
        NullRTSFormInputFactory.jcell_SINGLETON <<- RTSFormInput.jnew_1(JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"))
    }
    invisible(NULL)
}
NullRTSFormInputFactory.jstatic_SINGLETON <- function() { NullRTSFormInputFactory.jclinit(); NullRTSFormInputFactory.jcell_SINGLETON }
NullRTSFormInputFactory.jsetstatic_SINGLETON <- function(jvalue) { NullRTSFormInputFactory.jclinit(); NullRTSFormInputFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullRTSFormInputFactory.jfields <- function(this) {
    invisible(NULL)
}
NullRTSFormInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullRTSFormInputFactory.jfields(this)
    invisible(this)
}
NullRTSFormInputFactory.jnew_0 <- function() { this <- JR.newObject(NullRTSFormInputFactory.jclass); NullRTSFormInputFactory.jinit_0(this); this }

NullRTSFormInputFactory.jm_getInstance_0 <- function() {
        return(NullRTSFormInputFactory.jstatic_SINGLETON())
}



