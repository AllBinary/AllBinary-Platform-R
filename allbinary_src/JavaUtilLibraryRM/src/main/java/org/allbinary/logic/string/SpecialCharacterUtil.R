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

SpecialCharacterUtil.jclass <- JR.newClass("SpecialCharacterUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
SpecialCharacterUtil.jclinitDone <- FALSE
SpecialCharacterUtil.jclinit <- function() {
    if (!SpecialCharacterUtil.jclinitDone) {
        SpecialCharacterUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialCharacterUtil.jfields <- function(this) {
    invisible(NULL)
}
SpecialCharacterUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialCharacterUtil.jfields(this)
    invisible(this)
}
SpecialCharacterUtil.jnew_0 <- function() { this <- JR.newObject(SpecialCharacterUtil.jclass); SpecialCharacterUtil.jinit_0(this); this }

SpecialCharacterUtil.jm_getHashMap_0 <- function() {
        commonSeps <- CommonSeps.jm_getInstance_0()
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", "!", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "@", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonPhoneStrings, "POUND"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "$", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "%", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "^", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonSeps, "AMPERSAND"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonPhoneStrings, "STAR"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonSeps, "PARENTHESIS_OPEN"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonSeps, "PARENTHESIS_CLOSE"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonSeps, "DASH"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonSeps, "UNDERSCORE"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(MathData.jm_getInstance_0(), "PLUS"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(commonSeps, "EQUALS"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "\\", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "|", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", ",", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "<", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", ">", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "?", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"), JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "~", JR.get(stringUtil, "EMPTY_STRING"))
        JR.send(hashMap, "jm_put_2", "`", JR.get(stringUtil, "EMPTY_STRING"))
        return(hashMap)
}



