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
# package org.allbinary.system

#ActualPlatform
Memory.jclass <- JR.newClass("Memory", function() JObject.jclass, function() list(),
    list(), FALSE)
Memory.jclinitDone <- FALSE
Memory.jclinit <- function() {
    if (!Memory.jclinitDone) {
        Memory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Memory.jfields <- function(this) {
    invisible(NULL)
}
Memory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Memory.jfields(this)
    invisible(this)
}
Memory.jnew_0 <- function() { this <- JR.newObject(Memory.jclass); Memory.jinit_0(this); this }

Memory.jm_getInfo_0 <- function() {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}



