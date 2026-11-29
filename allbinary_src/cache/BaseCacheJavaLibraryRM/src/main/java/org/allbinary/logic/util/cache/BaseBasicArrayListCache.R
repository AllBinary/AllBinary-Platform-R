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

BaseBasicArrayListCache.jclass <- JR.newClass("BaseBasicArrayListCache", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
BaseBasicArrayListCache.jclinitDone <- FALSE
BaseBasicArrayListCache.jclinit <- function() {
    if (!BaseBasicArrayListCache.jclinitDone) {
        BaseBasicArrayListCache.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseBasicArrayListCache.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
BaseBasicArrayListCache.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseBasicArrayListCache.jfields(this)
    invisible(this)
}
BaseBasicArrayListCache.jnew_0 <- function() { this <- JR.newObject(BaseBasicArrayListCache.jclass); BaseBasicArrayListCache.jinit_0(this); this }

BaseBasicArrayListCache.jvm_log_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "S: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$list, "jm_size_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BaseBasicArrayListCache.jclass, "jm_log_0", BaseBasicArrayListCache.jvm_log_0)



