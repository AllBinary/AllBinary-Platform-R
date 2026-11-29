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
# package org.allbinary.business.category.store

StoreCategoryFactory.jclass <- JR.newClass("StoreCategoryFactory", function() CategoryAbstractFactory.jclass, function() list(CategoryFactoryInterface.jclass),
    list(logUtil = NULL, transformInfoInterface = NULL), FALSE)
StoreCategoryFactory.jclinitDone <- FALSE
StoreCategoryFactory.jclinit <- function() {
    if (!StoreCategoryFactory.jclinitDone) {
        StoreCategoryFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreCategoryFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreCategoryFactory.jinit_1 <- function(this, transformInfoInterface) {
    CategoryAbstractFactory.jinit_0(this)
    StoreCategoryFactory.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        }
        this$transformInfoInterface <- transformInfoInterface
    invisible(this)
}
StoreCategoryFactory.jnew_1 <- function(jp1) { this <- JR.newObject(StoreCategoryFactory.jclass); StoreCategoryFactory.jinit_1(this, jp1); this }

StoreCategoryFactory.jvm_getRootInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            categoryPropertiesFactoryInterface <- RootStoreCategoryPropertiesFactory.jnew_1(this$transformInfoInterface)
            return(Category.jnew_1(categoryPropertiesFactoryInterface))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getInstance(String, int)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreCategoryFactory.jclass, "jm_getRootInstance_0", StoreCategoryFactory.jvm_getRootInstance_0)

StoreCategoryFactory.jvm_getRootInstance_1 <- function(this, categoryPath) {
        jcaught1 <- tryCatch({
            level <- CategoryUtil.jm_getPathLevel_1(categoryPath)
            categoryPropertiesFactoryInterface <- RootStoreCategoryPropertiesFactory.jnew_2(this$transformInfoInterface, categoryPath)
            return(Category.jnew_2(categoryPropertiesFactoryInterface, level))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getInstance(String, int)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreCategoryFactory.jclass, "jm_getRootInstance_1", StoreCategoryFactory.jvm_getRootInstance_1)

StoreCategoryFactory.jvm_getRootInstanceFromNode_1 <- function(this, node) {
        jcaught1 <- tryCatch({
            categoryPropertiesFactoryInterface <- RootStoreCategoryPropertiesFactory.jnew_2(this$transformInfoInterface, node)
            categoryPath <- AbPath.jnew_2(CategoryUtil.jm_getNameFromNode_1(node), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            level <- CategoryUtil.jm_getPathLevel_1(categoryPath)
            return(Category.jnew_2(categoryPropertiesFactoryInterface, level))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getInstance(String, int)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreCategoryFactory.jclass, "jm_getRootInstanceFromNode_1", StoreCategoryFactory.jvm_getRootInstanceFromNode_1)



