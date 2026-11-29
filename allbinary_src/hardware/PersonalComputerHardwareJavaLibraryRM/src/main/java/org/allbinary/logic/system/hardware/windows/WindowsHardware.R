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
# package org.allbinary.logic.system.hardware.windows

WindowsHardware.jclass <- JR.newClass("WindowsHardware", function() JObject.jclass, function() list(HardwareInterface.jclass),
    list(componentInterfaceVector = NULL, videoInterfaceVector = NULL, hardDriveControllerInterfaceVector = NULL, cpuInterfaceVector = NULL, usbInterfaceVector = NULL, ethernetInterfaceVector = NULL, multimediaInterfaceVector = NULL, fireWireInterfaceVector = NULL, bridgeInterfaceVector = NULL, hardDriveInterfaceVector = NULL, macInterfaceVector = NULL, monitorInterfaceVector = NULL, NAME = NULL, MINHARDWARE = 0, componentFactory = NULL), FALSE)
WindowsHardware.jclinitDone <- FALSE
WindowsHardware.jclinit <- function() {
    if (!WindowsHardware.jclinitDone) {
        WindowsHardware.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WindowsHardware.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$NAME <- "Windows Hardware Profile"
    this$MINHARDWARE <- 0
    this$componentFactory <- ComponentFactory.jm_getInstance_0()
    invisible(NULL)
}

WindowsHardware.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WindowsHardware.jfields(this)
        jcaught1 <- tryCatch({
            this$componentInterfaceVector <- BasicArrayListD.jnew_0()
            this$videoInterfaceVector <- BasicArrayListD.jnew_0()
            this$hardDriveControllerInterfaceVector <- BasicArrayListD.jnew_0()
            this$cpuInterfaceVector <- BasicArrayListD.jnew_0()
            this$usbInterfaceVector <- BasicArrayListD.jnew_0()
            this$ethernetInterfaceVector <- BasicArrayListD.jnew_0()
            this$multimediaInterfaceVector <- BasicArrayListD.jnew_0()
            this$fireWireInterfaceVector <- BasicArrayListD.jnew_0()
            this$bridgeInterfaceVector <- BasicArrayListD.jnew_0()
            this$hardDriveInterfaceVector <- BasicArrayListD.jnew_0()
            this$macInterfaceVector <- BasicArrayListD.jnew_0()
            this$monitorInterfaceVector <- BasicArrayListD.jnew_0()
            if (JR.send(this$componentInterfaceVector, "jm_size_0") < this$MINHARDWARE) {
                JR.throw(Exception.jnew_1("Not Enough Data For A Valid License On Windows"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
WindowsHardware.jnew_0 <- function() { this <- JR.newObject(WindowsHardware.jclass); WindowsHardware.jinit_0(this); this }

WindowsHardware.jvm_getComponentType_1 <- function(this, component) {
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
        } else {
            return(NULL)
        }
}
JR.defineMethod(WindowsHardware.jclass, "jm_getComponentType_1", WindowsHardware.jvm_getComponentType_1)

WindowsHardware.jvm_getMultimedia_1 <- function(this, index) {
        return(JR.send(this$multimediaInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getMultimedia_1", WindowsHardware.jvm_getMultimedia_1)

WindowsHardware.jvm_getBridge_1 <- function(this, index) {
        return(JR.send(this$bridgeInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getBridge_1", WindowsHardware.jvm_getBridge_1)

WindowsHardware.jvm_getCpu_1 <- function(this, index) {
        return(JR.send(this$cpuInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getCpu_1", WindowsHardware.jvm_getCpu_1)

WindowsHardware.jvm_getEthernet_1 <- function(this, index) {
        return(JR.send(this$ethernetInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getEthernet_1", WindowsHardware.jvm_getEthernet_1)

WindowsHardware.jvm_getFireWire_1 <- function(this, index) {
        return(JR.send(this$fireWireInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getFireWire_1", WindowsHardware.jvm_getFireWire_1)

WindowsHardware.jvm_getHardDriveController_1 <- function(this, index) {
        return(JR.send(this$hardDriveControllerInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getHardDriveController_1", WindowsHardware.jvm_getHardDriveController_1)

WindowsHardware.jvm_getHardDrive_1 <- function(this, index) {
        return(JR.send(this$hardDriveInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getHardDrive_1", WindowsHardware.jvm_getHardDrive_1)

WindowsHardware.jvm_getMachineAccessControlAddress_1 <- function(this, index) {
        return(JR.send(this$macInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getMachineAccessControlAddress_1", WindowsHardware.jvm_getMachineAccessControlAddress_1)

WindowsHardware.jvm_getMonitor_1 <- function(this, index) {
        return(JR.send(this$monitorInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getMonitor_1", WindowsHardware.jvm_getMonitor_1)

WindowsHardware.jvm_getUsb_1 <- function(this, index) {
        return(JR.send(this$usbInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getUsb_1", WindowsHardware.jvm_getUsb_1)

WindowsHardware.jvm_getVideo_1 <- function(this, index) {
        return(JR.send(this$videoInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getVideo_1", WindowsHardware.jvm_getVideo_1)

WindowsHardware.jvm_getComponent_1 <- function(this, index) {
        return(JR.send(this$componentInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(WindowsHardware.jclass, "jm_getComponent_1", WindowsHardware.jvm_getComponent_1)

WindowsHardware.jvm_toString_0 <- function(this) {
        hardwareBuffer <- StringMaker.jnew_0()
        size <- JR.send(this$componentInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            componentInterface <- JR.send(this$componentInterfaceVector, "jm_get_1", index)
            JR.send(hardwareBuffer, "jm_append_1", JR.toString(componentInterface))
            JR.send(hardwareBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(hardwareBuffer))
}
JR.defineMethod(WindowsHardware.jclass, "jm_toString_0", WindowsHardware.jvm_toString_0)

WindowsHardware.jvm_compareTo_1 <- function(this, hardwareInterface) {
        return(TRUE)
}
JR.defineMethod(WindowsHardware.jclass, "jm_compareTo_1", WindowsHardware.jvm_compareTo_1)

WindowsHardware.jvm_difference_1 <- function(this, hardwareInterface) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(WindowsHardware.jclass, "jm_difference_1", WindowsHardware.jvm_difference_1)



