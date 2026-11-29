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
# package org.allbinary.logic.system.hardware.linux

PCComponentFactory.jclass <- JR.newClass("PCComponentFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, componentFactory = NULL), FALSE)
PCComponentFactory.jcell_instance <- NULL
PCComponentFactory.jclinitDone <- FALSE
PCComponentFactory.jclinit <- function() {
    if (!PCComponentFactory.jclinitDone) {
        PCComponentFactory.jclinitDone <<- TRUE
        PCComponentFactory.jcell_instance <<- PCComponentFactory.jnew_0()
    }
    invisible(NULL)
}
PCComponentFactory.jstatic_instance <- function() { PCComponentFactory.jclinit(); PCComponentFactory.jcell_instance }
PCComponentFactory.jsetstatic_instance <- function(jvalue) { PCComponentFactory.jclinit(); PCComponentFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PCComponentFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$componentFactory <- ComponentFactory.jm_getInstance_0()
    invisible(NULL)
}

PCComponentFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PCComponentFactory.jfields(this)
    invisible(this)
}
PCComponentFactory.jnew_0 <- function() { this <- JR.newObject(PCComponentFactory.jclass); PCComponentFactory.jinit_0(this); this }

PCComponentFactory.jm_getInstance_0 <- function() {
        return(PCComponentFactory.jstatic_instance())
}

PCComponentFactory.jvm_getInstance_2 <- function(this, component, componentData) {
        jcaught1 <- tryCatch({
            if (!is.null(component)) {
                if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "ETHERNET"))) == 0) {
                    return(Ethernet.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "BRIDGE"))) == 0) {
                    return(Bridge.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "IDE"))) == 0) {
                    return(HardDriveController.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "MULTIMEDIA"))) == 0) {
                    return(Media.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "SCSI"))) == 0) {
                    return(HardDriveController.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "USB"))) == 0) {
                    return(Usb.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "VGA"))) == 0) {
                    return(Video.jnew_1(componentData))
                } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "PCI"))) == 0) {
                    return(PCI.jnew_1(componentData))
                }
            }
            return(Unknown.jnew_1(componentData))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(Unknown.jnew_1(JR.get(commonStrings, "EXCEPTION")))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PCComponentFactory.jclass, "jm_getInstance_2", PCComponentFactory.jvm_getInstance_2)

PCComponentFactory.jvm_getComponentType_1 <- function(this, component) {
        if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "ETHERNET"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "ETHERNET")))
        } else if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "BRIDGE"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "BRIDGE")))
        } else if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "IDE"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "IDE")))
        } else if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "MULTIMEDIA"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "MULTIMEDIA")))
        } else if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "SCSI"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "SCSI")))
        } else if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "USB"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "USB")))
        } else if (JR.indexOf(component, JR.toString(JR.get(this$componentFactory, "VGA"))) >= 0) {
            return(JR.toString(JR.get(this$componentFactory, "VGA")))
        } else if (JR.compareTo(component, JR.toString(JR.get(this$componentFactory, "PCI"))) == 0) {
            return(JR.toString(JR.get(this$componentFactory, "PCI")))
        }
        return(JR.toString(JR.get(this$componentFactory, "UNKNOWN")))
}
JR.defineMethod(PCComponentFactory.jclass, "jm_getComponentType_1", PCComponentFactory.jvm_getComponentType_1)



