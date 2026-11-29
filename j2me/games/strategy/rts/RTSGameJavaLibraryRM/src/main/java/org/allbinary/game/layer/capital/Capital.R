# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.capital

Capital.jclass <- JR.newClass("Capital", function() JObject.jclass, function() list(),
    list(value = 0), FALSE)
Capital.jclinitDone <- FALSE
Capital.jclinit <- function() {
    if (!Capital.jclinitDone) {
        Capital.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Capital.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Capital.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Capital.jfields(this)
    invisible(this)
}
Capital.jnew_0 <- function() { this <- JR.newObject(Capital.jclass); Capital.jinit_0(this); this }

Capital.jvm_getTotalMoney_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(Capital.jclass, "jm_getTotalMoney_0", Capital.jvm_getTotalMoney_0)

Capital.jvm_removeMoney_1 <- function(this, points) {
        this$value <- JR.i32(this$value - (points))
}
JR.defineMethod(Capital.jclass, "jm_removeMoney_1", Capital.jvm_removeMoney_1)

Capital.jvm_addMoney_1 <- function(this, points) {
        this$value <- JR.i32(this$value + (points))
}
JR.defineMethod(Capital.jclass, "jm_addMoney_1", Capital.jvm_addMoney_1)



