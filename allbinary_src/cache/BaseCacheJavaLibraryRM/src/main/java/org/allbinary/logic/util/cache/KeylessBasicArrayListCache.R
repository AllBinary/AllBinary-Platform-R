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
# package org.allbinary.logic.util.cache

KeylessBasicArrayListCache.jclass <- JR.newClass("KeylessBasicArrayListCache", function() IndexedBasicArrayListCache.jclass, function() list(),
    list(logUtil = NULL, basicArrayListUtil = NULL), FALSE)
KeylessBasicArrayListCache.jclinitDone <- FALSE
KeylessBasicArrayListCache.jclinit <- function() {
    if (!KeylessBasicArrayListCache.jclinitDone) {
        KeylessBasicArrayListCache.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeylessBasicArrayListCache.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

KeylessBasicArrayListCache.jinit_0 <- function(this) {
    IndexedBasicArrayListCache.jinit_0(this)
    KeylessBasicArrayListCache.jfields(this)
    invisible(this)
}
KeylessBasicArrayListCache.jnew_0 <- function() { this <- JR.newObject(KeylessBasicArrayListCache.jclass); KeylessBasicArrayListCache.jinit_0(this); this }

KeylessBasicArrayListCache.jvm_get_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (this$index >= JR.send(this$list, "jm_size_0")) {
                JR.send(this, "jm_addDefault_0")
            }
            list <- JR.send(this, "jm_getAt_1", { jvalue <- this$index; this$index <- JR.i32(jvalue + 1); jvalue })
            return(list)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET"), e)
            return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(KeylessBasicArrayListCache.jclass, "jm_get_0", KeylessBasicArrayListCache.jvm_get_0)

KeylessBasicArrayListCache.jvm_clear_0 <- function(this) {
        JR.sendSuper(KeylessBasicArrayListCache.jclass, this, "jm_clear_0")
        basicArrayList <- NULL
        {
            index <- JR.i32(JR.send(this$list, "jm_size_0") - 1)
            while (index >= 0) {
            basicArrayList <- (JR.aget(JR.get(this$list, "objectArray"), index))
            JR.send(basicArrayList, "jm_clear_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(KeylessBasicArrayListCache.jclass, "jm_clear_0", KeylessBasicArrayListCache.jvm_clear_0)

KeylessBasicArrayListCache.jvm_log_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "S: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$list, "jm_size_0"))
        S_LABEL <- " s: "
        basicArrayList <- NULL
        {
            index <- JR.i32(JR.send(this$list, "jm_size_0") - 1)
            while (index >= 0) {
            JR.send(stringBuffer, "jm_append_1", S_LABEL)
            basicArrayList <- (JR.aget(JR.get(this$list, "objectArray"), index))
            JR.send(stringBuffer, "jm_appendint_1", JR.send(basicArrayList, "jm_size_0"))
                index <- JR.i32(index - 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(KeylessBasicArrayListCache.jclass, "jm_log_0", KeylessBasicArrayListCache.jvm_log_0)



