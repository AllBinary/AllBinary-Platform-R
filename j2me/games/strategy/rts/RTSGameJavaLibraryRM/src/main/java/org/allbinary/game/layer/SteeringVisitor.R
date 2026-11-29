# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

SteeringVisitor.jclass <- JR.newClass("SteeringVisitor", function() Visitor.jclass, function() list(),
    list(list = NULL), FALSE)
SteeringVisitor.jclinitDone <- FALSE
SteeringVisitor.jclinit <- function() {
    if (!SteeringVisitor.jclinitDone) {
        SteeringVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SteeringVisitor.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
SteeringVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    SteeringVisitor.jfields(this)
    invisible(this)
}
SteeringVisitor.jnew_0 <- function() { this <- JR.newObject(SteeringVisitor.jclass); SteeringVisitor.jinit_0(this); this }

SteeringVisitor.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(SteeringVisitor.jclass, "jm_getList_0", SteeringVisitor.jvm_getList_0)



