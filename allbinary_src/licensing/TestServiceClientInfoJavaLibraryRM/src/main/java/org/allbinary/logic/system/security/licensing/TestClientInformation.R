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
# package org.allbinary.logic.system.security.licensing

TestClientInformation.jclass <- JR.newClass("TestClientInformation", function() AbeClientInformation.jclass, function() list(),
    list(), FALSE)
TestClientInformation.jclinitDone <- FALSE
TestClientInformation.jclinit <- function() {
    if (!TestClientInformation.jclinitDone) {
        TestClientInformation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TestClientInformation.jfields <- function(this) {
    invisible(NULL)
}

TestClientInformation.jinit_0 <- function(this) {
        AbeClientInformation.jinit_4(this, "Test App Name", "0.0.1", "Test App Name 0.0.1", "TA")
        TestClientInformation.jfields(this)
    invisible(this)
}
TestClientInformation.jnew_0 <- function() { this <- JR.newObject(TestClientInformation.jclass); TestClientInformation.jinit_0(this); this }



