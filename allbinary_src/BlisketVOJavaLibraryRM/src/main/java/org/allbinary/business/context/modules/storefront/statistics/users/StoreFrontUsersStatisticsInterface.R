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

#import org.allbinary.business.user.commerce.money.Money;
StoreFrontUsersStatisticsInterface.jclass <- JR.newClass("StoreFrontUsersStatisticsInterface", function() NULL, function() list(TableMappingInterface.jclass),
    list(), TRUE)
StoreFrontUsersStatisticsInterface.jclinitDone <- FALSE
StoreFrontUsersStatisticsInterface.jclinit <- function() {
    if (!StoreFrontUsersStatisticsInterface.jclinitDone) {
        StoreFrontUsersStatisticsInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(StoreFrontUsersStatisticsInterface.jclass, "jm_getNumberOfUsers_0")
JR.declareMethod(StoreFrontUsersStatisticsInterface.jclass, "jm_getNumberOfUsersByRole_1")



