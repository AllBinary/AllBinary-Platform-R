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
# package org.allbinary.resources

KeyValueFactory.jclass <- JR.newClass("KeyValueFactory", function() JObject.jclass, function() list(),
    list(MAP = NULL), FALSE)
KeyValueFactory.jcell_instance <- NULL
KeyValueFactory.jclinitDone <- FALSE
KeyValueFactory.jclinit <- function() {
    if (!KeyValueFactory.jclinitDone) {
        KeyValueFactory.jclinitDone <<- TRUE
        KeyValueFactory.jcell_instance <<- KeyValueFactory.jnew_0()
    }
    invisible(NULL)
}
KeyValueFactory.jstatic_instance <- function() { KeyValueFactory.jclinit(); KeyValueFactory.jcell_instance }
KeyValueFactory.jsetstatic_instance <- function(jvalue) { KeyValueFactory.jclinit(); KeyValueFactory.jcell_instance <<- jvalue; invisible(jvalue) }

KeyValueFactory.jfields <- function(this) {
    this$MAP <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}
KeyValueFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyValueFactory.jfields(this)
    invisible(this)
}
KeyValueFactory.jnew_0 <- function() { this <- JR.newObject(KeyValueFactory.jclass); KeyValueFactory.jinit_0(this); this }

KeyValueFactory.jm_getInstance_0 <- function() {
        return(KeyValueFactory.jstatic_instance())
}

KeyValueFactory.jvm_get_1 <- function(this, key) {
        if (!JR.send(this$MAP, "jm_containsKey_1", key)) {
            return(key)
        }
        return(JR.send(this$MAP, "jm_get_1", key))
}
JR.defineMethod(KeyValueFactory.jclass, "jm_get_1", KeyValueFactory.jvm_get_1)



