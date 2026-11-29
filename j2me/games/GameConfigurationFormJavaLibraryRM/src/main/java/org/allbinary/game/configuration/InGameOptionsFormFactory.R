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
# package org.allbinary.game.configuration

InGameOptionsFormFactory.jclass <- JR.newClass("InGameOptionsFormFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, SINGLETON = NULL), FALSE)
InGameOptionsFormFactory.jcell_instance <- NULL
InGameOptionsFormFactory.jclinitDone <- FALSE
InGameOptionsFormFactory.jclinit <- function() {
    if (!InGameOptionsFormFactory.jclinitDone) {
        InGameOptionsFormFactory.jclinitDone <<- TRUE
        InGameOptionsFormFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
InGameOptionsFormFactory.jstatic_instance <- function() { InGameOptionsFormFactory.jclinit(); InGameOptionsFormFactory.jcell_instance }
InGameOptionsFormFactory.jsetstatic_instance <- function(jvalue) { InGameOptionsFormFactory.jclinit(); InGameOptionsFormFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InGameOptionsFormFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$SINGLETON <- CommandForm.jm_getNullCommandForm_0()
    invisible(NULL)
}
InGameOptionsFormFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InGameOptionsFormFactory.jfields(this)
    invisible(this)
}
InGameOptionsFormFactory.jnew_0 <- function() { this <- JR.newObject(InGameOptionsFormFactory.jclass); InGameOptionsFormFactory.jinit_0(this); this }

InGameOptionsFormFactory.jm_getInstance_0 <- function() {
        if (JR.same(InGameOptionsFormFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            InGameOptionsFormFactory.jsetstatic_instance(InGameOptionsFormFactory.jnew_0())
        }
        return(InGameOptionsFormFactory.jstatic_instance())
}

InGameOptionsFormFactory.jvm_init_5 <- function(this, commandListener, initInterface, title, backgrounBasicColor, foregroundBasicColor) {
        jcaught1 <- tryCatch({
            if (JR.same(this$SINGLETON, CommandForm.jm_getNullCommandForm_0())) {
                JR.send(initInterface, "jm_init_0")
                this$SINGLETON <- InGameOptionsForm.jnew_4(commandListener, title, backgrounBasicColor, foregroundBasicColor)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InGameOptionsFormFactory.jclass, "jm_init_5", InGameOptionsFormFactory.jvm_init_5)

InGameOptionsFormFactory.jvm_get_0 <- function(this) {
        return(this$SINGLETON)
}
JR.defineMethod(InGameOptionsFormFactory.jclass, "jm_get_0", InGameOptionsFormFactory.jvm_get_0)



