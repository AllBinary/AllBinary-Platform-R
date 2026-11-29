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
# package org.allbinary.logic.system.hardware.android

AndroidHardware.jclass <- JR.newClass("AndroidHardware", function() JObject.jclass, function() list(HardwareInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, componentInterfaceVector = NULL, PROC_BUS_INPUT_DIRECTORY = NULL, DEVICES = NULL, MINHARDWARE = 0), FALSE)
AndroidHardware.jclinitDone <- FALSE
AndroidHardware.jclinit <- function() {
    if (!AndroidHardware.jclinitDone) {
        AndroidHardware.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidHardware.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$componentInterfaceVector <- BasicArrayListD.jnew_0()
    this$PROC_BUS_INPUT_DIRECTORY <- "/proc/bus/input/"
    this$DEVICES <- JR.concat(JR.str(this$PROC_BUS_INPUT_DIRECTORY), "devices/")
    this$MINHARDWARE <- 3
    invisible(NULL)
}

AndroidHardware.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidHardware.jfields(this)
        JR.send(this, "jm_init_1", this$DEVICES)
        size <- JR.send(this$componentInterfaceVector, "jm_size_0")
        if (size < this$MINHARDWARE) {
            JR.throw(Exception.jnew_1("Not Enough Data For A Valid License On Linux"))
        }
    invisible(this)
}
AndroidHardware.jnew_0 <- function() { this <- JR.newObject(AndroidHardware.jclass); AndroidHardware.jinit_0(this); this }

AndroidHardware.jvm_init_1 <- function(this, filePath) {
        lineNumberReader <- NullCloseable.jstatic_NULL_CLOSEABLE()
        tryCatch({
            jcaught1 <- tryCatch({
            lineNumberReader <- JR.send(this, "jm_get_1", filePath)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat("Hardware Data: ", JR.str(JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "INIT"), e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            if (!is.null(lineNumberReader)) {
                JR.send(lineNumberReader, "jm_close_0")
            }
        })
}
JR.defineMethod(AndroidHardware.jclass, "jm_init_1", AndroidHardware.jvm_init_1)

AndroidHardware.jvm_get_1 <- function(this, filePath) {
        this$componentInterfaceVector <- BasicArrayListD.jnew_0()
        pciFile <- FileReader.jnew_1(filePath)
        lineNumberReader <- LineNumberReader.jnew_1(pciFile)
        JR.send(this$logUtil, "jm_putF_3", "File Found", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
        while (!is.null(nextLine)) {
            nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
            JR.send(this$componentInterfaceVector, "jm_add_1", UnknownHardware.jnew_1(nextLine))
        }
        return(lineNumberReader)
}
JR.defineMethod(AndroidHardware.jclass, "jm_get_1", AndroidHardware.jvm_get_1)

AndroidHardware.jvm_getComponent_1 <- function(this, index) {
        return(JR.send(this$componentInterfaceVector, "jm_get_1", index))
}
JR.defineMethod(AndroidHardware.jclass, "jm_getComponent_1", AndroidHardware.jvm_getComponent_1)

AndroidHardware.jvm_toString_0 <- function(this) {
        stringBuilder <- StringMaker.jnew_0()
        size <- JR.send(this$componentInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            componentInterface <- JR.send(this$componentInterfaceVector, "jm_get_1", index)
            JR.send(stringBuilder, "jm_append_1", JR.toString(componentInterface))
            JR.send(stringBuilder, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuilder))
}
JR.defineMethod(AndroidHardware.jclass, "jm_toString_0", AndroidHardware.jvm_toString_0)

AndroidHardware.jvm_compareTo_1 <- function(this, hardwareInterface) {
        return(TRUE)
}
JR.defineMethod(AndroidHardware.jclass, "jm_compareTo_1", AndroidHardware.jvm_compareTo_1)

AndroidHardware.jvm_difference_1 <- function(this, hardwareInterface) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(AndroidHardware.jclass, "jm_difference_1", AndroidHardware.jvm_difference_1)



