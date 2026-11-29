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
# package admin.taghelpers

CategoryRequestHelperFactory.jclass <- JR.newClass("CategoryRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
CategoryRequestHelperFactory.jcell_CLASSNAME <- NULL
CategoryRequestHelperFactory.jcell_FACTORYNAME <- NULL
CategoryRequestHelperFactory.jclinitDone <- FALSE
CategoryRequestHelperFactory.jclinit <- function() {
    if (!CategoryRequestHelperFactory.jclinitDone) {
        CategoryRequestHelperFactory.jclinitDone <<- TRUE
        CategoryRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.CategoryRequestHelper"
        CategoryRequestHelperFactory.jcell_FACTORYNAME <<- "CategoryRequestHelperFactory"
    }
    invisible(NULL)
}
CategoryRequestHelperFactory.jstatic_CLASSNAME <- function() { CategoryRequestHelperFactory.jclinit(); CategoryRequestHelperFactory.jcell_CLASSNAME }
CategoryRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { CategoryRequestHelperFactory.jclinit(); CategoryRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
CategoryRequestHelperFactory.jstatic_FACTORYNAME <- function() { CategoryRequestHelperFactory.jclinit(); CategoryRequestHelperFactory.jcell_FACTORYNAME }
CategoryRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { CategoryRequestHelperFactory.jclinit(); CategoryRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

CategoryRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

CategoryRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CategoryRequestHelperFactory.jfields(this)
    invisible(this)
}
CategoryRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(CategoryRequestHelperFactory.jclass); CategoryRequestHelperFactory.jinit_0(this); this }

CategoryRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(CategoryRequestHelperFactory.jstatic_FACTORYNAME(), CategoryRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(CategoryRequestHelperFactory.jclass, "jm_getInstance_2", CategoryRequestHelperFactory.jvm_getInstance_2)



