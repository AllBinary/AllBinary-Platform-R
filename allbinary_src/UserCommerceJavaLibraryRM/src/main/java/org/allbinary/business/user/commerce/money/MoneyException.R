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
# package org.allbinary.business.user.commerce.money

MoneyException.jclass <- JR.newClass("MoneyException", function() Exception.jclass, function() list(),
    list(), FALSE)
MoneyException.jclinitDone <- FALSE
MoneyException.jclinit <- function() {
    if (!MoneyException.jclinitDone) {
        MoneyException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MoneyException.jfields <- function(this) {
    invisible(NULL)
}

MoneyException.jinit_0 <- function(this) {
    Exception.jinit_0(this)
    MoneyException.jfields(this)
    invisible(this)
}
MoneyException.jnew_0 <- function() { this <- JR.newObject(MoneyException.jclass); MoneyException.jinit_0(this); this }



