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
# package org.allbinary.business.context.modules.storefront.statistics.users

StoreFrontUsersStatistics.jclass <- JR.newClass("StoreFrontUsersStatistics", function() JObject.jclass, function() list(StoreFrontUsersStatisticsInterface.jclass),
    list(totalNumberOfUsers = NULL, totalUsersByRoleHashMap = NULL), FALSE)
StoreFrontUsersStatistics.jclinitDone <- FALSE
StoreFrontUsersStatistics.jclinit <- function() {
    if (!StoreFrontUsersStatistics.jclinitDone) {
        StoreFrontUsersStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontUsersStatistics.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFrontUsersStatistics.jinit_1 <- function(this, storeFrontInterface) {
    JObject.jinit_0(this)
    StoreFrontUsersStatistics.jfields(this)
        this$totalUsersByRoleHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        userEntityInterface <- UserEntityFactory.jm_getInstance_0()
        userVector <- JR.send(userEntityInterface, "jm_getCustomers_0")
        this$totalNumberOfUsers <- JR.send(userVector, "jm_size_0")
        size <- JR.send(userVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            userInterface <- JR.send(userVector, "jm_get_1", index)
            nextUserRole <- JR.send(userInterface, "jm_getRole_0")
            currentNumberOfUsersForRole <- JR.send(this, "jm_getNewTotal_1", nextUserRole)
            JR.send(this$totalUsersByRoleHashMap, "jm_put_2", nextUserRole, currentNumberOfUsersForRole)
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
StoreFrontUsersStatistics.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontUsersStatistics.jclass); StoreFrontUsersStatistics.jinit_1(this, jp1); this }

StoreFrontUsersStatistics.jvm_getNewTotal_1 <- function(this, userRole) {
        numberOfUsersForRoleLong <- JR.send(this$totalUsersByRoleHashMap, "jm_get_1", userRole)
        if (is.null(numberOfUsersForRoleLong)) {
            numberOfUsersForRoleLong <- 0
        }
        return(JR.i64(JR.send(numberOfUsersForRoleLong, "jm_longValue_0") + 1))
}
JR.defineMethod(StoreFrontUsersStatistics.jclass, "jm_getNewTotal_1", StoreFrontUsersStatistics.jvm_getNewTotal_1)

StoreFrontUsersStatistics.jvm_getNumberOfUsers_0 <- function(this) {
        return(this$totalNumberOfUsers)
}
JR.defineMethod(StoreFrontUsersStatistics.jclass, "jm_getNumberOfUsers_0", StoreFrontUsersStatistics.jvm_getNumberOfUsers_0)

StoreFrontUsersStatistics.jvm_getNumberOfUsersByRole_1 <- function(this, role) {
        totalForRole <- JR.send(this$totalUsersByRoleHashMap, "jm_get_1", role)
        return(totalForRole)
}
JR.defineMethod(StoreFrontUsersStatistics.jclass, "jm_getNumberOfUsersByRole_1", StoreFrontUsersStatistics.jvm_getNumberOfUsersByRole_1)

StoreFrontUsersStatistics.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(StoreFrontUsersStatisticsData.jm_getInstance_0(), "NUMBEROFUSERS"), JR.toString(JR.send(this, "jm_getNumberOfUsers_0")))
        setOfUserRoles <- JR.send(this$totalUsersByRoleHashMap, "jm_keySet_0")
        nextUserRole <- NULL
        userRoleArray <- JR.send(setOfUserRoles, "jm_toArray_0")
        size <- JR.alength(userRoleArray)
        {
            index <- 0
            while (index < size) {
            nextUserRole <- JR.aget(userRoleArray, index)
            totalForRole <- JR.send(this$totalUsersByRoleHashMap, "jm_get_1", nextUserRole)
            JR.send(hashMap, "jm_put_2", JR.toString(nextUserRole), JR.toString(totalForRole))
                index <- JR.i32(index + 1)
            }
        }
        return(hashMap)
}
JR.defineMethod(StoreFrontUsersStatistics.jclass, "jm_toHashMap_0", StoreFrontUsersStatistics.jvm_toHashMap_0)

StoreFrontUsersStatistics.jvm_toVector_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontUsersStatistics.jclass, "jm_toVector_0", StoreFrontUsersStatistics.jvm_toVector_0)

StoreFrontUsersStatistics.jvm_getKey_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontUsersStatistics.jclass, "jm_getKey_0", StoreFrontUsersStatistics.jvm_getKey_0)



