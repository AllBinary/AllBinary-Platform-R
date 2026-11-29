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

CategoryPrivateTree.jclass <- JR.newClass("CategoryPrivateTree", function() JObject.jclass, function() list(),
    list(logUtil = NULL, categoryFactoryInterface = NULL), FALSE)
CategoryPrivateTree.jclinitDone <- FALSE
CategoryPrivateTree.jclinit <- function() {
    if (!CategoryPrivateTree.jclinitDone) {
        CategoryPrivateTree.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryPrivateTree.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CategoryPrivateTree.jinit_1 <- function(this, categoryFactoryInterface) {
    JObject.jinit_0(this)
    CategoryPrivateTree.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")
        }
        this$categoryFactoryInterface <- categoryFactoryInterface
    invisible(this)
}
CategoryPrivateTree.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryPrivateTree.jclass); CategoryPrivateTree.jinit_1(this, jp1); this }

CategoryPrivateTree.jvm_save_1 <- function(this, categoryInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Saving Category File: ", JR.str(JR.send(categoryInterface, "jm_getFilePath_0"))), this, "save()")
        }
        document <- JR.send(CategoryComponent.jnew_1(categoryInterface), "jm_toXmlDoc_0")
        cryptFileWriter <- CryptFileWriter.jnew_2(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(CategoryData.jm_getInstance_0(), "ENCRYPTED_EXTENSION"))
        JR.send(cryptFileWriter, "jm_write_2", JR.send(categoryInterface, "jm_getFilePath_0"), document)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", "end", this, "save()")
        }
}
JR.defineMethod(CategoryPrivateTree.jclass, "jm_save_1", CategoryPrivateTree.jvm_save_1)

CategoryPrivateTree.jvm_delete_1 <- function(this, categoryInterface) {
        if (JR.send(categoryInterface, "jm_isLeaf_0")) {
            categoryFile <- AbFile.jm_createAbFileFromAbPath_1(JR.send(categoryInterface, "jm_getFilePath_0"))
            if (JR.send(categoryFile, "jm_delete_0")) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Removed: ", JR.str(JR.send(categoryInterface, "jm_getFilePath_0"))), this, "delete(CategoryInterface)")
                }
            }
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Not a leaf unable to remove", this, "delete(CategoryInterface)")
            }
        }
}
JR.defineMethod(CategoryPrivateTree.jclass, "jm_delete_1", CategoryPrivateTree.jvm_delete_1)



