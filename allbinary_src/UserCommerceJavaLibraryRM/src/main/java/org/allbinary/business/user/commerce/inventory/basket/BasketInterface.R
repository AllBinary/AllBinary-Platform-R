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
# package org.allbinary.business.user.commerce.inventory.basket

BasketInterface.jclass <- JR.newClass("BasketInterface", function() NULL, function() list(),
    list(), TRUE)
BasketInterface.jclinitDone <- FALSE
BasketInterface.jclinit <- function() {
    if (!BasketInterface.jclinitDone) {
        BasketInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(BasketInterface.jclass, "jm_addItem_2")
JR.declareMethod(BasketInterface.jclass, "jm_removeItem_1")
JR.declareMethod(BasketInterface.jclass, "jm_adjustItem_2")
JR.declareMethod(BasketInterface.jclass, "jm_getTotalWeight_0")
JR.declareMethod(BasketInterface.jclass, "jm_getNumberOfItems_0")
JR.declareMethod(BasketInterface.jclass, "jm_getIds_0")
JR.declareMethod(BasketInterface.jclass, "jm_getItems_0")
JR.declareMethod(BasketInterface.jclass, "jm_getNumberOf_1")
JR.declareMethod(BasketInterface.jclass, "jm_getSubTotal_0")



