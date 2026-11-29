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
# package org.allbinary.logic.string

StringValidationJSEUtil.jclass <- JR.newClass("StringValidationJSEUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
StringValidationJSEUtil.jclinitDone <- FALSE
StringValidationJSEUtil.jclinit <- function() {
    if (!StringValidationJSEUtil.jclinitDone) {
        StringValidationJSEUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StringValidationJSEUtil.jfields <- function(this) {
    invisible(NULL)
}

StringValidationJSEUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StringValidationJSEUtil.jfields(this)
    invisible(this)
}
StringValidationJSEUtil.jnew_0 <- function() { this <- JR.newObject(StringValidationJSEUtil.jclass); StringValidationJSEUtil.jinit_0(this); this }

StringValidationJSEUtil.jm_isBlank_1 <- function(string) {
        len <- JR.length(string)
        {
            i <- 0
            while (i < len) {
            c <- JR.charAt(string, i)
            if (JR.same(Character.jm_isWhitespace_1(c), FALSE)) {
                return(FALSE)
            }
                i <- JR.i32(i + 1)
            }
        }
        return(TRUE)
}



