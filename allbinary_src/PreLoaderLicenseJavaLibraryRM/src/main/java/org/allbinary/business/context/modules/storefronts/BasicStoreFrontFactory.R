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
# package org.allbinary.business.context.modules.storefronts

BasicStoreFrontFactory.jclass <- JR.newClass("BasicStoreFrontFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicStoreFrontFactory.jcell_instance <- NULL
BasicStoreFrontFactory.jclinitDone <- FALSE
BasicStoreFrontFactory.jclinit <- function() {
    if (!BasicStoreFrontFactory.jclinitDone) {
        BasicStoreFrontFactory.jclinitDone <<- TRUE
        BasicStoreFrontFactory.jcell_instance <<- BasicStoreFrontFactory.jnew_0()
    }
    invisible(NULL)
}
BasicStoreFrontFactory.jstatic_instance <- function() { BasicStoreFrontFactory.jclinit(); BasicStoreFrontFactory.jcell_instance }
BasicStoreFrontFactory.jsetstatic_instance <- function(jvalue) { BasicStoreFrontFactory.jclinit(); BasicStoreFrontFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicStoreFrontFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicStoreFrontFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicStoreFrontFactory.jfields(this)
    invisible(this)
}
BasicStoreFrontFactory.jnew_0 <- function() { this <- JR.newObject(BasicStoreFrontFactory.jclass); BasicStoreFrontFactory.jinit_0(this); this }

BasicStoreFrontFactory.jm_getInstance_0 <- function() {
        return(BasicStoreFrontFactory.jstatic_instance())
}

BasicStoreFrontFactory.jvm_getInstance_1 <- function(this, storeName) {
        jcaught1 <- tryCatch({
            storeFronts <- BasicStoreFrontsEntity.jnew_0()
            return(JR.send(storeFronts, "jm_getStoreFrontInterface_1", storeName))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicStoreFrontFactory.jclass, "jm_getInstance_1", BasicStoreFrontFactory.jvm_getInstance_1)



