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
# package org.allbinary.logic.control.validate

ValidatorBase.jclass <- JR.newClass("ValidatorBase", function() JObject.jclass, function() list(ValidatorBaseInterface.jclass),
    list(), FALSE)
ValidatorBase.jcell_instance <- NULL
ValidatorBase.jclinitDone <- FALSE
ValidatorBase.jclinit <- function() {
    if (!ValidatorBase.jclinitDone) {
        ValidatorBase.jclinitDone <<- TRUE
        ValidatorBase.jcell_instance <<- ValidatorBase.jnew_0()
    }
    invisible(NULL)
}
ValidatorBase.jstatic_instance <- function() { ValidatorBase.jclinit(); ValidatorBase.jcell_instance }
ValidatorBase.jsetstatic_instance <- function(jvalue) { ValidatorBase.jclinit(); ValidatorBase.jcell_instance <<- jvalue; invisible(jvalue) }

ValidatorBase.jfields <- function(this) {
    invisible(NULL)
}

ValidatorBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ValidatorBase.jfields(this)
    invisible(this)
}
ValidatorBase.jnew_0 <- function() { this <- JR.newObject(ValidatorBase.jclass); ValidatorBase.jinit_0(this); this }

ValidatorBase.jm_getInstance_0 <- function() {
        return(ValidatorBase.jstatic_instance())
}

ValidatorBase.jvm_isValid_0 <- function(this) {
        return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
}
JR.defineMethod(ValidatorBase.jclass, "jm_isValid_0", ValidatorBase.jvm_isValid_0)

ValidatorBase.jvm_validationInfo_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ValidatorBase.jclass, "jm_validationInfo_0", ValidatorBase.jvm_validationInfo_0)

ValidatorBase.jvm_toHashtable_0 <- function(this) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(ValidatorBase.jclass, "jm_toHashtable_0", ValidatorBase.jvm_toHashtable_0)

ValidatorBase.jvm_toList_0 <- function(this) {
        return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
}
JR.defineMethod(ValidatorBase.jclass, "jm_toList_0", ValidatorBase.jvm_toList_0)



