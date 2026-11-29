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
# package org.allbinary.business.init.db

InitDbHelperFactory.jclass <- JR.newClass("InitDbHelperFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
InitDbHelperFactory.jcell_CLASSNAME <- NULL
InitDbHelperFactory.jclinitDone <- FALSE
InitDbHelperFactory.jclinit <- function() {
    if (!InitDbHelperFactory.jclinitDone) {
        InitDbHelperFactory.jclinitDone <<- TRUE
        InitDbHelperFactory.jcell_CLASSNAME <<- "org.allbinary.business.installer.InitDbCrypted"
    }
    invisible(NULL)
}
InitDbHelperFactory.jstatic_CLASSNAME <- function() { InitDbHelperFactory.jclinit(); InitDbHelperFactory.jcell_CLASSNAME }
InitDbHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { InitDbHelperFactory.jclinit(); InitDbHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }

InitDbHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

InitDbHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitDbHelperFactory.jfields(this)
    invisible(this)
}
InitDbHelperFactory.jnew_0 <- function() { this <- JR.newObject(InitDbHelperFactory.jclass); InitDbHelperFactory.jinit_0(this); this }

InitDbHelperFactory.jm_getInstance_2 <- function(abeClientInformation, databaseConnectionInfoInterface) {
        params <- JR.newArray(NULL, 1)
        classes <- JR.newArray(NULL, 1)
        JR.aset(classes, 0, "DatabaseConnectionInfoInterface")
        JR.aset(params, 0, databaseConnectionInfoInterface)
        anyType <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, InitDbHelperFactory.jstatic_CLASSNAME(), classes, params)
        return(anyType)
}

InitDbHelperFactory.jm_getInstance_1 <- function(abeClientInformation) {
        anyType <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, InitDbHelperFactory.jstatic_CLASSNAME(), NULL, NULL)
        return(anyType)
}



