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
# package org.allbinary.game.input

TestInputExample.jclass <- JR.newClass("TestInputExample", function() JObject.jclass, function() list(TestInputInterface.jclass),
    list(testValue = 0), FALSE)
TestInputExample.jclinitDone <- FALSE
TestInputExample.jclinit <- function() {
    if (!TestInputExample.jclinitDone) {
        TestInputExample.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TestInputExample.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}
TestInputExample.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TestInputExample.jfields(this)
    invisible(this)
}
TestInputExample.jnew_0 <- function() { this <- JR.newObject(TestInputExample.jclass); TestInputExample.jinit_0(this); this }

TestInputExample.jvm_up_0 <- function(this) {
}
JR.defineMethod(TestInputExample.jclass, "jm_up_0", TestInputExample.jvm_up_0)

TestInputExample.jvm_down_0 <- function(this) {
}
JR.defineMethod(TestInputExample.jclass, "jm_down_0", TestInputExample.jvm_down_0)

TestInputExample.jvm_left_0 <- function(this) {
        this$testValue <- JR.i32(this$testValue + 1)
}
JR.defineMethod(TestInputExample.jclass, "jm_left_0", TestInputExample.jvm_left_0)

TestInputExample.jvm_right_0 <- function(this) {
        this$testValue <- JR.i32(this$testValue - 1)
}
JR.defineMethod(TestInputExample.jclass, "jm_right_0", TestInputExample.jvm_right_0)

TestInputExample.jvm_strafeLeft_0 <- function(this) {
}
JR.defineMethod(TestInputExample.jclass, "jm_strafeLeft_0", TestInputExample.jvm_strafeLeft_0)

TestInputExample.jvm_strafeRight_0 <- function(this) {
}
JR.defineMethod(TestInputExample.jclass, "jm_strafeRight_0", TestInputExample.jvm_strafeRight_0)

TestInputExample.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(TestInputExample.jclass, "jm_paint_1", TestInputExample.jvm_paint_1)

TestInputExample.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(TestInputExample.jclass, "jm_paintThreed_1", TestInputExample.jvm_paintThreed_1)



