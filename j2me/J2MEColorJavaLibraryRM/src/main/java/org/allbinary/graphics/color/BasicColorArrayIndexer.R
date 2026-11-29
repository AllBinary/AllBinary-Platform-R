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
# package org.allbinary.graphics.color

BasicColorArrayIndexer.jclass <- JR.newClass("BasicColorArrayIndexer", function() JObject.jclass, function() list(),
    list(basicColorArray = NULL, circularIndexUtil = NULL), FALSE)
BasicColorArrayIndexer.jclinitDone <- FALSE
BasicColorArrayIndexer.jclinit <- function() {
    if (!BasicColorArrayIndexer.jclinitDone) {
        BasicColorArrayIndexer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicColorArrayIndexer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicColorArrayIndexer.jinit_1 <- function(this, basicColorArray) {
    JObject.jinit_0(this)
    BasicColorArrayIndexer.jfields(this)
        this$basicColorArray <- basicColorArray
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(this$basicColorArray))
    invisible(this)
}
BasicColorArrayIndexer.jnew_1 <- function(jp1) { this <- JR.newObject(BasicColorArrayIndexer.jclass); BasicColorArrayIndexer.jinit_1(this, jp1); this }

BasicColorArrayIndexer.jvm_next_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(BasicColorArrayIndexer.jclass, "jm_next_0", BasicColorArrayIndexer.jvm_next_0)

BasicColorArrayIndexer.jvm_get_0 <- function(this) {
        return(JR.aget(this$basicColorArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")))
}
JR.defineMethod(BasicColorArrayIndexer.jclass, "jm_get_0", BasicColorArrayIndexer.jvm_get_0)

BasicColorArrayIndexer.jvm_getBasicColorArray_0 <- function(this) {
        return(this$basicColorArray)
}
JR.defineMethod(BasicColorArrayIndexer.jclass, "jm_getBasicColorArray_0", BasicColorArrayIndexer.jvm_getBasicColorArray_0)



