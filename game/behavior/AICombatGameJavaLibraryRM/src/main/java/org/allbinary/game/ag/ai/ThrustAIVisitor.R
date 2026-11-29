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

ThrustAIVisitor.jclass <- JR.newClass("ThrustAIVisitor", function() Visitor.jclass, function() list(),
    list(logUtil = NULL, TRUE_ = NULL), FALSE)
ThrustAIVisitor.jclinitDone <- FALSE
ThrustAIVisitor.jclinit <- function() {
    if (!ThrustAIVisitor.jclinitDone) {
        ThrustAIVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThrustAIVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$TRUE_ <- JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_")
    invisible(NULL)
}

ThrustAIVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    ThrustAIVisitor.jfields(this)
    invisible(this)
}
ThrustAIVisitor.jnew_0 <- function() { this <- JR.newObject(ThrustAIVisitor.jclass); ThrustAIVisitor.jinit_0(this); this }

ThrustAIVisitor.jvm_visit_1 <- function(this, anyType) {
        jcaught1 <- tryCatch({
            basicAI <- anyType
            JR.send(basicAI, "jm_processKeyAI_1", Canvas.jstatic_UP())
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
JR.defineMethod(ThrustAIVisitor.jclass, "jm_visit_1", ThrustAIVisitor.jvm_visit_1)



