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
# package org.allbinary.logic.io

AbIOSystem.jclass <- JR.newClass("AbIOSystem", function() JObject.jclass, function() list(),
    list(type = NULL), FALSE)
AbIOSystem.jcell_instance <- NULL
AbIOSystem.jclinitDone <- FALSE
AbIOSystem.jclinit <- function() {
    if (!AbIOSystem.jclinitDone) {
        AbIOSystem.jclinitDone <<- TRUE
        AbIOSystem.jcell_instance <<- AbIOSystem.jnew_0()
    }
    invisible(NULL)
}
AbIOSystem.jstatic_instance <- function() { AbIOSystem.jclinit(); AbIOSystem.jcell_instance }
AbIOSystem.jsetstatic_instance <- function(jvalue) { AbIOSystem.jclinit(); AbIOSystem.jcell_instance <<- jvalue; invisible(jvalue) }

AbIOSystem.jfields <- function(this) {
    this$type <- "java.io"
    invisible(NULL)
}
AbIOSystem.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbIOSystem.jfields(this)
    invisible(this)
}
AbIOSystem.jnew_0 <- function() { this <- JR.newObject(AbIOSystem.jclass); AbIOSystem.jinit_0(this); this }

AbIOSystem.jm_getInstance_0 <- function() {
        return(AbIOSystem.jstatic_instance())
}

AbIOSystem.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(AbIOSystem.jclass, "jm_getType_0", AbIOSystem.jvm_getType_0)

AbIOSystem.jvm_isType_1 <- function(this, type) {
        if (JR.same(JR.compareTo(this$type, type), 0)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AbIOSystem.jclass, "jm_isType_1", AbIOSystem.jvm_isType_1)



