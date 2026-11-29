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

ServiceClientInformationInterfaceFactory.jclass <- JR.newClass("ServiceClientInformationInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ServiceClientInformationInterfaceFactory.jcell_instance <- NULL
ServiceClientInformationInterfaceFactory.jclinitDone <- FALSE
ServiceClientInformationInterfaceFactory.jclinit <- function() {
    if (!ServiceClientInformationInterfaceFactory.jclinitDone) {
        ServiceClientInformationInterfaceFactory.jclinitDone <<- TRUE
        ServiceClientInformationInterfaceFactory.jcell_instance <<- TestClientInformation.jnew_0()
    }
    invisible(NULL)
}
ServiceClientInformationInterfaceFactory.jstatic_instance <- function() { ServiceClientInformationInterfaceFactory.jclinit(); ServiceClientInformationInterfaceFactory.jcell_instance }
ServiceClientInformationInterfaceFactory.jsetstatic_instance <- function(jvalue) { ServiceClientInformationInterfaceFactory.jclinit(); ServiceClientInformationInterfaceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ServiceClientInformationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}
ServiceClientInformationInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ServiceClientInformationInterfaceFactory.jfields(this)
    invisible(this)
}
ServiceClientInformationInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(ServiceClientInformationInterfaceFactory.jclass); ServiceClientInformationInterfaceFactory.jinit_0(this); this }

ServiceClientInformationInterfaceFactory.jm_getInstance_0 <- function() {
        return(ServiceClientInformationInterfaceFactory.jstatic_instance())
}



