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

CategoryUtil.jclass <- JR.newClass("CategoryUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
CategoryUtil.jclinitDone <- FALSE
CategoryUtil.jclinit <- function() {
    if (!CategoryUtil.jclinitDone) {
        CategoryUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryUtil.jfields <- function(this) {
    invisible(NULL)
}

CategoryUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CategoryUtil.jfields(this)
    invisible(this)
}
CategoryUtil.jnew_0 <- function() { this <- JR.newObject(CategoryUtil.jclass); CategoryUtil.jinit_0(this); this }

CategoryUtil.jm_getPathLevel_1 <- function(categoryPath) {
        count <- StringUtils.jm_countMatches_2(JR.toString(categoryPath), JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        return(count)
}

CategoryUtil.jm_getNameFromNode_1 <- function(node) {
        attributes <- JR.send(node, "jm_getAttributes_0")
        attrNode <- JR.send(attributes, "jm_getNamedItem_1", JR.get(CategoryData.jm_getInstance_0(), "LABEL"))
        if (!is.null(attrNode)) {
            return(JR.send(attrNode, "jm_getValue_0"))
        } else {
            labelNode <- DomSearchHelper.jm_getNodeNoThrow_2(JR.get(CategoryData.jm_getInstance_0(), "LABEL"), JR.send(node, "jm_getChildNodes_0"))
            if (!is.null(labelNode)) {
                return(DomNodeHelper.jm_getTextNodeValue_1(labelNode))
            }
        }
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}



