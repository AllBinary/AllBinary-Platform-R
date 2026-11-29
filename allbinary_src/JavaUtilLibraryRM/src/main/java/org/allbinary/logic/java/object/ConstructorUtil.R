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

ConstructorUtil.jclass <- JR.newClass("ConstructorUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ConstructorUtil.jclinitDone <- FALSE
ConstructorUtil.jclinit <- function() {
    if (!ConstructorUtil.jclinitDone) {
        ConstructorUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ConstructorUtil.jfields <- function(this) {
    invisible(NULL)
}

ConstructorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ConstructorUtil.jfields(this)
    invisible(this)
}
ConstructorUtil.jnew_0 <- function() { this <- JR.newObject(ConstructorUtil.jclass); ConstructorUtil.jinit_0(this); this }

ConstructorUtil.jm_viewAll_2 <- function(myClass, lineBreak) {
        stringBuffer <- StringMaker.jnew_0()
        constructor <- JR.send(myClass, "jm_getConstructors_0")
        JR.send(stringBuffer, "jm_append_1", "Constructors: ")
        JR.send(stringBuffer, "jm_append_1", lineBreak)
        {
            index <- 0
            while (index < JR.alength(constructor)) {
            JR.send(stringBuffer, "jm_append_1", ConstructorUtil.jm_view_2(JR.aget(constructor, index), lineBreak))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}

ConstructorUtil.jm_view_2 <- function(constructor, lineBreak) {
        if (!is.null(constructor)) {
            commonSeps <- CommonSeps.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(constructor, "jm_getName_0"))
            classes <- JR.send(constructor, "jm_getParameterTypes_0")
            {
                index <- 0
                while (index < JR.alength(classes)) {
                JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
                JR.send(stringBuffer, "jm_append_1", JR.send(JR.aget(classes, index), "jm_getName_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COLON"))
                JR.send(stringBuffer, "jm_appendint_1", index)
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", lineBreak)
            return(JR.toString(stringBuffer))
        } else {
            return("Constructor Null")
        }
}



