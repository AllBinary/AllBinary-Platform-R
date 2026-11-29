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
# package org.allbinary.graphics.form.item.validation

TextItemNumberVisitor.jclass <- JR.newClass("TextItemNumberVisitor", function() Visitor.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TextItemNumberVisitor.jclinitDone <- FALSE
TextItemNumberVisitor.jclinit <- function() {
    if (!TextItemNumberVisitor.jclinitDone) {
        TextItemNumberVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TextItemNumberVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TextItemNumberVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    TextItemNumberVisitor.jfields(this)
    invisible(this)
}
TextItemNumberVisitor.jnew_0 <- function() { this <- JR.newObject(TextItemNumberVisitor.jclass); TextItemNumberVisitor.jinit_0(this); this }

TextItemNumberVisitor.jvm_visit_1 <- function(this, anyType) {
        value <- anyType
        if (JR.length(value) < 2) {
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (JR.send(stringValidationUtil, "jm_isNumber_1", value)) {
                return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
            } else {
                jcaught1 <- tryCatch({
                    JR.send(TextNotificationUtil.jm_getInstance_0(), "jm_fireError_1", "Numbers Only")
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    commonStrings <- CommonStrings.jm_getInstance_0()
                    JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "VISIT"), e)
                    } else JR.throw(jcaught1)
                }
                return(JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
            }
        } else {
            return(JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        }
}
JR.defineMethod(TextItemNumberVisitor.jclass, "jm_visit_1", TextItemNumberVisitor.jvm_visit_1)



