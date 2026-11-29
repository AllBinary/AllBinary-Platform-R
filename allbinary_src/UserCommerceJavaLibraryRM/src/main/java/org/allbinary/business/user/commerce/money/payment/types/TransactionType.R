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
# package org.allbinary.business.user.commerce.money.payment.types

TransactionType.jclass <- JR.newClass("TransactionType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
TransactionType.jclinitDone <- FALSE
TransactionType.jclinit <- function() {
    if (!TransactionType.jclinitDone) {
        TransactionType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransactionType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TransactionType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    TransactionType.jfields(this)
        this$name <- name
    invisible(this)
}
TransactionType.jnew_1 <- function(jp1) { this <- JR.newObject(TransactionType.jclass); TransactionType.jinit_1(this, jp1); this }

TransactionType.jvm_isEqual_1 <- function(this, transactionType) {
        if (JR.compareTo(JR.send(this, "jm_toString_0"), JR.toString(transactionType)) == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TransactionType.jclass, "jm_isEqual_1", TransactionType.jvm_isEqual_1)

TransactionType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(TransactionType.jclass, "jm_toString_0", TransactionType.jvm_toString_0)



