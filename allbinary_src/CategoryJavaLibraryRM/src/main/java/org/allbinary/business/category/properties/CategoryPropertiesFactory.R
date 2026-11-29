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
# package org.allbinary.business.category.properties

CategoryPropertiesFactory.jclass <- JR.newClass("CategoryPropertiesFactory", function() JObject.jclass, function() list(CategoryPropertiesFactoryInterface.jclass),
    list(logUtil = NULL, categoryPropertiesInterface = NULL), FALSE)
CategoryPropertiesFactory.jclinitDone <- FALSE
CategoryPropertiesFactory.jclinit <- function() {
    if (!CategoryPropertiesFactory.jclinitDone) {
        CategoryPropertiesFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryPropertiesFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CategoryPropertiesFactory.jinit_1 <- function(this, jp1) {
    invisible(this)
}
CategoryPropertiesFactory.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryPropertiesFactory.jclass); CategoryPropertiesFactory.jinit_1(this, jp1); this }

CategoryPropertiesFactory.jvm_getInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(this$categoryPropertiesInterface)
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
JR.defineMethod(CategoryPropertiesFactory.jclass, "jm_getInstance_0", CategoryPropertiesFactory.jvm_getInstance_0)



