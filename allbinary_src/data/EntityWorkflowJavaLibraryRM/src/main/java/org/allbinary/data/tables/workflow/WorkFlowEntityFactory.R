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
# package org.allbinary.data.tables.workflow

WorkFlowEntityFactory.jclass <- JR.newClass("WorkFlowEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
WorkFlowEntityFactory.jcell_instance <- NULL
WorkFlowEntityFactory.jclinitDone <- FALSE
WorkFlowEntityFactory.jclinit <- function() {
    if (!WorkFlowEntityFactory.jclinitDone) {
        WorkFlowEntityFactory.jclinitDone <<- TRUE
        WorkFlowEntityFactory.jcell_instance <<- WorkFlowEntityFactory.jnew_0()
    }
    invisible(NULL)
}
WorkFlowEntityFactory.jstatic_instance <- function() { WorkFlowEntityFactory.jclinit(); WorkFlowEntityFactory.jcell_instance }
WorkFlowEntityFactory.jsetstatic_instance <- function(jvalue) { WorkFlowEntityFactory.jclinit(); WorkFlowEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

WorkFlowEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

WorkFlowEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WorkFlowEntityFactory.jfields(this)
    invisible(this)
}
WorkFlowEntityFactory.jnew_0 <- function() { this <- JR.newObject(WorkFlowEntityFactory.jclass); WorkFlowEntityFactory.jinit_0(this); this }

WorkFlowEntityFactory.jm_getInstance_0 <- function() {
        return(WorkFlowEntityFactory.jstatic_instance())
}

WorkFlowEntityFactory.jvm_create2_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(WorkFlowEntity.jnew_0())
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
JR.defineMethod(WorkFlowEntityFactory.jclass, "jm_create2_0", WorkFlowEntityFactory.jvm_create2_0)



