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
# package org.allbinary.logic.java.anyType

InterfaceUtil.jclass <- JR.newClass("InterfaceUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
InterfaceUtil.jclinitDone <- FALSE
InterfaceUtil.jclinit <- function() {
    if (!InterfaceUtil.jclinitDone) {
        InterfaceUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InterfaceUtil.jfields <- function(this) {
    invisible(NULL)
}

InterfaceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InterfaceUtil.jfields(this)
    invisible(this)
}
InterfaceUtil.jnew_0 <- function() { this <- JR.newObject(InterfaceUtil.jclass); InterfaceUtil.jinit_0(this); this }

InterfaceUtil.jm_viewAll_2 <- function(myClass, lineBreak) {
        stringBuffer <- StringMaker.jnew_0()
        interfaces <- JR.send(myClass, "jm_getInterfaces_0")
        JR.send(stringBuffer, "jm_append_1", lineBreak)
        JR.send(stringBuffer, "jm_append_1", "Interfaces: ")
        JR.send(stringBuffer, "jm_append_1", lineBreak)
        {
            index <- 0
            while (index < JR.alength(interfaces)) {
            JR.send(stringBuffer, "jm_append_1", "Interface: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.aget(interfaces, index), "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", lineBreak)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}

InterfaceUtil.jm_getClass_2 <- function(interfaceName, interfaces) {
        if (!is.null(interfaceName) && !is.null(interfaces) && JR.alength(interfaces) > 0) {
            {
                index <- 0
                while (index < JR.alength(interfaces)) {
                if (JR.send(JR.send(JR.aget(interfaces, index), "jm_getName_0"), "jm_indexOf_1", interfaceName) >= 0) {
                    return(JR.aget(interfaces, index))
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(NULL)
}

InterfaceUtil.jm_isImplemented_2 <- function(jp1, jp2) {
}

InterfaceUtil.jm_isImplementedView_2 <- function(clazz, anyType) {
        stringBuffer <- StringMaker.jnew_0()
        classes <- JR.send(JR.className(anyType), "jm_getInterfaces_0")
        JR.send(stringBuffer, "jm_append_1", "isImplementedView: \n")
        {
            index <- 0
            while (index < JR.alength(classes)) {
            JR.send(stringBuffer, "jm_append_1", JR.send(clazz, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", " should be = ")
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.aget(classes, index), "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.aget(classes, index), "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}



