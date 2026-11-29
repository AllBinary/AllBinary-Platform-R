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
# package org.allbinary.data.tables.transform.info

TransformInfoEntityFactory.jclass <- JR.newClass("TransformInfoEntityFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformInfoEntityFactory.jclinitDone <- FALSE
TransformInfoEntityFactory.jclinit <- function() {
    if (!TransformInfoEntityFactory.jclinitDone) {
        TransformInfoEntityFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoEntityFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoEntityFactory.jfields(this)
    invisible(this)
}
TransformInfoEntityFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoEntityFactory.jclass); TransformInfoEntityFactory.jinit_0(this); this }

TransformInfoEntityFactory.jm_getInstance_3 <- function(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(TransformInfoEntity.jnew_3(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "TransformInfoEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



