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
# package org.allbinary.graphics.form

FormTypeFactory.jclass <- JR.newClass("FormTypeFactory", function() JObject.jclass, function() list(),
    list(UNK = NULL, NULL_FORM_TYPE = NULL, TEMP_HORIZONTAL_FORM = NULL, HORIZONTAL_FORM = NULL, VERTICAL_CENTER_FORM = NULL), FALSE)
FormTypeFactory.jcell_instance <- NULL
FormTypeFactory.jclinitDone <- FALSE
FormTypeFactory.jclinit <- function() {
    if (!FormTypeFactory.jclinitDone) {
        FormTypeFactory.jclinitDone <<- TRUE
        FormTypeFactory.jcell_instance <<- FormTypeFactory.jnew_0()
    }
    invisible(NULL)
}
FormTypeFactory.jstatic_instance <- function() { FormTypeFactory.jclinit(); FormTypeFactory.jcell_instance }
FormTypeFactory.jsetstatic_instance <- function(jvalue) { FormTypeFactory.jclinit(); FormTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

FormTypeFactory.jfields <- function(this) {
    this$UNK <- "Unknown FormType"
    this$NULL_FORM_TYPE <- FormType.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
    this$TEMP_HORIZONTAL_FORM <- FormType.jnew_1("TempHorizontal")
    this$HORIZONTAL_FORM <- FormType.jnew_1("Horizontal")
    this$VERTICAL_CENTER_FORM <- FormType.jnew_1("Vertical")
    invisible(NULL)
}
FormTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FormTypeFactory.jfields(this)
    invisible(this)
}
FormTypeFactory.jnew_0 <- function() { this <- JR.newObject(FormTypeFactory.jclass); FormTypeFactory.jinit_0(this); this }

FormTypeFactory.jm_getInstance_0 <- function() {
        return(FormTypeFactory.jstatic_instance())
}

FormTypeFactory.jvm_getFormType_0 <- function(this) {
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        formType <- NULL
        if (JR.send(displayInfo, "jm_isPortrait_0")) {
            formType <- this$VERTICAL_CENTER_FORM
        } else {
            formType <- this$HORIZONTAL_FORM
        }
        return(formType)
}
JR.defineMethod(FormTypeFactory.jclass, "jm_getFormType_0", FormTypeFactory.jvm_getFormType_0)



