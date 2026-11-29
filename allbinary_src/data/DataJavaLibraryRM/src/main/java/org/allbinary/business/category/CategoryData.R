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

CategoryData.jclass <- JR.newClass("CategoryData", function() JObject.jclass, function() list(),
    list(PARENT = NULL, NAME = NULL, PATH = NULL, LABEL = NULL, VIEW = NULL, LEVEL = NULL, REQUEST = NULL, ROOTCATEGORY = NULL, UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
CategoryData.jcell_instance <- NULL
CategoryData.jclinitDone <- FALSE
CategoryData.jclinit <- function() {
    if (!CategoryData.jclinitDone) {
        CategoryData.jclinitDone <<- TRUE
        CategoryData.jcell_instance <<- CategoryData.jnew_0()
    }
    invisible(NULL)
}
CategoryData.jstatic_instance <- function() { CategoryData.jclinit(); CategoryData.jcell_instance }
CategoryData.jsetstatic_instance <- function(jvalue) { CategoryData.jclinit(); CategoryData.jcell_instance <<- jvalue; invisible(jvalue) }

CategoryData.jfields <- function(this) {
    this$PARENT <- "CATEGORY_PARENT"
    this$NAME <- "CATEGORY_NAME"
    this$PATH <- "CATEGORY_PATH"
    this$LABEL <- "CATEGORY_LABEL"
    this$VIEW <- "CATEGORY_VIEW_CATEGORY"
    this$LEVEL <- "CATEGORY_LEVEL"
    this$REQUEST <- "request"
    this$ROOTCATEGORY <- "Category"
    this$UNCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "UNCRYPTED_EXTENSION")
    this$ENCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "ENCRYPTED_EXTENSION")
    invisible(NULL)
}

CategoryData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CategoryData.jfields(this)
    invisible(this)
}
CategoryData.jnew_0 <- function() { this <- JR.newObject(CategoryData.jclass); CategoryData.jinit_0(this); this }

CategoryData.jm_getInstance_0 <- function() {
        return(CategoryData.jstatic_instance())
}



