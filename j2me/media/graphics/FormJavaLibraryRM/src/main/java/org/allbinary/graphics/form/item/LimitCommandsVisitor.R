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
# package org.allbinary.graphics.form.item

LimitCommandsVisitor.jclass <- JR.newClass("LimitCommandsVisitor", function() Visitor.jclass, function() list(),
    list(isNotSmallDisplay = FALSE), FALSE)
LimitCommandsVisitor.jclinitDone <- FALSE
LimitCommandsVisitor.jclinit <- function() {
    if (!LimitCommandsVisitor.jclinitDone) {
        LimitCommandsVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LimitCommandsVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LimitCommandsVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    LimitCommandsVisitor.jfields(this)
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        this$isNotSmallDisplay <- (JR.send(displayInfo, "jm_isPortrait_0") && JR.send(displayInfo, "jm_getLastHeight_0") > JR.get(ScreenInfo.jm_getInstance_0(), "SMALL_WIDTH")) || (!JR.send(displayInfo, "jm_isPortrait_0") && JR.send(displayInfo, "jm_getLastHeight_0") > JR.get(ScreenInfo.jm_getInstance_0(), "SMALL_HEIGHT"))
    invisible(this)
}
LimitCommandsVisitor.jnew_0 <- function() { this <- JR.newObject(LimitCommandsVisitor.jclass); LimitCommandsVisitor.jinit_0(this); this }

LimitCommandsVisitor.jvm_visit_1 <- function(this, anyType) {
        command <- anyType
        booleanFactory <- BooleanFactory.jm_getInstance_0()
        if (this$isNotSmallDisplay || JR.send(command, "jm_getPriority_0") == 1 || JR.same(command, JR.get(GameCommandsFactory.jm_getInstance_0(), "EXIT_COMMAND")) || JR.same(command, JR.get(GameCommandsFactory.jm_getInstance_0(), "EXIT_WITHOUT_PROGRESS_COMMAND"))) {
            return(JR.get(booleanFactory, "TRUE_"))
        } else {
            return(JR.get(booleanFactory, "FALSE_"))
        }
}
JR.defineMethod(LimitCommandsVisitor.jclass, "jm_visit_1", LimitCommandsVisitor.jvm_visit_1)



