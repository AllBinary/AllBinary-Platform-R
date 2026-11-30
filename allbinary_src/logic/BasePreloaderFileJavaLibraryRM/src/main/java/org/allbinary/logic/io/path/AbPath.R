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
# package org.allbinary.logic.io.path

AbPath.jclass <- JR.newClass("AbPath", function() JObject.jclass, function() list(),
    list(commonSeps = NULL, abPathData = NULL, abPathUtil = NULL, EMPTY_STRING = NULL, schema = NULL, path = NULL, nameP = NULL, hasSchemaP = FALSE, numberOfSeps = 0), FALSE)
AbPath.jcell_NETWORK_SEP <- NULL
AbPath.jclinitDone <- FALSE
AbPath.jclinit <- function() {
    if (!AbPath.jclinitDone) {
        AbPath.jclinitDone <<- TRUE
        AbPath.jcell_NETWORK_SEP <<- ":/"
    }
    invisible(NULL)
}
AbPath.jstatic_NETWORK_SEP <- function() { AbPath.jclinit(); AbPath.jcell_NETWORK_SEP }
AbPath.jsetstatic_NETWORK_SEP <- function(jvalue) { AbPath.jclinit(); AbPath.jcell_NETWORK_SEP <<- jvalue; invisible(jvalue) }

AbPath.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$abPathData <- AbPathData.jm_getInstance_0()
    this$abPathUtil <- PathUtil.jm_getInstance_0()
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$schema <- this$EMPTY_STRING
    this$path <- this$EMPTY_STRING
    this$nameP <- this$EMPTY_STRING
    this$hasSchemaP <- FALSE
    this$numberOfSeps <- 0
    invisible(NULL)
}

AbPath.jinit_2 <- function(this, aPath, name) {
    JObject.jinit_0(this)
    AbPath.jfields(this)
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aPath)) {
            this$schema <- JR.send(this, "jm_getSchema_1", aPath)
            this$nameP <- name
            this$path <- JR.send(this$abPathUtil, "jm_adjustEnd_1", JR.send(this$abPathUtil, "jm_adjust_1", JR.send(this, "jm_getPathFromPath_1", aPath)))
        } else {
            JR.send(this, "jm_init_0")
            if (!JR.send(stringValidationUtil, "jm_isEmpty_1", name)) {
                this$nameP <- name
            }
        }
    invisible(this)
}
AbPath.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbPath.jclass); AbPath.jinit_2(this, jp1, jp2); this }

AbPath.jm_createAbPath_0 <- function() {
        jcaught1 <- tryCatch({
            EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            return(AbPath.jnew_2(EMPTY_STRING, EMPTY_STRING))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                ex <- jcaught1
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

AbPath.jvm_init_0 <- function(this) {
        this$schema <- this$EMPTY_STRING
        JR.send(this, "jm_setPath_1", JR.get(this$abPathData, "SEPARATOR"))
        this$nameP <- this$EMPTY_STRING
}
JR.defineMethod(AbPath.jclass, "jm_init_0", AbPath.jvm_init_0)

AbPath.jvm_getSchema_1 <- function(this, aPath) {
        beginIndex <- JR.indexOf(aPath, JR.get(this$commonSeps, "COLON"))
        if (beginIndex >= 0) {
            this$hasSchemaP <- TRUE
            return(JR.substring(aPath, 0, beginIndex))
        }
        this$hasSchemaP <- FALSE
        return(this$EMPTY_STRING)
}
JR.defineMethod(AbPath.jclass, "jm_getSchema_1", AbPath.jvm_getSchema_1)

AbPath.jvm_hasSchema_0 <- function(this) {
        return(this$hasSchemaP)
}
JR.defineMethod(AbPath.jclass, "jm_hasSchema_0", AbPath.jvm_hasSchema_0)

AbPath.jvm_getPathFromPath_1 <- function(this, aPath) {
        filePathData <- FilePathData.jm_getInstance_0()
        tempPath <- aPath
        if (!JR.send(this, "jm_hasSchema_0")) {
            tempPath <- JR.send(this$abPathUtil, "jm_adjustStart_1", tempPath)
        } else {
            beginIndex <- JR.indexOf(tempPath, JR.get(this$commonSeps, "COLON"))
            if (beginIndex >= 0) {
                beginIndex <- JR.i32(beginIndex + 1)
                while (JR.same(JR.charAt(tempPath, beginIndex), JR.get(this$abPathData, "SEPARATORCHAR")) || JR.same(JR.charAt(tempPath, beginIndex), JR.get(filePathData, "SEPARATORCHAR"))) {
                    beginIndex <- JR.i32(beginIndex + 1)
                    this$numberOfSeps <- JR.i32(this$numberOfSeps + 1)
                    if (this$numberOfSeps > 2) {
                        JR.throw(Exception.jnew_1("Should Not Have More Than Two Seps"))
                    }
                }
                tempPath <- JR.substring(tempPath, beginIndex, JR.length(tempPath))
            }
        }
        return(tempPath)
}
JR.defineMethod(AbPath.jclass, "jm_getPathFromPath_1", AbPath.jvm_getPathFromPath_1)

AbPath.jvm_setName_1 <- function(this, name) {
        this$nameP <- name
}
JR.defineMethod(AbPath.jclass, "jm_setName_1", AbPath.jvm_setName_1)

AbPath.jvm_getName_0 <- function(this) {
        return(this$nameP)
}
JR.defineMethod(AbPath.jclass, "jm_getName_0", AbPath.jvm_getName_0)

AbPath.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        if (JR.send(this, "jm_hasSchema_0")) {
            JR.send(stringBuffer, "jm_append_1", this$schema)
            JR.send(stringBuffer, "jm_append_1", AbPath.jstatic_NETWORK_SEP())
        }
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getPath_0"))
        JR.send(stringBuffer, "jm_append_1", this$nameP)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AbPath.jclass, "jm_toString_0", AbPath.jvm_toString_0)

AbPath.jvm_toFileSystemString_0 <- function(this) {
        if (JR.send(this, "jm_hasSchema_0")) {
            filePathData <- FilePathData.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$schema)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "COLON"))
            JR.send(stringBuffer, "jm_append_1", JR.get(filePathData, "PATH_START"))
            JR.send(stringBuffer, "jm_append_1", FilePathUtil.jm_adjust_1(JR.send(this, "jm_getPath_0")))
            JR.send(stringBuffer, "jm_append_1", this$nameP)
            return(JR.toString(stringBuffer))
        } else {
            return(JR.concat(JR.str(FilePathUtil.jm_adjust_1(JR.send(this, "jm_getPath_0"))), JR.str(this$nameP)))
        }
}
JR.defineMethod(AbPath.jclass, "jm_toFileSystemString_0", AbPath.jvm_toFileSystemString_0)

AbPath.jvm_getPath_0 <- function(this) {
        return(this$path)
}
JR.defineMethod(AbPath.jclass, "jm_getPath_0", AbPath.jvm_getPath_0)

AbPath.jvm_setPath_1 <- function(this, path) {
        this$path <- path
}
JR.defineMethod(AbPath.jclass, "jm_setPath_1", AbPath.jvm_setPath_1)



