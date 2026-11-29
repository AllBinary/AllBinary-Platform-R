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

TextItemUserIdentifierVisitor.jclass <- JR.newClass("TextItemUserIdentifierVisitor", function() Visitor.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TextItemUserIdentifierVisitor.jclinitDone <- FALSE
TextItemUserIdentifierVisitor.jclinit <- function() {
    if (!TextItemUserIdentifierVisitor.jclinitDone) {
        TextItemUserIdentifierVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TextItemUserIdentifierVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TextItemUserIdentifierVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    TextItemUserIdentifierVisitor.jfields(this)
    invisible(this)
}
TextItemUserIdentifierVisitor.jnew_0 <- function() { this <- JR.newObject(TextItemUserIdentifierVisitor.jclass); TextItemUserIdentifierVisitor.jinit_0(this); this }

TextItemUserIdentifierVisitor.jvm_visit_1 <- function(this, anyType) {
        value <- anyType
        if (JR.length(value) < 2) {
            charValue <- JR.charAt(value, 0)
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (JR.send(stringValidationUtil, "jm_isNumber_1", value)) {
                return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
            } else if (JR.send(this, "jm_isLetter_1", charValue)) {
                return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
            } else {
                jcaught1 <- tryCatch({
                    JR.send(TextNotificationUtil.jm_getInstance_0(), "jm_fireError_1", "Only Letters & Numbers Allowed")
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
JR.defineMethod(TextItemUserIdentifierVisitor.jclass, "jm_visit_1", TextItemUserIdentifierVisitor.jvm_visit_1)

TextItemUserIdentifierVisitor.jvm_isLetter_1 <- function(this, charValue) {
        value <- charValue
        return((value > 64 && value < 91) || (value > 96 && value < 123))
}
JR.defineMethod(TextItemUserIdentifierVisitor.jclass, "jm_isLetter_1", TextItemUserIdentifierVisitor.jvm_isLetter_1)



