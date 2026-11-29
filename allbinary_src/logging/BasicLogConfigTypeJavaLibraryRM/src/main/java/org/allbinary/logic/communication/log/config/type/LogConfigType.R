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
# package org.allbinary.logic.communication.log.config.type

LogConfigType.jclass <- JR.newClass("LogConfigType", function() JObject.jclass, function() list(),
    list(name = NULL, description = NULL), FALSE)
LogConfigType.jclinitDone <- FALSE
LogConfigType.jclinit <- function() {
    if (!LogConfigType.jclinitDone) {
        LogConfigType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogConfigType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LogConfigType.jinit_2 <- function(this, name, description) {
    JObject.jinit_0(this)
    LogConfigType.jfields(this)
        this$name <- name
        this$description <- description
    invisible(this)
}
LogConfigType.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LogConfigType.jclass); LogConfigType.jinit_2(this, jp1, jp2); this }

LogConfigType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(LogConfigType.jclass, "jm_getName_0", LogConfigType.jvm_getName_0)

LogConfigType.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(LogConfigType.jclass, "jm_getDescription_0", LogConfigType.jvm_getDescription_0)

LogConfigType.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(LogConfigType.jclass, "jm_setName_1", LogConfigType.jvm_setName_1)

LogConfigType.jvm_setDescription_1 <- function(this, value) {
        this$description <- value
}
JR.defineMethod(LogConfigType.jclass, "jm_setDescription_1", LogConfigType.jvm_setDescription_1)



