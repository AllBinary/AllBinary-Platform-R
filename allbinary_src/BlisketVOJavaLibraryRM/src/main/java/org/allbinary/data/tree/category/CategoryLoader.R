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
# package org.allbinary.data.tree.category

CategoryLoader.jclass <- JR.newClass("CategoryLoader", function() CategoryModifierTree.jclass, function() list(CategoryLoaderInterface.jclass),
    list(logUtil = NULL), FALSE)
CategoryLoader.jclinitDone <- FALSE
CategoryLoader.jclinit <- function() {
    if (!CategoryLoader.jclinitDone) {
        CategoryLoader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryLoader.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CategoryLoader.jinit_1 <- function(this, categoryFactoryInterface) {
        CategoryModifierTree.jinit_1(this, categoryFactoryInterface)
        CategoryLoader.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")
        }
    invisible(this)
}
CategoryLoader.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryLoader.jclass); CategoryLoader.jinit_1(this, jp1); this }

CategoryLoader.jvm_getDoc_1 <- function(this, categoryInterface) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(JR.send(categoryInterface, "jm_getProperties_0"), "jm_getPath_1", JR.send(categoryInterface, "jm_getHierarchy_0")))) {
                if (JR.send(JR.send(categoryInterface, "jm_getHierarchy_0"), "jm_getLevel_0") == 1) {
                    rootAbFile <- AbFile.jm_createAbFileFromAbPath_1(JR.send(categoryInterface, "jm_getRootFilePath_0"))
                    if (!JR.send(rootAbFile, "jm_isDirectory_0")) {
                        JR.send(rootAbFile, "jm_mkdirs_0")
                        if (!JR.send(rootAbFile, "jm_isDirectory_0")) {
                            JR.throw(Exception.jnew_1("Could Not Create Directory"))
                        }
                        JR.send(this, "jm_save_1", categoryInterface)
                    }
                }
                fileAbPath <- JR.send(categoryInterface, "jm_getFilePath_0")
                cryptFileReader <- CryptFileReader.jnew_2(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(CategoryData.jm_getInstance_0(), "ENCRYPTED_EXTENSION"))
                document <- DomDocumentHelper.jm_create_1(JR.send(cryptFileReader, "jm_get_1", fileAbPath))
                return(document)
            } else {
                JR.throw(Exception.jnew_1("Null Category"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                jcaught2 <- tryCatch({
                    JR.send(categoryInterface, "jm_log_0")
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught2)) {
                    if (JR.instanceOf(jcaught2, Exception.jclass)) {
                        e2 <- jcaught2
                    JR.send(this$logUtil, "jm_put_4", "Could Not Log Category", this, "getDoc", e)
                    } else JR.throw(jcaught2)
                }
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "getDoc", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryLoader.jclass, "jm_getDoc_1", CategoryLoader.jvm_getDoc_1)

CategoryLoader.jvm_get_1 <- function(this, jp1) {
}
JR.defineMethod(CategoryLoader.jclass, "jm_get_1", CategoryLoader.jvm_get_1)

CategoryLoader.jvm_getAll_1 <- function(this, jp1) {
}
JR.defineMethod(CategoryLoader.jclass, "jm_getAll_1", CategoryLoader.jvm_getAll_1)

CategoryLoader.jvm_getAll_2 <- function(this, parentCategoryInterface, categoryNodeList) {
        jcaught1 <- tryCatch({
            if (!is.null(categoryNodeList)) {
                {
                    index <- 0
                    while (index < JR.send(categoryNodeList, "jm_getLength_0")) {
                    categoryNode <- JR.send(categoryNodeList, "jm_item_1", index)
                    if (!is.null(categoryNode) && JR.send(JR.send(categoryNode, "jm_getNodeName_0"), "jm_compareTo_1", JR.get(CategoryData.jm_getInstance_0(), "NAME")) == 0) {
                        categoryInterface <- JR.send(this$categoryFactoryInterface, "jm_getInstance_3", JR.send(JR.send(parentCategoryInterface, "jm_getHierarchy_0"), "jm_getRoot_0"), parentCategoryInterface, categoryNode)
                        JR.send(parentCategoryInterface, "jm_addChild_1", categoryInterface)
                    }
                        index <- JR.i32(index + 1)
                    }
                }
            }
            return(parentCategoryInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "GET"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryLoader.jclass, "jm_getAll_2", CategoryLoader.jvm_getAll_2)

CategoryLoader.jvm_addProperties_2 <- function(this, loadedCategoryInterface, categoryNodeList) {
        jcaught1 <- tryCatch({
            if (!is.null(categoryNodeList)) {
                {
                    index <- 0
                    while (index < JR.send(categoryNodeList, "jm_getLength_0")) {
                    categoryNode <- JR.send(categoryNodeList, "jm_item_1", index)
                    if (!is.null(categoryNode) && JR.send(JR.send(categoryNode, "jm_getNodeName_0"), "jm_compareTo_1", JR.get(CategoryData.jm_getInstance_0(), "NAME")) == 0) {
                        categoryPropertiesInterface <- CategoryProperties.jnew_1(categoryNode)
                        JR.send(loadedCategoryInterface, "jm_addChildProperty_1", categoryPropertiesInterface)
                    }
                        index <- JR.i32(index + 1)
                    }
                }
            }
            return(loadedCategoryInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "GET"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryLoader.jclass, "jm_addProperties_2", CategoryLoader.jvm_addProperties_2)



