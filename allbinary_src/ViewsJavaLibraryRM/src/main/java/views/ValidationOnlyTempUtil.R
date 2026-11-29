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
# package views

#Replace when validation node is added
ValidationOnlyTempUtil.jclass <- JR.newClass("ValidationOnlyTempUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ValidationOnlyTempUtil.jcell_instance <- NULL
ValidationOnlyTempUtil.jclinitDone <- FALSE
ValidationOnlyTempUtil.jclinit <- function() {
    if (!ValidationOnlyTempUtil.jclinitDone) {
        ValidationOnlyTempUtil.jclinitDone <<- TRUE
        ValidationOnlyTempUtil.jcell_instance <<- ValidationOnlyTempUtil.jnew_0()
    }
    invisible(NULL)
}
ValidationOnlyTempUtil.jstatic_instance <- function() { ValidationOnlyTempUtil.jclinit(); ValidationOnlyTempUtil.jcell_instance }
ValidationOnlyTempUtil.jsetstatic_instance <- function(jvalue) { ValidationOnlyTempUtil.jclinit(); ValidationOnlyTempUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ValidationOnlyTempUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ValidationOnlyTempUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ValidationOnlyTempUtil.jfields(this)
    invisible(this)
}
ValidationOnlyTempUtil.jnew_0 <- function() { this <- JR.newObject(ValidationOnlyTempUtil.jclass); ValidationOnlyTempUtil.jinit_0(this); this }

ValidationOnlyTempUtil.jm_getInstance_0 <- function() {
        return(ValidationOnlyTempUtil.jstatic_instance())
}

ValidationOnlyTempUtil.jvm_view_1 <- function(this, validationComponentInterface) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(JR.send(validationComponentInterface, "jm_getTransformInfoInterface_0"), "jm_getName_0"))), this, "view()")
            }
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationOnlyTempUtil.jclass, "jm_view_1", ValidationOnlyTempUtil.jvm_view_1)



