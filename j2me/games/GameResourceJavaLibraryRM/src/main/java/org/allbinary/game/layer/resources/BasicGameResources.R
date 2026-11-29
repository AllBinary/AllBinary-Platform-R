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
# package org.allbinary.game.layer.resources

BasicGameResources.jclass <- JR.newClass("BasicGameResources", function() JObject.jclass, function() list(),
    list(logUtil = NULL, RESOURCE = NULL, RESOURCE_DESTROY = NULL), FALSE)
BasicGameResources.jcell_stringBuffer <- NULL
BasicGameResources.jclinitDone <- FALSE
BasicGameResources.jclinit <- function() {
    if (!BasicGameResources.jclinitDone) {
        BasicGameResources.jclinitDone <<- TRUE
        BasicGameResources.jcell_stringBuffer <<- StringMaker.jnew_0()
    }
    invisible(NULL)
}
BasicGameResources.jstatic_stringBuffer <- function() { BasicGameResources.jclinit(); BasicGameResources.jcell_stringBuffer }
BasicGameResources.jsetstatic_stringBuffer <- function(jvalue) { BasicGameResources.jclinit(); BasicGameResources.jcell_stringBuffer <<- jvalue; invisible(jvalue) }

BasicGameResources.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$RESOURCE <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$RESOURCE_DESTROY <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

BasicGameResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGameResources.jfields(this)
    invisible(this)
}
BasicGameResources.jnew_0 <- function() { this <- JR.newObject(BasicGameResources.jclass); BasicGameResources.jinit_0(this); this }

BasicGameResources.jvm_init_2 <- function(this, ROOT, SIZE) {
        jcaught1 <- tryCatch({
            scale <- JR.send(JR.send(JR.get(GameConfigurationCentral.jm_getInstance_0(), "SCALE"), "jm_getValue_0"), "jm_intValue_0")
            if (scale > 1 && JR.i32(scale - 1) < JR.alength(SIZE)) {
                JR.send(this, "jm_append_2", ROOT, JR.aget(SIZE, JR.i32(scale - 1)))
            } else {
                JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Invalid Value: "), "jm_appendint_1", scale))))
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
JR.defineMethod(BasicGameResources.jclass, "jm_init_2", BasicGameResources.jvm_init_2)

BasicGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        DESTROY <- "_destroy"
        string <- JR.send(this, "jm_getString_0")
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", sizeString)
        this$RESOURCE <- JR.toString(BasicGameResources.jstatic_stringBuffer())
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_delete_2", 0, JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_length_0"))
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", ROOT)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", DESTROY)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", string)
        JR.send(BasicGameResources.jstatic_stringBuffer(), "jm_append_1", sizeString)
        this$RESOURCE_DESTROY <- JR.toString(BasicGameResources.jstatic_stringBuffer())
}
JR.defineMethod(BasicGameResources.jclass, "jm_append_2", BasicGameResources.jvm_append_2)

BasicGameResources.jvm_getString_0 <- function(this) {
        return(JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getName_0"))
}
JR.defineMethod(BasicGameResources.jclass, "jm_getString_0", BasicGameResources.jvm_getString_0)



