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
# package org.allbinary.data.tables.staticpages

StaticPagesEntityFactory.jclass <- JR.newClass("StaticPagesEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StaticPagesEntityFactory.jcell_instance <- NULL
StaticPagesEntityFactory.jclinitDone <- FALSE
StaticPagesEntityFactory.jclinit <- function() {
    if (!StaticPagesEntityFactory.jclinitDone) {
        StaticPagesEntityFactory.jclinitDone <<- TRUE
        StaticPagesEntityFactory.jcell_instance <<- StaticPagesEntityFactory.jnew_0()
    }
    invisible(NULL)
}
StaticPagesEntityFactory.jstatic_instance <- function() { StaticPagesEntityFactory.jclinit(); StaticPagesEntityFactory.jcell_instance }
StaticPagesEntityFactory.jsetstatic_instance <- function(jvalue) { StaticPagesEntityFactory.jclinit(); StaticPagesEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StaticPagesEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StaticPagesEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StaticPagesEntityFactory.jfields(this)
    invisible(this)
}
StaticPagesEntityFactory.jnew_0 <- function() { this <- JR.newObject(StaticPagesEntityFactory.jclass); StaticPagesEntityFactory.jinit_0(this); this }

StaticPagesEntityFactory.jm_getInstance_0 <- function() {
        return(StaticPagesEntityFactory.jstatic_instance())
}

StaticPagesEntityFactory.jvm_getStaticPagesEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(StaticPagesEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesEntityFactory.jclass, "jm_getStaticPagesEntityInstance_0", StaticPagesEntityFactory.jvm_getStaticPagesEntityInstance_0)



