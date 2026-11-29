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

ParamsUtil.jclass <- JR.newClass("ParamsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ParamsUtil.jclinitDone <- FALSE
ParamsUtil.jclinit <- function() {
    if (!ParamsUtil.jclinitDone) {
        ParamsUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ParamsUtil.jfields <- function(this) {
    invisible(NULL)
}

ParamsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ParamsUtil.jfields(this)
    invisible(this)
}
ParamsUtil.jnew_0 <- function() { this <- JR.newObject(ParamsUtil.jclass); ParamsUtil.jinit_0(this); this }

ParamsUtil.jm_viewParams_1 <- function(params) {
        if (!is.null(params)) {
            stringBuffer <- StringMaker.jnew_0()
            {
                index <- 0
                while (index < JR.alength(params)) {
                JR.send(stringBuffer, "jm_append_1", " ")
                JR.send(stringBuffer, "jm_append_1", JR.send(JR.aget(params, index), "jm_getName_0"))
                    index <- JR.i32(index + 1)
                }
            }
            return(JR.toString(stringBuffer))
        } else {
            return("Params Null")
        }
}



