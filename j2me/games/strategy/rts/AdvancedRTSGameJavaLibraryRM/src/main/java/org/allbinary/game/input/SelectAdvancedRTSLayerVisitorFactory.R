# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

SelectAdvancedRTSLayerVisitorFactory.jclass <- JR.newClass("SelectAdvancedRTSLayerVisitorFactory", function() JObject.jclass, function() list(SelectRTSLayerVisitorFactoryInterface.jclass),
    list(), FALSE)
SelectAdvancedRTSLayerVisitorFactory.jcell_instance <- NULL
SelectAdvancedRTSLayerVisitorFactory.jclinitDone <- FALSE
SelectAdvancedRTSLayerVisitorFactory.jclinit <- function() {
    if (!SelectAdvancedRTSLayerVisitorFactory.jclinitDone) {
        SelectAdvancedRTSLayerVisitorFactory.jclinitDone <<- TRUE
        SelectAdvancedRTSLayerVisitorFactory.jcell_instance <<- SelectAdvancedRTSLayerVisitorFactory.jnew_0()
    }
    invisible(NULL)
}
SelectAdvancedRTSLayerVisitorFactory.jstatic_instance <- function() { SelectAdvancedRTSLayerVisitorFactory.jclinit(); SelectAdvancedRTSLayerVisitorFactory.jcell_instance }
SelectAdvancedRTSLayerVisitorFactory.jsetstatic_instance <- function(jvalue) { SelectAdvancedRTSLayerVisitorFactory.jclinit(); SelectAdvancedRTSLayerVisitorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SelectAdvancedRTSLayerVisitorFactory.jfields <- function(this) {
    invisible(NULL)
}

SelectAdvancedRTSLayerVisitorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SelectAdvancedRTSLayerVisitorFactory.jfields(this)
    invisible(this)
}
SelectAdvancedRTSLayerVisitorFactory.jnew_0 <- function() { this <- JR.newObject(SelectAdvancedRTSLayerVisitorFactory.jclass); SelectAdvancedRTSLayerVisitorFactory.jinit_0(this); this }

SelectAdvancedRTSLayerVisitorFactory.jm_getInstance_0 <- function() {
        return(SelectAdvancedRTSLayerVisitorFactory.jstatic_instance())
}

SelectAdvancedRTSLayerVisitorFactory.jvm_create_1 <- function(this, selectedRTSLayersPlayerGameInput) {
        return(SelectAdvancedRTSLayerVisitor.jnew_1(selectedRTSLayersPlayerGameInput))
}
JR.defineMethod(SelectAdvancedRTSLayerVisitorFactory.jclass, "jm_create_1", SelectAdvancedRTSLayerVisitorFactory.jvm_create_1)



