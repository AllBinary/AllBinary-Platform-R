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

InputAutomationRobotServiceConsumer.jclass <- JR.newClass("InputAutomationRobotServiceConsumer", function() InputAutomationServiceConsumer.jclass, function() list(),
    list(), FALSE)
InputAutomationRobotServiceConsumer.jclinitDone <- FALSE
InputAutomationRobotServiceConsumer.jclinit <- function() {
    if (!InputAutomationRobotServiceConsumer.jclinitDone) {
        InputAutomationRobotServiceConsumer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotServiceConsumer.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationRobotServiceConsumer.jinit_1 <- function(this, bundleContext) {
        InputAutomationServiceConsumer.jinit_3(this, JR.send("InputAutomationRobotServiceInterface", "jm_getName_0"), bundleContext, InputAutomationRobotOSGIServiceVisitor.jnew_0())
        InputAutomationRobotServiceConsumer.jfields(this)
    invisible(this)
}
InputAutomationRobotServiceConsumer.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationRobotServiceConsumer.jclass); InputAutomationRobotServiceConsumer.jinit_1(this, jp1); this }



