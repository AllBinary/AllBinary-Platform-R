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
# package org.allbinary.logic.communication.log

TestRemoteLogUtil.jclass <- JR.newClass("TestRemoteLogUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
TestRemoteLogUtil.jcell_PATH <- NULL
TestRemoteLogUtil.jclinitDone <- FALSE
TestRemoteLogUtil.jclinit <- function() {
    if (!TestRemoteLogUtil.jclinitDone) {
        TestRemoteLogUtil.jclinitDone <<- TRUE
        TestRemoteLogUtil.jcell_PATH <<- "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
    }
    invisible(NULL)
}
TestRemoteLogUtil.jstatic_PATH <- function() { TestRemoteLogUtil.jclinit(); TestRemoteLogUtil.jcell_PATH }
TestRemoteLogUtil.jsetstatic_PATH <- function(jvalue) { TestRemoteLogUtil.jclinit(); TestRemoteLogUtil.jcell_PATH <<- jvalue; invisible(jvalue) }

TestRemoteLogUtil.jfields <- function(this) {
    invisible(NULL)
}

TestRemoteLogUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TestRemoteLogUtil.jfields(this)
        JR.send(Globals.jm_getInstance_0(), "jm_init_2", JR.send(JR.className(this), "jm_getClassLoader_0"), TestRemoteLogUtil.jstatic_PATH())
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "Test", "TestClass", Exception.jnew_1("Pretend Exception"))
    invisible(this)
}
TestRemoteLogUtil.jnew_0 <- function() { this <- JR.newObject(TestRemoteLogUtil.jclass); TestRemoteLogUtil.jinit_0(this); this }

TestRemoteLogUtil.jm_main_1 <- function(args) {
        TestRemoteLogUtil.jnew_0()
}



