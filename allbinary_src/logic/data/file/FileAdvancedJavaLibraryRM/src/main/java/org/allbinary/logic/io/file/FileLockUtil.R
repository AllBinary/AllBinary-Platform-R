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
# package org.allbinary.logic.io.file

FileLockUtil.jclass <- JR.newClass("FileLockUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
FileLockUtil.jcell_instance <- NULL
FileLockUtil.jclinitDone <- FALSE
FileLockUtil.jclinit <- function() {
    if (!FileLockUtil.jclinitDone) {
        FileLockUtil.jclinitDone <<- TRUE
        FileLockUtil.jcell_instance <<- FileLockUtil.jnew_0()
    }
    invisible(NULL)
}
FileLockUtil.jstatic_instance <- function() { FileLockUtil.jclinit(); FileLockUtil.jcell_instance }
FileLockUtil.jsetstatic_instance <- function(jvalue) { FileLockUtil.jclinit(); FileLockUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FileLockUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

FileLockUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileLockUtil.jfields(this)
    invisible(this)
}
FileLockUtil.jnew_0 <- function() { this <- JR.newObject(FileLockUtil.jclass); FileLockUtil.jinit_0(this); this }

FileLockUtil.jm_getInstance_0 <- function() {
        return(FileLockUtil.jstatic_instance())
}

FileLockUtil.jvm_getAll_2 <- function(this, vector, isReturnOnFailure) {
        fileLockVector <- BasicArrayListD.jnew_0()
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            file <- JR.send(vector, "jm_get_1", index)
            fileLock <- JR.send(this, "jm_getLock_1", file)
            if (!is.null(fileLock)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("File Lock Obtained: ", JR.str(JR.send(file, "jm_getAbsolutePath_0"))), this, "getAll")
                JR.send(fileLockVector, "jm_add_1", fileLock)
            } else if (isReturnOnFailure) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Total Locks Obtained: ", JR.str(JR.send(fileLockVector, "jm_size_0"))), this, "getAll")
                return(fileLockVector)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Total Locks Obtained: ", JR.str(JR.send(fileLockVector, "jm_size_0"))), this, "getAll")
        return(fileLockVector)
}
JR.defineMethod(FileLockUtil.jclass, "jm_getAll_2", FileLockUtil.jvm_getAll_2)

FileLockUtil.jvm_getAllPossible_1 <- function(this, vector) {
        return(JR.send(this, "jm_getAll_2", vector, FALSE))
}
JR.defineMethod(FileLockUtil.jclass, "jm_getAllPossible_1", FileLockUtil.jvm_getAllPossible_1)

FileLockUtil.jvm_getAllOrNone_1 <- function(this, vector) {
        fileLockVector <- JR.send(this, "jm_getAll_2", vector, TRUE)
        if (JR.send(vector, "jm_size_0") != JR.send(fileLockVector, "jm_size_0")) {
            return(BasicArrayListD.jnew_0())
        } else {
            return(fileLockVector)
        }
}
JR.defineMethod(FileLockUtil.jclass, "jm_getAllOrNone_1", FileLockUtil.jvm_getAllOrNone_1)

FileLockUtil.jvm_getLock_1 <- function(this, jp1) {
}
JR.defineMethod(FileLockUtil.jclass, "jm_getLock_1", FileLockUtil.jvm_getLock_1)



