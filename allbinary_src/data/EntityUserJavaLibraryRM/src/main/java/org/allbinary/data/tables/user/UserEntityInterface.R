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
# package org.allbinary.data.tables.user

UserEntityInterface.jclass <- JR.newClass("UserEntityInterface", function() NULL, function() list(BasicDataTableInterface.jclass),
    list(), TRUE)
UserEntityInterface.jclinitDone <- FALSE
UserEntityInterface.jclinit <- function() {
    if (!UserEntityInterface.jclinitDone) {
        UserEntityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(UserEntityInterface.jclass, "jm_getAdministrators_0")
JR.declareMethod(UserEntityInterface.jclass, "jm_getStoreManagers_1")
JR.declareMethod(UserEntityInterface.jclass, "jm_getCustomers_0")
JR.declareMethod(UserEntityInterface.jclass, "jm_getUsersWithRole_1")
JR.declareMethod(UserEntityInterface.jclass, "jm_getUsers_1")
JR.declareMethod(UserEntityInterface.jclass, "jm_getUser_1")
JR.declareMethod(UserEntityInterface.jclass, "jm_login_2")
JR.declareMethod(UserEntityInterface.jclass, "jm_deleteWhere_2")
JR.declareMethod(UserEntityInterface.jclass, "jm_insert_1")
JR.declareMethod(UserEntityInterface.jclass, "jm_update_2")



