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
# package org.allbinary.logic.communication.http.file.upload

AbFileItem.jclass <- JR.newClass("AbFileItem", function() JObject.jclass, function() list(FileItem.jclass),
    list(logUtil = NULL, commonStrings = NULL, name = NULL, fieldName = NULL, byteArray = NULL), FALSE)
AbFileItem.jclinitDone <- FALSE
AbFileItem.jclinit <- function() {
    if (!AbFileItem.jclinitDone) {
        AbFileItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileItem.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbFileItem.jinit_3 <- function(this, name, fieldName, byteArray) {
    JObject.jinit_0(this)
    AbFileItem.jfields(this)
        this$name <- name
        this$fieldName <- fieldName
        this$byteArray <- byteArray
    invisible(this)
}
AbFileItem.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AbFileItem.jclass); AbFileItem.jinit_3(this, jp1, jp2, jp3); this }

AbFileItem.jvm_getInputStream_0 <- function(this) {
        JR.throw(IOException.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AbFileItem.jclass, "jm_getInputStream_0", AbFileItem.jvm_getInputStream_0)

AbFileItem.jvm_getContentType_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AbFileItem.jclass, "jm_getContentType_0", AbFileItem.jvm_getContentType_0)

AbFileItem.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(AbFileItem.jclass, "jm_getName_0", AbFileItem.jvm_getName_0)

AbFileItem.jvm_isInMemory_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(AbFileItem.jclass, "jm_isInMemory_0", AbFileItem.jvm_isInMemory_0)

AbFileItem.jvm_getSize_0 <- function(this) {
        return(JR.alength(this$byteArray))
}
JR.defineMethod(AbFileItem.jclass, "jm_getSize_0", AbFileItem.jvm_getSize_0)

AbFileItem.jvm_get_0 <- function(this) {
        return(this$byteArray)
}
JR.defineMethod(AbFileItem.jclass, "jm_get_0", AbFileItem.jvm_get_0)

AbFileItem.jvm_getString_1 <- function(this, encoding) {
        return(JR.newString(this$byteArray, encoding))
}
JR.defineMethod(AbFileItem.jclass, "jm_getString_1", AbFileItem.jvm_getString_1)

AbFileItem.jvm_getString_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(FileItemUtil.jm_getInstance_0(), "jm_getString_1", this$byteArray))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getString", e)
            }
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbFileItem.jclass, "jm_getString_0", AbFileItem.jvm_getString_0)

AbFileItem.jvm_write_1 <- function(this, jp1) {
}
JR.defineMethod(AbFileItem.jclass, "jm_write_1", AbFileItem.jvm_write_1)

AbFileItem.jvm_delete_0 <- function(this) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), "delete()")
}
JR.defineMethod(AbFileItem.jclass, "jm_delete_0", AbFileItem.jvm_delete_0)

AbFileItem.jvm_getFieldName_0 <- function(this) {
        return(this$fieldName)
}
JR.defineMethod(AbFileItem.jclass, "jm_getFieldName_0", AbFileItem.jvm_getFieldName_0)

AbFileItem.jvm_setFieldName_1 <- function(this, name) {
        this$fieldName <- name
}
JR.defineMethod(AbFileItem.jclass, "jm_setFieldName_1", AbFileItem.jvm_setFieldName_1)

AbFileItem.jvm_isFormField_0 <- function(this) {
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$fieldName)) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(AbFileItem.jclass, "jm_isFormField_0", AbFileItem.jvm_isFormField_0)

AbFileItem.jvm_setFormField_1 <- function(this, state) {
}
JR.defineMethod(AbFileItem.jclass, "jm_setFormField_1", AbFileItem.jvm_setFormField_1)

AbFileItem.jvm_getOutputStream_0 <- function(this) {
        JR.throw(IOException.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AbFileItem.jclass, "jm_getOutputStream_0", AbFileItem.jvm_getOutputStream_0)

AbFileItem.jvm_getHeaders_0 <- function(this) {
        JR.throw(RuntimeException.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AbFileItem.jclass, "jm_getHeaders_0", AbFileItem.jvm_getHeaders_0)

AbFileItem.jvm_setHeaders_1 <- function(this, fih) {
        JR.throw(RuntimeException.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AbFileItem.jclass, "jm_setHeaders_1", AbFileItem.jvm_setHeaders_1)



