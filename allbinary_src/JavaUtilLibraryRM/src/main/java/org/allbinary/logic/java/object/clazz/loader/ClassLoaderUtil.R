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
# package org.allbinary.logic.java.anyType.clazz.loader

ClassLoaderUtil.jclass <- JR.newClass("ClassLoaderUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ClassLoaderUtil.jclinitDone <- FALSE
ClassLoaderUtil.jclinit <- function() {
    if (!ClassLoaderUtil.jclinitDone) {
        ClassLoaderUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ClassLoaderUtil.jfields <- function(this) {
    invisible(NULL)
}

ClassLoaderUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ClassLoaderUtil.jfields(this)
    invisible(this)
}
ClassLoaderUtil.jnew_0 <- function() { this <- JR.newObject(ClassLoaderUtil.jclass); ClassLoaderUtil.jinit_0(this); this }

ClassLoaderUtil.jm_getName_1 <- function(anyType) {
        classLoader <- JR.send(JR.className(anyType), "jm_getClassLoader_0")
        if (!is.null(classLoader)) {
            return(JR.concat("ClassLoader: ", JR.str(JR.className(classLoader))))
        }
        JR.throw(Exception.jnew_1("Unable to get ClassLoader"))
}



