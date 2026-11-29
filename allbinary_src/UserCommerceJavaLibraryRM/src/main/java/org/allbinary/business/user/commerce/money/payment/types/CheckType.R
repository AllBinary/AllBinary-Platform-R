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

CheckType.jclass <- JR.newClass("CheckType", function() JObject.jclass, function() list(),
    list(types = NULL), FALSE)
CheckType.jclinitDone <- FALSE
CheckType.jclinit <- function() {
    if (!CheckType.jclinitDone) {
        CheckType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CheckType.jfields <- function(this) {
    this$types <- JR.arrayOf(list(), "Check", "Money Order", "Cashiers Check")
    invisible(NULL)
}

CheckType.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CheckType.jfields(this)
    invisible(this)
}
CheckType.jnew_0 <- function() { this <- JR.newObject(CheckType.jclass); CheckType.jinit_0(this); this }



