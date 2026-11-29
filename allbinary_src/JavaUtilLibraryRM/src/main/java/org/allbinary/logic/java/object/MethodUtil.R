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

MethodUtil.jclass <- JR.newClass("MethodUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
MethodUtil.jclinitDone <- FALSE
MethodUtil.jclinit <- function() {
    if (!MethodUtil.jclinitDone) {
        MethodUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MethodUtil.jfields <- function(this) {
    invisible(NULL)
}

MethodUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MethodUtil.jfields(this)
    invisible(this)
}
MethodUtil.jnew_0 <- function() { this <- JR.newObject(MethodUtil.jclass); MethodUtil.jinit_0(this); this }

MethodUtil.jm_viewAll_2 <- function(myClass, lineBreak) {
        stringBuffer <- StringMaker.jnew_0()
        method <- JR.send(myClass, "jm_getMethods_0")
        JR.send(stringBuffer, "jm_append_1", "Methods: ")
        JR.send(stringBuffer, "jm_append_1", lineBreak)
        {
            index <- 0
            while (index < JR.alength(method)) {
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(JR.aget(method, index), "jm_getReturnType_0"), "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", " ")
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.aget(method, index), "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", "(")
            ParamsUtil.jm_viewParams_1(JR.send(JR.aget(method, index), "jm_getParameterTypes_0"))
            JR.send(stringBuffer, "jm_append_1", ")")
            JR.send(stringBuffer, "jm_append_1", lineBreak)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}



