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
# package org.allbinary.business.installer

#Warning you must have sql root access
DynamicInitDb.jclass <- JR.newClass("DynamicInitDb", function() InitDb.jclass, function() list(),
    list(), FALSE)
DynamicInitDb.jclinitDone <- FALSE
DynamicInitDb.jclinit <- function() {
    if (!DynamicInitDb.jclinitDone) {
        DynamicInitDb.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DynamicInitDb.jfields <- function(this) {
    invisible(NULL)
}

DynamicInitDb.jinit_1 <- function(this, abeClientInformation) {
    InitDb.jinit_0(this)
    DynamicInitDb.jfields(this)
        JR.send(this, "jm_setHelper_1", InitDbHelperFactory.jm_getInstance_1(abeClientInformation))
    invisible(this)
}
DynamicInitDb.jnew_1 <- function(jp1) { this <- JR.newObject(DynamicInitDb.jclass); DynamicInitDb.jinit_1(this, jp1); this }

DynamicInitDb.jinit_2 <- function(this, abeClientInformation, databaseConnectionInfoInterface) {
    InitDb.jinit_0(this)
    DynamicInitDb.jfields(this)
        JR.send(this, "jm_setHelper_1", InitDbHelperFactory.jm_getInstance_2(abeClientInformation, databaseConnectionInfoInterface))
    invisible(this)
}
DynamicInitDb.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DynamicInitDb.jclass); DynamicInitDb.jinit_2(this, jp1, jp2); this }



