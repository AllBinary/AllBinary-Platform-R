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
# package org.allbinary.business.category

CategoryView.jclass <- JR.newClass("CategoryView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, categoryInterface = NULL), FALSE)
CategoryView.jclinitDone <- FALSE
CategoryView.jclinit <- function() {
    if (!CategoryView.jclinitDone) {
        CategoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CategoryView.jinit_1 <- function(this, categoryInterface) {
    JObject.jinit_0(this)
    CategoryView.jfields(this)
        this$categoryInterface <- categoryInterface
    invisible(this)
}
CategoryView.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryView.jclass); CategoryView.jinit_1(this, jp1); this }

CategoryView.jvm_getCategoryInterface_0 <- function(this) {
        return(this$categoryInterface)
}
JR.defineMethod(CategoryView.jclass, "jm_getCategoryInterface_0", CategoryView.jvm_getCategoryInterface_0)

CategoryView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(CategoryData.jm_getInstance_0(), "NAME"))
        childCategoryVector <- JR.send(this$categoryInterface, "jm_getChildNodes_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Children: ", JR.str(JR.send(childCategoryVector, "jm_size_0"))), this, "toXmlNode")
        }
        size <- JR.send(childCategoryVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            anyType <- JR.send(childCategoryVector, "jm_get_1", i)
            categoryPropertiesInterface <- NULL
            if (InterfaceUtil.jm_isImplemented_2("CategoryPropertiesInterface", anyType)) {
                categoryPropertiesInterface <- anyType
            } else if (InterfaceUtil.jm_isImplemented_2("CategoryInterface", anyType)) {
                categoryInterface <- anyType
                categoryPropertiesInterface <- JR.send(categoryInterface, "jm_getProperties_0")
            } else {
                isImpl <- InterfaceUtil.jm_viewAll_2(JR.className(anyType), JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                JR.throw(Exception.jnew_1(JR.concat(JR.str(JR.concat("CategoryView found unknown object.\n", "Show Testing:")), JR.str(isImpl))))
            }
            childCategoryNode <- JR.send(CategoryPropertiesView.jnew_1(categoryPropertiesInterface), "jm_toXmlNode_1", document)
            JR.send(node, "jm_appendChild_1", childCategoryNode)
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(CategoryView.jclass, "jm_toXmlNode_1", CategoryView.jvm_toXmlNode_1)



