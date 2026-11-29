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
# package org.allbinary.input.automation.robot.osgi

InputAutomationRobotOSGIServiceVisitor.jclass <- JR.newClass("InputAutomationRobotOSGIServiceVisitor", function() JObject.jclass, function() list(OSGIServiceVisitorInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
InputAutomationRobotOSGIServiceVisitor.jclinitDone <- FALSE
InputAutomationRobotOSGIServiceVisitor.jclinit <- function() {
    if (!InputAutomationRobotOSGIServiceVisitor.jclinitDone) {
        InputAutomationRobotOSGIServiceVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotOSGIServiceVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

InputAutomationRobotOSGIServiceVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationRobotOSGIServiceVisitor.jfields(this)
    invisible(this)
}
InputAutomationRobotOSGIServiceVisitor.jnew_0 <- function() { this <- JR.newObject(InputAutomationRobotOSGIServiceVisitor.jclass); InputAutomationRobotOSGIServiceVisitor.jinit_0(this); this }

InputAutomationRobotOSGIServiceVisitor.jvm_visit_1 <- function(this, jp1) {
}
JR.defineMethod(InputAutomationRobotOSGIServiceVisitor.jclass, "jm_visit_1", InputAutomationRobotOSGIServiceVisitor.jvm_visit_1)



