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
# package org.allbinary.logic.system.security.licensing.registration

RegistrationConfiguration.jclass <- JR.newClass("RegistrationConfiguration", function() JObject.jclass, function() list(),
    list(registrationCode = NULL, NAME = NULL), FALSE)
RegistrationConfiguration.jcell_SINGLETON <- NULL
RegistrationConfiguration.jclinitDone <- FALSE
RegistrationConfiguration.jclinit <- function() {
    if (!RegistrationConfiguration.jclinitDone) {
        RegistrationConfiguration.jclinitDone <<- TRUE
        RegistrationConfiguration.jcell_SINGLETON <<- RegistrationConfiguration.jnew_0()
    }
    invisible(NULL)
}
RegistrationConfiguration.jstatic_SINGLETON <- function() { RegistrationConfiguration.jclinit(); RegistrationConfiguration.jcell_SINGLETON }
RegistrationConfiguration.jsetstatic_SINGLETON <- function(jvalue) { RegistrationConfiguration.jclinit(); RegistrationConfiguration.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RegistrationConfiguration.jfields <- function(this) {
    this$registrationCode <- "No Registration Code"
    this$NAME <- "registrationid"
    invisible(NULL)
}

RegistrationConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RegistrationConfiguration.jfields(this)
    invisible(this)
}
RegistrationConfiguration.jnew_0 <- function() { this <- JR.newObject(RegistrationConfiguration.jclass); RegistrationConfiguration.jinit_0(this); this }

RegistrationConfiguration.jm_getInstance_0 <- function() {
        return(RegistrationConfiguration.jstatic_SINGLETON())
}

RegistrationConfiguration.jvm_read_0 <- function(this) {
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_read_0", RegistrationConfiguration.jvm_read_0)

RegistrationConfiguration.jvm_write_0 <- function(this) {
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_write_0", RegistrationConfiguration.jvm_write_0)

RegistrationConfiguration.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Registration Code: "), "jm_append_1", JR.send(this, "jm_getRegistrationCode_0"))))
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_toString_0", RegistrationConfiguration.jvm_toString_0)

RegistrationConfiguration.jvm_setRegistrationCode_1 <- function(this, registrationCode) {
        this$registrationCode <- registrationCode
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_setRegistrationCode_1", RegistrationConfiguration.jvm_setRegistrationCode_1)

RegistrationConfiguration.jvm_getRegistrationCode_0 <- function(this) {
        return(this$registrationCode)
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_getRegistrationCode_0", RegistrationConfiguration.jvm_getRegistrationCode_0)



