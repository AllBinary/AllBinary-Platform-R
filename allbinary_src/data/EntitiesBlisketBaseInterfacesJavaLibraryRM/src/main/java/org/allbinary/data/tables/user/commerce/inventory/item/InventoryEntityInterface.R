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
# package org.allbinary.data.tables.user.commerce.inventory.item

InventoryEntityInterface.jclass <- JR.newClass("InventoryEntityInterface", function() NULL, function() list(BasicDataTableInterface.jclass),
    list(), TRUE)
InventoryEntityInterface.jclinitDone <- FALSE
InventoryEntityInterface.jclinit <- function() {
    if (!InventoryEntityInterface.jclinitDone) {
        InventoryEntityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(InventoryEntityInterface.jclass, "jm_getItem_1")
JR.declareMethod(InventoryEntityInterface.jclass, "jm_getItems_1")
JR.declareMethod(InventoryEntityInterface.jclass, "jm_getWeight_1")
JR.declareMethod(InventoryEntityInterface.jclass, "jm_deleteWhere_2")
JR.declareMethod(InventoryEntityInterface.jclass, "jm_insert_1")
JR.declareMethod(InventoryEntityInterface.jclass, "jm_update_1")



