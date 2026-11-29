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
# package org.allbinary.business.user.commerce.money.payment

PaymentInterface.jclass <- JR.newClass("PaymentInterface", function() NULL, function() list(),
    list(), TRUE)
PaymentInterface.jclinitDone <- FALSE
PaymentInterface.jclinit <- function() {
    if (!PaymentInterface.jclinitDone) {
        PaymentInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(PaymentInterface.jclass, "jm_setName_1")
JR.declareMethod(PaymentInterface.jclass, "jm_setType_1")
JR.declareMethod(PaymentInterface.jclass, "jm_setExpiration_1")
JR.declareMethod(PaymentInterface.jclass, "jm_setNumber_1")
JR.declareMethod(PaymentInterface.jclass, "jm_getId_0")
JR.declareMethod(PaymentInterface.jclass, "jm_getName_0")
JR.declareMethod(PaymentInterface.jclass, "jm_getType_0")
JR.declareMethod(PaymentInterface.jclass, "jm_getExpiration_0")
JR.declareMethod(PaymentInterface.jclass, "jm_getEncryption_0")
JR.declareMethod(PaymentInterface.jclass, "jm_getNumber_0")
JR.declareMethod(PaymentInterface.jclass, "jm_getLastFour_0")
JR.declareMethod(PaymentInterface.jclass, "jm_isDefault_0")



