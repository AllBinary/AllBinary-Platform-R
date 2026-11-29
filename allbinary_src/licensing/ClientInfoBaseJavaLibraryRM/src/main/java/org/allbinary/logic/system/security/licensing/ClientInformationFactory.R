# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

ClientInformationFactory.jclass <- JR.newClass("ClientInformationFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ClientInformationFactory.jclinitDone <- FALSE
ClientInformationFactory.jclinit <- function() {
    if (!ClientInformationFactory.jclinitDone) {
        ClientInformationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ClientInformationFactory.jfields <- function(this) {
    invisible(NULL)
}
ClientInformationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ClientInformationFactory.jfields(this)
    invisible(this)
}
ClientInformationFactory.jnew_0 <- function() { this <- JR.newObject(ClientInformationFactory.jclass); ClientInformationFactory.jinit_0(this); this }

ClientInformationFactory.jvm_getInstance_0 <- function(this) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "NOT_IMPLEMENTED"), this, JR.get(commonStrings, "GET_INSTANCE"))
        stringUtil <- StringUtil.jm_getInstance_0()
        return(ClientInformation.jnew_4(JR.get(stringUtil, "NULL_STRING"), JR.get(stringUtil, "NULL_STRING"), JR.get(stringUtil, "NULL_STRING"), JR.get(stringUtil, "NULL_STRING")))
}
JR.defineMethod(ClientInformationFactory.jclass, "jm_getInstance_0", ClientInformationFactory.jvm_getInstance_0)



