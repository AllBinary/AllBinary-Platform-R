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

LinuxHardware.jclass <- JR.newClass("LinuxHardware", function() JObject.jclass, function() list(HardwareInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, componentInterfaceVector = NULL, videoInterfaceVector = NULL, hardDriveControllerInterfaceVector = NULL, cpuInterfaceVector = NULL, usbInterfaceVector = NULL, ethernetInterfaceVector = NULL, multimediaInterfaceVector = NULL, fireWireInterfaceVector = NULL, bridgeInterfaceVector = NULL, hardDriveInterfaceVector = NULL, macInterfaceVector = NULL, monitorInterfaceVector = NULL, NAME = NULL, MINHARDWARE = 0), FALSE)
LinuxHardware.jcell_PCIFILE <- NULL
LinuxHardware.jclinitDone <- FALSE
LinuxHardware.jclinit <- function() {
    if (!LinuxHardware.jclinitDone) {
        LinuxHardware.jclinitDone <<- TRUE
        LinuxHardware.jcell_PCIFILE <<- "/proc/pci"
    }
    invisible(NULL)
}
LinuxHardware.jstatic_PCIFILE <- function() { LinuxHardware.jclinit(); LinuxHardware.jcell_PCIFILE }
LinuxHardware.jsetstatic_PCIFILE <- function(jvalue) { LinuxHardware.jclinit(); LinuxHardware.jcell_PCIFILE <<- jvalue; invisible(jvalue) }

LinuxHardware.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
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
    this$NAME <- "Linux Hardware Profile"
    this$MINHARDWARE <- 5
    invisible(NULL)
}

LinuxHardware.jinit_1 <- function(this, path) {
    JObject.jinit_0(this)
    LinuxHardware.jfields(this)
        JR.send(this, "jm_init_1", path)
    invisible(this)
}
LinuxHardware.jnew_1 <- function(jp1) { this <- JR.newObject(LinuxHardware.jclass); LinuxHardware.jinit_1(this, jp1); this }

LinuxHardware.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LinuxHardware.jfields(this)
        JR.send(this, "jm_init_1", LinuxHardware.jstatic_PCIFILE())
        if (JR.send(this$componentInterfaceVector, "jm_size_0") < this$MINHARDWARE) {
            JR.throw(Exception.jnew_1("Not Enough Data For A Valid License On Linux"))
        }
        cpu <- Cpu.jnew_0()
        if (!is.null(cpu)) {
            JR.send(this$cpuInterfaceVector, "jm_add_1", cpu)
            JR.send(this$componentInterfaceVector, "jm_add_1", cpu)
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Hardware Data: ", JR.str(JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
LinuxHardware.jnew_0 <- function() { this <- JR.newObject(LinuxHardware.jclass); LinuxHardware.jinit_0(this); this }

LinuxHardware.jvm_init_1 <- function(this, filePath) {
        lineNumberReader <- NULL
        jcaught1 <- tryCatch({
            JR.send(this, "jm_init_2", lineNumberReader, filePath)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Hardware Data: ", JR.str(JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LinuxHardware.jclass, "jm_init_1", LinuxHardware.jvm_init_1)

LinuxHardware.jvm_init_2 <- function(this, lineNumberReader, filePath) {
        tryCatch({
            {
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
            pciFile <- FileReader.jnew_1(filePath)
            lineNumberReader <- LineNumberReader.jnew_1(pciFile)
            if (is.null(lineNumberReader)) {
                fileVector <- JR.send(SubDirectory.jm_getInstance_0(), "jm_search_2", filePath, AbFile.jm_createAbFile_1(JR.get(FilePathData.jm_getInstance_0(), "PATH_START")))
                if (!JR.send(fileVector, "jm_isEmpty_0")) {
                    file <- JR.send(fileVector, "jm_get_1", 0)
                    lineNumberReader <- LineNumberReader.jnew_1(FileReader.jnew_1(JR.send(file, "jm_getPath_0")))
                }
                if (is.null(lineNumberReader)) {
                    JR.throw(Exception.jnew_1("No Linux File Data"))
                }
            }
            if (!is.null(lineNumberReader)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
                    JR.send(this$logUtil, "jm_putF_3", "PCI File Found", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
                }
                nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
                while (!is.null(nextLine)) {
                    if (JR.send(this, "jm_isNextHardware_1", nextLine)) {
                        break
                    }
                    nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
                }
                while (JR.send(this, "jm_isNextHardware_1", nextLine)) {
                    componentData <- StringMaker.jnew_0()
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat("Found Hardware Device: ", JR.str(JR.send(this$componentInterfaceVector, "jm_size_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
                    }
                    JR.send(componentData, "jm_append_1", nextLine)
                    JR.send(componentData, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                    nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
                    componentType <- JR.send(PCComponentFactory.jm_getInstance_0(), "jm_getComponentType_1", nextLine)
                    while (TRUE) {
                        JR.send(componentData, "jm_append_1", nextLine)
                        JR.send(componentData, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                        nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
                        if (is.null(nextLine) || JR.send(this, "jm_isNextHardware_1", nextLine)) {
                            break
                        }
                    }
                    componentInterface <- JR.send(PCComponentFactory.jm_getInstance_0(), "jm_getInstance_2", componentType, JR.toString(componentData))
                    if (!is.null(componentInterface)) {
                        JR.send(this$componentInterfaceVector, "jm_add_1", componentInterface)
                    }
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Could not load PCI File", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
                }
            }
            JR.send(lineNumberReader, "jm_close_0")
        }
        }, finally = {
            if (!is.null(lineNumberReader)) {
                JR.send(lineNumberReader, "jm_close_0")
            }
        })
}
JR.defineMethod(LinuxHardware.jclass, "jm_init_2", LinuxHardware.jvm_init_2)

LinuxHardware.jvm_getMultimedia_1 <- function(this, index) {
        return(JR.send(this$multimediaInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getMultimedia_1", LinuxHardware.jvm_getMultimedia_1)

LinuxHardware.jvm_getBridge_1 <- function(this, index) {
        return(JR.send(this$bridgeInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getBridge_1", LinuxHardware.jvm_getBridge_1)

LinuxHardware.jvm_getCpu_1 <- function(this, index) {
        return(JR.send(this$cpuInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getCpu_1", LinuxHardware.jvm_getCpu_1)

LinuxHardware.jvm_getEthernet_1 <- function(this, index) {
        return(JR.send(this$ethernetInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getEthernet_1", LinuxHardware.jvm_getEthernet_1)

LinuxHardware.jvm_getFireWire_1 <- function(this, index) {
        return(JR.send(this$fireWireInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getFireWire_1", LinuxHardware.jvm_getFireWire_1)

LinuxHardware.jvm_getHardDriveController_1 <- function(this, index) {
        return(JR.send(this$hardDriveControllerInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getHardDriveController_1", LinuxHardware.jvm_getHardDriveController_1)

LinuxHardware.jvm_getHardDrive_1 <- function(this, index) {
        return(JR.send(this$hardDriveInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getHardDrive_1", LinuxHardware.jvm_getHardDrive_1)

LinuxHardware.jvm_getMachineAccessControlAddress_1 <- function(this, index) {
        return(JR.send(this$macInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getMachineAccessControlAddress_1", LinuxHardware.jvm_getMachineAccessControlAddress_1)

LinuxHardware.jvm_getMonitor_1 <- function(this, index) {
        return(JR.send(this$monitorInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getMonitor_1", LinuxHardware.jvm_getMonitor_1)

LinuxHardware.jvm_getUsb_1 <- function(this, index) {
        return(JR.send(this$usbInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getUsb_1", LinuxHardware.jvm_getUsb_1)

LinuxHardware.jvm_getVideo_1 <- function(this, index) {
        return(JR.send(this$videoInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getVideo_1", LinuxHardware.jvm_getVideo_1)

LinuxHardware.jvm_getComponent_1 <- function(this, index) {
        return(JR.send(this$componentInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(LinuxHardware.jclass, "jm_getComponent_1", LinuxHardware.jvm_getComponent_1)

LinuxHardware.jvm_toString_0 <- function(this) {
        hardwareBuffer <- StringMaker.jnew_0()
        size <- JR.send(this$componentInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            componentInterface <- JR.send(this$componentInterfaceVector, "jm_get_1", index)
            JR.send(hardwareBuffer, "jm_append_1", "Component ")
            JR.send(hardwareBuffer, "jm_appendint_1", index)
            JR.send(hardwareBuffer, "jm_append_1", ": \n")
            JR.send(hardwareBuffer, "jm_append_1", JR.toString(componentInterface))
            JR.send(hardwareBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(hardwareBuffer))
}
JR.defineMethod(LinuxHardware.jclass, "jm_toString_0", LinuxHardware.jvm_toString_0)

LinuxHardware.jvm_compareTo_1 <- function(this, hardwareInterface) {
        return(TRUE)
}
JR.defineMethod(LinuxHardware.jclass, "jm_compareTo_1", LinuxHardware.jvm_compareTo_1)

LinuxHardware.jvm_difference_1 <- function(this, hardwareInterface) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(LinuxHardware.jclass, "jm_difference_1", LinuxHardware.jvm_difference_1)

LinuxHardware.jvm_isNextHardware_1 <- function(this, nextLine) {
        if (!is.null(nextLine)) {
            index <- JR.indexOf(nextLine, "Bus")
            if (index >= 0 && index < 4) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(LinuxHardware.jclass, "jm_isNextHardware_1", LinuxHardware.jvm_isNextHardware_1)



