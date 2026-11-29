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
# package org.allbinary.game.ag.ai

LastKeyAIVisitor.jclass <- JR.newClass("LastKeyAIVisitor", function() Visitor.jclass, function() list(),
    list(logUtil = NULL, TRUE_ = NULL), FALSE)
LastKeyAIVisitor.jclinitDone <- FALSE
LastKeyAIVisitor.jclinit <- function() {
    if (!LastKeyAIVisitor.jclinitDone) {
        LastKeyAIVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LastKeyAIVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$TRUE_ <- JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_")
    invisible(NULL)
}

LastKeyAIVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    LastKeyAIVisitor.jfields(this)
    invisible(this)
}
LastKeyAIVisitor.jnew_0 <- function() { this <- JR.newObject(LastKeyAIVisitor.jclass); LastKeyAIVisitor.jinit_0(this); this }

LastKeyAIVisitor.jvm_visit_1 <- function(this, anyType) {
        jcaught1 <- tryCatch({
            basicAI <- anyType
            key <- JR.send(basicAI, "jm_getLastKey_0")
            if (key != JR.i32(-1)) {
                JR.send(basicAI, "jm_processKeyAI_1", key)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "VISIT"), e)
            } else JR.throw(jcaught1)
        }
        return(this$TRUE_)
}
JR.defineMethod(LastKeyAIVisitor.jclass, "jm_visit_1", LastKeyAIVisitor.jvm_visit_1)



