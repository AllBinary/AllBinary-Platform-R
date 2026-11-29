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
# package org.allbinary.business.context.configuration

ContextConfigurationInterfaceFactory.jclass <- JR.newClass("ContextConfigurationInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ContextConfigurationInterfaceFactory.jcell_instance <- NULL
ContextConfigurationInterfaceFactory.jclinitDone <- FALSE
ContextConfigurationInterfaceFactory.jclinit <- function() {
    if (!ContextConfigurationInterfaceFactory.jclinitDone) {
        ContextConfigurationInterfaceFactory.jclinitDone <<- TRUE
        ContextConfigurationInterfaceFactory.jcell_instance <<- ContextConfigurationInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
ContextConfigurationInterfaceFactory.jstatic_instance <- function() { ContextConfigurationInterfaceFactory.jclinit(); ContextConfigurationInterfaceFactory.jcell_instance }
ContextConfigurationInterfaceFactory.jsetstatic_instance <- function(jvalue) { ContextConfigurationInterfaceFactory.jclinit(); ContextConfigurationInterfaceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ContextConfigurationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

ContextConfigurationInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ContextConfigurationInterfaceFactory.jfields(this)
    invisible(this)
}
ContextConfigurationInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(ContextConfigurationInterfaceFactory.jclass); ContextConfigurationInterfaceFactory.jinit_0(this); this }

ContextConfigurationInterfaceFactory.jm_getInstance_0 <- function() {
        return(ContextConfigurationInterfaceFactory.jstatic_instance())
}

ContextConfigurationInterfaceFactory.jvm_getInstance_1 <- function(this, jp1) {
}
JR.defineMethod(ContextConfigurationInterfaceFactory.jclass, "jm_getInstance_1", ContextConfigurationInterfaceFactory.jvm_getInstance_1)



