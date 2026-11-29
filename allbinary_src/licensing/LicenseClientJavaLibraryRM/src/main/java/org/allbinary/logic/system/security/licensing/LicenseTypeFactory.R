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
# package org.allbinary.logic.system.security.licensing

LicenseTypeFactory.jclass <- JR.newClass("LicenseTypeFactory", function() JObject.jclass, function() list(),
    list(UNKNOWN = NULL, DEMO = NULL, NORMAL = NULL), FALSE)
LicenseTypeFactory.jcell_instance <- NULL
LicenseTypeFactory.jclinitDone <- FALSE
LicenseTypeFactory.jclinit <- function() {
    if (!LicenseTypeFactory.jclinitDone) {
        LicenseTypeFactory.jclinitDone <<- TRUE
        LicenseTypeFactory.jcell_instance <<- LicenseTypeFactory.jnew_0()
    }
    invisible(NULL)
}
LicenseTypeFactory.jstatic_instance <- function() { LicenseTypeFactory.jclinit(); LicenseTypeFactory.jcell_instance }
LicenseTypeFactory.jsetstatic_instance <- function(jvalue) { LicenseTypeFactory.jclinit(); LicenseTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseTypeFactory.jfields <- function(this) {
    this$UNKNOWN <- LicenseType.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "UNKNOWN"))
    this$DEMO <- LicenseType.jnew_1("Demo")
    this$NORMAL <- LicenseType.jnew_1("Normal")
    invisible(NULL)
}
LicenseTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseTypeFactory.jfields(this)
    invisible(this)
}
LicenseTypeFactory.jnew_0 <- function() { this <- JR.newObject(LicenseTypeFactory.jclass); LicenseTypeFactory.jinit_0(this); this }

LicenseTypeFactory.jm_getInstance_0 <- function() {
        return(LicenseTypeFactory.jstatic_instance())
}

LicenseTypeFactory.jvm_getInstance_1 <- function(this, name) {
        if (JR.send(JR.send(this$DEMO, "jm_getName_0"), "jm_compareTo_1", name) == 0) {
            return(this$DEMO)
        } else if (JR.send(JR.send(this$NORMAL, "jm_getName_0"), "jm_compareTo_1", name) == 0) {
            return(this$NORMAL)
        }
        return(this$UNKNOWN)
}
JR.defineMethod(LicenseTypeFactory.jclass, "jm_getInstance_1", LicenseTypeFactory.jvm_getInstance_1)



