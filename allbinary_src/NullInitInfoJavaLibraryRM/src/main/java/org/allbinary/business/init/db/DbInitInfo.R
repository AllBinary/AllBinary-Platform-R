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

#import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
DbInitInfo.jclass <- JR.newClass("DbInitInfo", function() DbConnectionInfo.jclass, function() list(),
    list(), FALSE)
DbInitInfo.jclinitDone <- FALSE
DbInitInfo.jclinit <- function() {
    if (!DbInitInfo.jclinitDone) {
        DbInitInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DbInitInfo.jfields <- function(this) {
    invisible(NULL)
}

DbInitInfo.jinit_2 <- function(this, initFileName, read) {
        DbConnectionInfo.jinit_0(this)
        DbInitInfo.jfields(this)
    invisible(this)
}
DbInitInfo.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DbInitInfo.jclass); DbInitInfo.jinit_2(this, jp1, jp2); this }

DbInitInfo.jvm_getUrl_0 <- function(this) {
        url <- JR.sendSuper(DbInitInfo.jclass, this, "jm_getUrl_0")
        PreLogUtil.jm_put_3(JR.concat("Url: ", JR.str(url)), this, "getUrl")
        return(url)
}
JR.defineMethod(DbInitInfo.jclass, "jm_getUrl_0", DbInitInfo.jvm_getUrl_0)

DbInitInfo.jvm_write_0 <- function(this) {
}
JR.defineMethod(DbInitInfo.jclass, "jm_write_0", DbInitInfo.jvm_write_0)

DbInitInfo.jvm_load_0 <- function(this) {
}
JR.defineMethod(DbInitInfo.jclass, "jm_load_0", DbInitInfo.jvm_load_0)

DbInitInfo.jvm_setHasRead_1 <- function(this, value) {
}
JR.defineMethod(DbInitInfo.jclass, "jm_setHasRead_1", DbInitInfo.jvm_setHasRead_1)



