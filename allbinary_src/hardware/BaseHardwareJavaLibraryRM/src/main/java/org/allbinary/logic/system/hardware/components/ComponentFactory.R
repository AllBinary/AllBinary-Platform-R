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
# package org.allbinary.logic.system.hardware.components

ComponentFactory.jclass <- JR.newClass("ComponentFactory", function() JObject.jclass, function() list(),
    list(VGA = NULL, IDE = NULL, SCSI = NULL, BRIDGE = NULL, ETHERNET = NULL, USB = NULL, MULTIMEDIA = NULL, PCI = NULL, RAID = NULL, SMBUS = NULL, PIC = NULL, Class = NULL, UNKNOWN = NULL), FALSE)
ComponentFactory.jcell_instance <- NULL
ComponentFactory.jclinitDone <- FALSE
ComponentFactory.jclinit <- function() {
    if (!ComponentFactory.jclinitDone) {
        ComponentFactory.jclinitDone <<- TRUE
        ComponentFactory.jcell_instance <<- ComponentFactory.jnew_0()
    }
    invisible(NULL)
}
ComponentFactory.jstatic_instance <- function() { ComponentFactory.jclinit(); ComponentFactory.jcell_instance }
ComponentFactory.jsetstatic_instance <- function(jvalue) { ComponentFactory.jclinit(); ComponentFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ComponentFactory.jfields <- function(this) {
    this$VGA <- Component.jnew_1("VGA")
    this$IDE <- Component.jnew_1("IDE")
    this$SCSI <- Component.jnew_1("SCSI")
    this$BRIDGE <- Component.jnew_1("bridge")
    this$ETHERNET <- Component.jnew_1("Ethernet")
    this$USB <- Component.jnew_1("USB")
    this$MULTIMEDIA <- Component.jnew_1("Multimedia")
    this$PCI <- Component.jnew_1("PCI")
    this$RAID <- Component.jnew_1("RAID")
    this$SMBUS <- Component.jnew_1("SMBus")
    this$PIC <- Component.jnew_1("PIC")
    this$Class <- Component.jnew_1("Class")
    this$UNKNOWN <- Component.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "UNKNOWN"))
    invisible(NULL)
}
ComponentFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ComponentFactory.jfields(this)
    invisible(this)
}
ComponentFactory.jnew_0 <- function() { this <- JR.newObject(ComponentFactory.jclass); ComponentFactory.jinit_0(this); this }

ComponentFactory.jm_getInstance_0 <- function() {
        return(ComponentFactory.jstatic_instance())
}



