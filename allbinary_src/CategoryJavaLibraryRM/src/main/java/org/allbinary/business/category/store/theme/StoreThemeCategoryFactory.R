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
# package org.allbinary.business.category.store.theme

StoreThemeCategoryFactory.jclass <- JR.newClass("StoreThemeCategoryFactory", function() JObject.jclass, function() list(CategoryFactoryInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, transformInfoInterface = NULL), FALSE)
StoreThemeCategoryFactory.jclinitDone <- FALSE
StoreThemeCategoryFactory.jclinit <- function() {
    if (!StoreThemeCategoryFactory.jclinitDone) {
        StoreThemeCategoryFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategoryFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreThemeCategoryFactory.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    StoreThemeCategoryFactory.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        }
        this$transformInfoInterface <- transformInfoInterface
    invisible(this)
}
StoreThemeCategoryFactory.jnew_1 <- function(jp1) { this <- JR.newObject(StoreThemeCategoryFactory.jclass); StoreThemeCategoryFactory.jinit_1(this, jp1); this }

StoreThemeCategoryFactory.jvm_getRootInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            categoryPropertiesFactoryInterface <- RootStoreThemeCategoryPropertiesFactory.jnew_1(this$transformInfoInterface)
            return(StoreThemeCategory.jnew_3(this$transformInfoInterface, categoryPropertiesFactoryInterface, 0))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getRootInstance()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreThemeCategoryFactory.jclass, "jm_getRootInstance_0", StoreThemeCategoryFactory.jvm_getRootInstance_0)

StoreThemeCategoryFactory.jvm_getRootInstance_1 <- function(this, categoryAbPath) {
        jcaught1 <- tryCatch({
            level <- CategoryUtil.jm_getPathLevel_1(categoryAbPath)
            categoryPropertiesFactoryInterface <- RootStoreThemeCategoryPropertiesFactory.jnew_2(this$transformInfoInterface, categoryAbPath)
            return(StoreThemeCategory.jnew_3(this$transformInfoInterface, categoryPropertiesFactoryInterface, level))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getRootInstance(String)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreThemeCategoryFactory.jclass, "jm_getRootInstance_1", StoreThemeCategoryFactory.jvm_getRootInstance_1)

StoreThemeCategoryFactory.jvm_getRootInstanceFromNode_1 <- function(this, node) {
        jcaught1 <- tryCatch({
            categoryPropertiesFactoryInterface <- RootStoreThemeCategoryPropertiesFactory.jnew_2(this$transformInfoInterface, node)
            categoryPath <- AbPath.jnew_2(CategoryUtil.jm_getNameFromNode_1(node), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            level <- CategoryUtil.jm_getPathLevel_1(categoryPath)
            return(StoreThemeCategory.jnew_4(this$transformInfoInterface, node, categoryPropertiesFactoryInterface, level))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getRootInstance(node)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreThemeCategoryFactory.jclass, "jm_getRootInstanceFromNode_1", StoreThemeCategoryFactory.jvm_getRootInstanceFromNode_1)

StoreThemeCategoryFactory.jvm_getInstance_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(StoreThemeCategoryFactory.jclass, "jm_getInstance_2", StoreThemeCategoryFactory.jvm_getInstance_2)

StoreThemeCategoryFactory.jvm_getInstance_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(StoreThemeCategoryFactory.jclass, "jm_getInstance_3", StoreThemeCategoryFactory.jvm_getInstance_3)



