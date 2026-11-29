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
# package org.allbinary.data.tables.log

LogTableEntityInterface.jclass <- JR.newClass("LogTableEntityInterface", function() NULL, function() list(BasicDataTableInterface.jclass),
    list(), TRUE)
LogTableEntityInterface.jclinitDone <- FALSE
LogTableEntityInterface.jclinit <- function() {
    if (!LogTableEntityInterface.jclinitDone) {
        LogTableEntityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(LogTableEntityInterface.jclass, "jm_deleteWhere_2")
JR.declareMethod(LogTableEntityInterface.jclass, "jm_insert_1")



