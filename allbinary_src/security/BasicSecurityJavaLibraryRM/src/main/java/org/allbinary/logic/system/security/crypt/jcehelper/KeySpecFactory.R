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
# package org.allbinary.logic.system.security.crypt.jcehelper

KeySpecFactory.jclass <- JR.newClass("KeySpecFactory", function() JObject.jclass, function() list(),
    list(DES = NULL, DESEDE = NULL, BLOWFISH = NULL), FALSE)
KeySpecFactory.jcell_instance <- NULL
KeySpecFactory.jclinitDone <- FALSE
KeySpecFactory.jclinit <- function() {
    if (!KeySpecFactory.jclinitDone) {
        KeySpecFactory.jclinitDone <<- TRUE
        KeySpecFactory.jcell_instance <<- KeySpecFactory.jnew_0()
    }
    invisible(NULL)
}
KeySpecFactory.jstatic_instance <- function() { KeySpecFactory.jclinit(); KeySpecFactory.jcell_instance }
KeySpecFactory.jsetstatic_instance <- function(jvalue) { KeySpecFactory.jclinit(); KeySpecFactory.jcell_instance <<- jvalue; invisible(jvalue) }

KeySpecFactory.jfields <- function(this) {
    this$DES <- "DES"
    this$DESEDE <- "DESede"
    this$BLOWFISH <- "Blowfish"
    invisible(NULL)
}

KeySpecFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeySpecFactory.jfields(this)
    invisible(this)
}
KeySpecFactory.jnew_0 <- function() { this <- JR.newObject(KeySpecFactory.jclass); KeySpecFactory.jinit_0(this); this }

KeySpecFactory.jm_getInstance_0 <- function() {
        return(KeySpecFactory.jstatic_instance())
}

KeySpecFactory.jvm_getInstance_2 <- function(this, algorithm, keyData) {
        jcaught1 <- tryCatch({
            tsUtil <- TsUtil.jm_getInstance_0()
            if (JR.send(tsUtil, "jm_compareTo_2", algorithm, this$DES) == 0) {
                return(DESKeySpec.jnew_1(keyData))
            } else if (JR.send(tsUtil, "jm_compareTo_2", algorithm, this$DESEDE) == 0) {
                return(DESedeKeySpec.jnew_1(keyData))
            } else {
                JR.throw(RuntimeException.jnew_0())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(KeySpecFactory.jclass, "jm_getInstance_2", KeySpecFactory.jvm_getInstance_2)



