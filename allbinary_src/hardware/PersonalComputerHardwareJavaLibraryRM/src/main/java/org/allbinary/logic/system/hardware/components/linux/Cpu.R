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
# package org.allbinary.logic.system.hardware.components.linux

Cpu.jclass <- JR.newClass("Cpu", function() JObject.jclass, function() list(CpuInterface.jclass, HardwareComponentInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, CPUFILE = NULL, cpuHashMap = NULL), FALSE)
Cpu.jclinitDone <- FALSE
Cpu.jclinit <- function() {
    if (!Cpu.jclinitDone) {
        Cpu.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Cpu.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$CPUFILE <- "/proc/cpuinfo"
    invisible(NULL)
    invisible(NULL)
}

Cpu.jinit_1 <- function(this, filePath) {
    JObject.jinit_0(this)
    Cpu.jfields(this)
        JR.send(this, "jm_init_1", filePath)
    invisible(this)
}
Cpu.jnew_1 <- function(jp1) { this <- JR.newObject(Cpu.jclass); Cpu.jinit_1(this, jp1); this }

Cpu.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Cpu.jfields(this)
        JR.send(this, "jm_init_1", this$CPUFILE)
    invisible(this)
}
Cpu.jnew_0 <- function() { this <- JR.newObject(Cpu.jclass); Cpu.jinit_0(this); this }

Cpu.jvm_init_1 <- function(this, filePath) {
        lineNumberReader <- NULL
        jcaught1 <- tryCatch({
            JR.send(this, "jm_init_2", lineNumberReader, filePath)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
                JR.send(this$logUtil, "jm_put_4", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Cpu Data: "), "jm_append_1", JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Cpu.jclass, "jm_init_1", Cpu.jvm_init_1)

Cpu.jvm_init_2 <- function(this, lineNumberReader, filePath) {
        tryCatch({
            {
            fileReader <- FileReader.jnew_1(filePath)
            lineNumberReader <- LineNumberReader.jnew_1(fileReader)
            this$cpuHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            if (is.null(lineNumberReader)) {
                fileVector <- JR.send(SubDirectory.jm_getInstance_0(), "jm_search_2", filePath, AbFile.jm_createAbFile_1(JR.get(FilePathData.jm_getInstance_0(), "PATH_START")))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OS"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Cpu File BasicArrayList Size: "), "jm_appendint_1", JR.send(fileVector, "jm_size_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
                }
                if (!JR.send(fileVector, "jm_isEmpty_0")) {
                    file <- JR.send(fileVector, "jm_get_1", 0)
                    lineNumberReader <- LineNumberReader.jnew_1(FileReader.jnew_1(JR.send(file, "jm_getPath_0")))
                }
            }
            if (!is.null(lineNumberReader)) {
                nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
                while (!is.null(nextLine)) {
                    index <- JR.indexOf(nextLine, utf8ToInt(":"))
                    if (index >= 0) {
                        key <- JR.substring(nextLine, 0, index)
                        valueIndex <- JR.i32(index + 1)
                        value <- JR.substring(nextLine, valueIndex, JR.length(nextLine))
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_PROCESSOR())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_PROCESSOR(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_VENDORID())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_VENDORID(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_CPUFAMILY())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_CPUFAMILY(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_MODEL())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_MODEL(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_MODELNAME())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_MODELNAME(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_STEPPING())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_STEPPING(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_CPUMHZ())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_CPUMHZ(), value)
                        }
                        if (JR.indexOf(key, JR.toString(CpuInfo.jstatic_CACHESIZE())) >= 0) {
                            JR.send(this$cpuHashMap, "jm_put_2", CpuInfo.jstatic_CACHESIZE(), value)
                        }
                    }
                    nextLine <- JR.send(lineNumberReader, "jm_readLine_0")
                }
            }
        }
        }, finally = {
            if (!is.null(lineNumberReader)) {
                JR.send(lineNumberReader, "jm_close_0")
            }
        })
}
JR.defineMethod(Cpu.jclass, "jm_init_2", Cpu.jvm_init_2)

Cpu.jvm_getProcessor_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_PROCESSOR()))
}
JR.defineMethod(Cpu.jclass, "jm_getProcessor_0", Cpu.jvm_getProcessor_0)

Cpu.jvm_getVendorId_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_VENDORID()))
}
JR.defineMethod(Cpu.jclass, "jm_getVendorId_0", Cpu.jvm_getVendorId_0)

Cpu.jvm_getCpuFamily_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_CPUFAMILY()))
}
JR.defineMethod(Cpu.jclass, "jm_getCpuFamily_0", Cpu.jvm_getCpuFamily_0)

Cpu.jvm_getModel_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_MODEL()))
}
JR.defineMethod(Cpu.jclass, "jm_getModel_0", Cpu.jvm_getModel_0)

Cpu.jvm_getModelName_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_MODELNAME()))
}
JR.defineMethod(Cpu.jclass, "jm_getModelName_0", Cpu.jvm_getModelName_0)

Cpu.jvm_getStepping_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_STEPPING()))
}
JR.defineMethod(Cpu.jclass, "jm_getStepping_0", Cpu.jvm_getStepping_0)

Cpu.jvm_getCpuSpeed_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_CPUMHZ()))
}
JR.defineMethod(Cpu.jclass, "jm_getCpuSpeed_0", Cpu.jvm_getCpuSpeed_0)

Cpu.jvm_getCacheSize_0 <- function(this) {
        return(JR.send(this$cpuHashMap, "jm_get_1", CpuInfo.jstatic_CACHESIZE()))
}
JR.defineMethod(Cpu.jclass, "jm_getCacheSize_0", Cpu.jvm_getCacheSize_0)

Cpu.jvm_compareTo_1 <- function(this, jp1) {
}
JR.defineMethod(Cpu.jclass, "jm_compareTo_1", Cpu.jvm_compareTo_1)

Cpu.jvm_toString_0 <- function(this) {
        commonLabels <- CommonLabels.jm_getInstance_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        stringMaker <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_PROCESSOR())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getProcessor_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_VENDORID())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getVendorId_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_CPUFAMILY())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getCpuFamily_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_MODEL())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getModel_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_MODELNAME())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getModelName_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_STEPPING())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getStepping_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_CPUMHZ())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getCpuSpeed_0"))
        JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.toString(CpuInfo.jstatic_CACHESIZE())), "jm_append_1", JR.get(commonLabels, "COLON_SEP")), "jm_append_1", JR.send(this, "jm_getCacheSize_0"))
        return(JR.toString(stringMaker))
}
JR.defineMethod(Cpu.jclass, "jm_toString_0", Cpu.jvm_toString_0)



