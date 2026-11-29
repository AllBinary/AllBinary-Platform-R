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
# package org.allbinary.logic.system

SoftwareInformation.jclass <- JR.newClass("SoftwareInformation", function() JObject.jclass, function() list(),
    list(name = NULL, shortName = NULL, version = NULL), FALSE)
SoftwareInformation.jclinitDone <- FALSE
SoftwareInformation.jclinit <- function() {
    if (!SoftwareInformation.jclinitDone) {
        SoftwareInformation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SoftwareInformation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SoftwareInformation.jinit_3 <- function(this, name, version, shortName) {
    JObject.jinit_0(this)
    SoftwareInformation.jfields(this)
        this$name <- name
        this$version <- version
        this$shortName <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", shortName), "jm_append_1", KotlinUtil.jm_getShortName_0()))
    invisible(this)
}
SoftwareInformation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(SoftwareInformation.jclass); SoftwareInformation.jinit_3(this, jp1, jp2, jp3); this }

SoftwareInformation.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(SoftwareInformation.jclass, "jm_getName_0", SoftwareInformation.jvm_getName_0)

SoftwareInformation.jvm_getVersion_0 <- function(this) {
        return(this$version)
}
JR.defineMethod(SoftwareInformation.jclass, "jm_getVersion_0", SoftwareInformation.jvm_getVersion_0)

SoftwareInformation.jvm_toShortString_0 <- function(this) {
        return(this$shortName)
}
JR.defineMethod(SoftwareInformation.jclass, "jm_toShortString_0", SoftwareInformation.jvm_toShortString_0)

SoftwareInformation.jvm_toString_0 <- function(this) {
        NAME <- "Name: "
        VERSION <- "Version: "
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", NAME)
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", VERSION)
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getVersion_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(SoftwareInformation.jclass, "jm_toString_0", SoftwareInformation.jvm_toString_0)



