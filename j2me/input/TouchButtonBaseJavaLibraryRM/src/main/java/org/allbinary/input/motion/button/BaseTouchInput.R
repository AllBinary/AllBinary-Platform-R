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
# package org.allbinary.input.motion.button

BaseTouchInput.jclass <- JR.newClass("BaseTouchInput", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, basicArrayListUtil = NULL), FALSE)
BaseTouchInput.jclinitDone <- FALSE
BaseTouchInput.jclinit <- function() {
    if (!BaseTouchInput.jclinitDone) {
        BaseTouchInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseTouchInput.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

BaseTouchInput.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseTouchInput.jfields(this)
    invisible(this)
}
BaseTouchInput.jnew_0 <- function() { this <- JR.newObject(BaseTouchInput.jclass); BaseTouchInput.jinit_0(this); this }

BaseTouchInput.jvm_getList_0 <- function(this) {
        return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
}
JR.defineMethod(BaseTouchInput.jclass, "jm_getList_0", BaseTouchInput.jvm_getList_0)

BaseTouchInput.jvm_toString_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(BaseTouchInput.jclass, "jm_toString_0", BaseTouchInput.jvm_toString_0)



