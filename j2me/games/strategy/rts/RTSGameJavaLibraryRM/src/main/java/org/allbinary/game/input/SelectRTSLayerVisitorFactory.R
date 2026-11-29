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
# package org.allbinary.game.input

SelectRTSLayerVisitorFactory.jclass <- JR.newClass("SelectRTSLayerVisitorFactory", function() JObject.jclass, function() list(SelectRTSLayerVisitorFactoryInterface.jclass),
    list(), FALSE)
SelectRTSLayerVisitorFactory.jcell_instance <- NULL
SelectRTSLayerVisitorFactory.jclinitDone <- FALSE
SelectRTSLayerVisitorFactory.jclinit <- function() {
    if (!SelectRTSLayerVisitorFactory.jclinitDone) {
        SelectRTSLayerVisitorFactory.jclinitDone <<- TRUE
        SelectRTSLayerVisitorFactory.jcell_instance <<- SelectRTSLayerVisitorFactory.jnew_0()
    }
    invisible(NULL)
}
SelectRTSLayerVisitorFactory.jstatic_instance <- function() { SelectRTSLayerVisitorFactory.jclinit(); SelectRTSLayerVisitorFactory.jcell_instance }
SelectRTSLayerVisitorFactory.jsetstatic_instance <- function(jvalue) { SelectRTSLayerVisitorFactory.jclinit(); SelectRTSLayerVisitorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SelectRTSLayerVisitorFactory.jfields <- function(this) {
    invisible(NULL)
}

SelectRTSLayerVisitorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SelectRTSLayerVisitorFactory.jfields(this)
    invisible(this)
}
SelectRTSLayerVisitorFactory.jnew_0 <- function() { this <- JR.newObject(SelectRTSLayerVisitorFactory.jclass); SelectRTSLayerVisitorFactory.jinit_0(this); this }

SelectRTSLayerVisitorFactory.jm_getInstance_0 <- function() {
        return(SelectRTSLayerVisitorFactory.jstatic_instance())
}

SelectRTSLayerVisitorFactory.jvm_create_1 <- function(this, selectedRTSLayersPlayerGameInput) {
        return(SelectRTSLayerVisitor.jnew_0())
}
JR.defineMethod(SelectRTSLayerVisitorFactory.jclass, "jm_create_1", SelectRTSLayerVisitorFactory.jvm_create_1)



