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
# package org.allbinary.business.category.properties.root.store.theme

RootStoreThemeCategoryPropertiesFactory.jclass <- JR.newClass("RootStoreThemeCategoryPropertiesFactory", function() JObject.jclass, function() list(CategoryPropertiesFactoryInterface.jclass),
    list(logUtil = NULL, categoryPropertiesInterface = NULL), FALSE)
RootStoreThemeCategoryPropertiesFactory.jclinitDone <- FALSE
RootStoreThemeCategoryPropertiesFactory.jclinit <- function() {
    if (!RootStoreThemeCategoryPropertiesFactory.jclinitDone) {
        RootStoreThemeCategoryPropertiesFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RootStoreThemeCategoryPropertiesFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

RootStoreThemeCategoryPropertiesFactory.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    RootStoreThemeCategoryPropertiesFactory.jfields(this)
        this$categoryPropertiesInterface <- RootStoreThemeCategoryProperties.jnew_1(transformInfoInterface)
    invisible(this)
}
RootStoreThemeCategoryPropertiesFactory.jnew_1 <- function(jp1) { this <- JR.newObject(RootStoreThemeCategoryPropertiesFactory.jclass); RootStoreThemeCategoryPropertiesFactory.jinit_1(this, jp1); this }

RootStoreThemeCategoryPropertiesFactory.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
RootStoreThemeCategoryPropertiesFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RootStoreThemeCategoryPropertiesFactory.jclass); RootStoreThemeCategoryPropertiesFactory.jinit_2(this, jp1, jp2); this }

RootStoreThemeCategoryPropertiesFactory.jvm_getInstance_0 <- function(this) {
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
JR.defineMethod(RootStoreThemeCategoryPropertiesFactory.jclass, "jm_getInstance_0", RootStoreThemeCategoryPropertiesFactory.jvm_getInstance_0)



