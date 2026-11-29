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

CategoryModifierTree.jclass <- JR.newClass("CategoryModifierTree", function() CategoryPrivateTree.jclass, function() list(CategoryModifierTreeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, directory = NULL), FALSE)
CategoryModifierTree.jclinitDone <- FALSE
CategoryModifierTree.jclinit <- function() {
    if (!CategoryModifierTree.jclinitDone) {
        CategoryModifierTree.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryModifierTree.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$directory <- Directory.jm_getInstance_0()
    invisible(NULL)
}

CategoryModifierTree.jinit_1 <- function(this, categoryFactoryInterface) {
        CategoryPrivateTree.jinit_1(this, categoryFactoryInterface)
        CategoryModifierTree.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")
        }
    invisible(this)
}
CategoryModifierTree.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryModifierTree.jclass); CategoryModifierTree.jinit_1(this, jp1); this }

CategoryModifierTree.jvm_insert_2 <- function(this, parentCategoryInterface, newChildCategoryInterface) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
                JR.send(this$logUtil, "jm_putF_3", "Inserting", this, "insert()")
            }
            if (JR.send(JR.send(parentCategoryInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
                JR.send(parentCategoryInterface, "jm_addChild_1", newChildCategoryInterface)
                directoryToBeCreatedAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.toString(JR.send(newChildCategoryInterface, "jm_getRootFilePath_0"))), JR.str(JR.toString(JR.send(newChildCategoryInterface, "jm_getPath_0")))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
                JR.send(this$directory, "jm_create_1", directoryToBeCreatedAbPath)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Saving", this, "insert()")
                }
                JR.send(this, "jm_save_1", parentCategoryInterface)
                JR.send(this, "jm_save_1", newChildCategoryInterface)
            } else {
                JR.throw(Exception.jnew_1("Will Not Add Null Category"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "insert", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryModifierTree.jclass, "jm_insert_2", CategoryModifierTree.jvm_insert_2)

CategoryModifierTree.jvm_delete_2 <- function(this, parentCategoryInterface, existingChildCategoryInterface) {
        jcaught1 <- tryCatch({
            if (JR.send(JR.send(parentCategoryInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
                JR.send(parentCategoryInterface, "jm_addChild_1", existingChildCategoryInterface)
                directoryToBeDeletedAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.toString(JR.send(existingChildCategoryInterface, "jm_getRootFilePath_0"))), JR.str(JR.toString(JR.send(existingChildCategoryInterface, "jm_getPath_0")))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
                JR.send(this, "jm_delete_1", existingChildCategoryInterface)
                JR.send(parentCategoryInterface, "jm_removeChild_1", existingChildCategoryInterface)
                JR.send(this, "jm_save_1", parentCategoryInterface)
                JR.send(this$directory, "jm_remove_1", directoryToBeDeletedAbPath)
            } else {
                JR.throw(Exception.jnew_1("Will Not Add Null Category"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "delete"), e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryModifierTree.jclass, "jm_delete_2", CategoryModifierTree.jvm_delete_2)



