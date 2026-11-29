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
# package org.allbinary.business.category

CategoryAbstractFactory.jclass <- JR.newClass("CategoryAbstractFactory", function() JObject.jclass, function() list(CategoryFactoryInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
CategoryAbstractFactory.jclinitDone <- FALSE
CategoryAbstractFactory.jclinit <- function() {
    if (!CategoryAbstractFactory.jclinitDone) {
        CategoryAbstractFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryAbstractFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

CategoryAbstractFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CategoryAbstractFactory.jfields(this)
    invisible(this)
}
CategoryAbstractFactory.jnew_0 <- function() { this <- JR.newObject(CategoryAbstractFactory.jclass); CategoryAbstractFactory.jinit_0(this); this }

CategoryAbstractFactory.jvm_getRootInstance_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(CategoryAbstractFactory.jclass, "jm_getRootInstance_0", CategoryAbstractFactory.jvm_getRootInstance_0)

CategoryAbstractFactory.jvm_getRootInstance_1 <- function(this, categoryAbPath) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(CategoryAbstractFactory.jclass, "jm_getRootInstance_1", CategoryAbstractFactory.jvm_getRootInstance_1)

CategoryAbstractFactory.jvm_getRootInstanceFromNode_1 <- function(this, node) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(CategoryAbstractFactory.jclass, "jm_getRootInstanceFromNode_1", CategoryAbstractFactory.jvm_getRootInstanceFromNode_1)

CategoryAbstractFactory.jvm_getInstance_1 <- function(this, jp1) {
}
JR.defineMethod(CategoryAbstractFactory.jclass, "jm_getInstance_1", CategoryAbstractFactory.jvm_getInstance_1)

CategoryAbstractFactory.jvm_getInstance_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(CategoryAbstractFactory.jclass, "jm_getInstance_3", CategoryAbstractFactory.jvm_getInstance_3)



