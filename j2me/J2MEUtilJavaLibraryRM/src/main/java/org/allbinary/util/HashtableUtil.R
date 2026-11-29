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
# package org.allbinary.util

HashtableUtil.jclass <- JR.newClass("HashtableUtil", function() JObject.jclass, function() list(),
    list(enumerationUtil = NULL), FALSE)
HashtableUtil.jcell_instance <- NULL
HashtableUtil.jclinitDone <- FALSE
HashtableUtil.jclinit <- function() {
    if (!HashtableUtil.jclinitDone) {
        HashtableUtil.jclinitDone <<- TRUE
        HashtableUtil.jcell_instance <<- HashtableUtil.jnew_0()
    }
    invisible(NULL)
}
HashtableUtil.jstatic_instance <- function() { HashtableUtil.jclinit(); HashtableUtil.jcell_instance }
HashtableUtil.jsetstatic_instance <- function(jvalue) { HashtableUtil.jclinit(); HashtableUtil.jcell_instance <<- jvalue; invisible(jvalue) }

HashtableUtil.jfields <- function(this) {
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    invisible(NULL)
}
HashtableUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HashtableUtil.jfields(this)
    invisible(this)
}
HashtableUtil.jnew_0 <- function() { this <- JR.newObject(HashtableUtil.jclass); HashtableUtil.jinit_0(this); this }

HashtableUtil.jm_getInstance_0 <- function() {
        return(HashtableUtil.jstatic_instance())
}

HashtableUtil.jvm_putAll_2 <- function(this, fromHashtable, hashtable) {
        enumeration <- JR.send(fromHashtable, "jm_keys_0")
        keyCanBeNull <- NULL
        valueCanBeNull <- NULL
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            keyCanBeNull <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
            valueCanBeNull <- JR.send(hashtable, "jm_get_1", keyCanBeNull)
            if (is.null(valueCanBeNull)) {
                invisible(NULL)
            } else {
                JR.send(hashtable, "jm_put_2", keyCanBeNull, valueCanBeNull)
            }
        }
}
JR.defineMethod(HashtableUtil.jclass, "jm_putAll_2", HashtableUtil.jvm_putAll_2)

HashtableUtil.jvm_getKeysAsArray_1 <- function(this, hashtable) {
        objectArray <- JR.newArray(NULL, JR.send(hashtable, "jm_size_0"))
        index <- 0
        enumeration <- JR.send(hashtable, "jm_keys_0")
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            JR.aset(objectArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration))
        }
        return(objectArray)
}
JR.defineMethod(HashtableUtil.jclass, "jm_getKeysAsArray_1", HashtableUtil.jvm_getKeysAsArray_1)

HashtableUtil.jvm_getKeysAsList_1 <- function(this, hashtable) {
        list <- BasicArrayListS.jnew_1(JR.send(hashtable, "jm_size_0"))
        enumeration <- JR.send(hashtable, "jm_keys_0")
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            JR.send(list, "jm_add_1", JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration))
        }
        return(list)
}
JR.defineMethod(HashtableUtil.jclass, "jm_getKeysAsList_1", HashtableUtil.jvm_getKeysAsList_1)



