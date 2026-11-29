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

CategoryPropertiesView.jclass <- JR.newClass("CategoryPropertiesView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(categoryPropertiesInterface = NULL), FALSE)
CategoryPropertiesView.jclinitDone <- FALSE
CategoryPropertiesView.jclinit <- function() {
    if (!CategoryPropertiesView.jclinitDone) {
        CategoryPropertiesView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryPropertiesView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CategoryPropertiesView.jinit_1 <- function(this, categoryPropertiesInterface) {
    JObject.jinit_0(this)
    CategoryPropertiesView.jfields(this)
        this$categoryPropertiesInterface <- categoryPropertiesInterface
    invisible(this)
}
CategoryPropertiesView.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryPropertiesView.jclass); CategoryPropertiesView.jinit_1(this, jp1); this }

CategoryPropertiesView.jvm_toXmlNode_1 <- function(this, document) {
        categoryNode <- JR.send(document, "jm_createElement_1", JR.get(CategoryData.jm_getInstance_0(), "NAME"))
        newCategoryNode <- categoryNode
        JR.send(newCategoryNode, "jm_setAttribute_2", JR.get(CategoryData.jm_getInstance_0(), "LABEL"), JR.send(this$categoryPropertiesInterface, "jm_getValue_0"))
        return(categoryNode)
}
JR.defineMethod(CategoryPropertiesView.jclass, "jm_toXmlNode_1", CategoryPropertiesView.jvm_toXmlNode_1)



