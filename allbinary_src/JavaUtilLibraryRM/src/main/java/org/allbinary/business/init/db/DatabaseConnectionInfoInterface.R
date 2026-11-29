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

DatabaseConnectionInfoInterface.jclass <- JR.newClass("DatabaseConnectionInfoInterface", function() NULL, function() list(),
    list(), TRUE)
DatabaseConnectionInfoInterface.jclinitDone <- FALSE
DatabaseConnectionInfoInterface.jclinit <- function() {
    if (!DatabaseConnectionInfoInterface.jclinitDone) {
        DatabaseConnectionInfoInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getUrl_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getJdbcDriver_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getName_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getUserName_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getPassword_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getHost_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getSchema_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getServer_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getPort_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setJdbcDriver_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setName_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setUserName_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setPassword_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setSchema_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setServer_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_setPort_1")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getUserNameKey_0")
JR.declareMethod(DatabaseConnectionInfoInterface.jclass, "jm_getPasswordKey_0")



