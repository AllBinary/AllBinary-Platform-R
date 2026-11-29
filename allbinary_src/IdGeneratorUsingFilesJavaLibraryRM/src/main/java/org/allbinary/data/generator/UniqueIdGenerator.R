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
# package org.allbinary.data.generator

UniqueIdGenerator.jclass <- JR.newClass("UniqueIdGenerator", function() JObject.jclass, function() list(IdGeneratorInterface.jclass),
    list(logUtil = NULL, newFile = NULL, id = 0), FALSE)
UniqueIdGenerator.jcell_EXT <- NULL
UniqueIdGenerator.jclinitDone <- FALSE
UniqueIdGenerator.jclinit <- function() {
    if (!UniqueIdGenerator.jclinitDone) {
        UniqueIdGenerator.jclinitDone <<- TRUE
        UniqueIdGenerator.jcell_EXT <<- ".unq"
    }
    invisible(NULL)
}
UniqueIdGenerator.jstatic_EXT <- function() { UniqueIdGenerator.jclinit(); UniqueIdGenerator.jcell_EXT }
UniqueIdGenerator.jsetstatic_EXT <- function(jvalue) { UniqueIdGenerator.jclinit(); UniqueIdGenerator.jcell_EXT <<- jvalue; invisible(jvalue) }

UniqueIdGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$id <- 0
    invisible(NULL)
}

UniqueIdGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UniqueIdGenerator.jfields(this)
    invisible(this)
}
UniqueIdGenerator.jnew_0 <- function() { this <- JR.newObject(UniqueIdGenerator.jclass); UniqueIdGenerator.jinit_0(this); this }

UniqueIdGenerator.jvm_initialize_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.send(this$newFile, "jm_createNewFile_0")
            idData <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", this$newFile)
            JR.send(idData, "jm_writeLong_1", value)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "initialize", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UniqueIdGenerator.jclass, "jm_initialize_1", UniqueIdGenerator.jvm_initialize_1)

UniqueIdGenerator.jvm_setFile_2 <- function(this, filePathName, name) {
        this$newFile <- AbFile.jm_createAbFile_1(filePathName)
}
JR.defineMethod(UniqueIdGenerator.jclass, "jm_setFile_2", UniqueIdGenerator.jvm_setFile_2)

UniqueIdGenerator.jvm_getNext_0 <- function(this) {
        idData <- NULL
        idOutData <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            idFile <- AbFileInputStream.jm_createFromAbFile_1(this$newFile)
            idData <- AbDataInputStream.jnew_1(idFile)
            this$id <- JR.send(idData, "jm_readLong_0")
            idOutFile <- AbFileOutputStream.jm_createFromAbFile_1(this$newFile)
            idOutData <- AbDataOutputStream.jnew_1(idOutFile)
            JR.send(idOutData, "jm_writeLong_1", JR.i64(this$id + 1))
            idLong <- this$id
            return(JR.toString(idLong))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getNext", e)
            }
            return("Error")
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", idData)
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", idOutData)
        })
}
JR.defineMethod(UniqueIdGenerator.jclass, "jm_getNext_0", UniqueIdGenerator.jvm_getNext_0)



