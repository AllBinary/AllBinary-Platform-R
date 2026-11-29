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

CategoryHelperFactory.jclass <- JR.newClass("CategoryHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
CategoryHelperFactory.jcell_CLASSNAME <- NULL
CategoryHelperFactory.jcell_FACTORYNAME <- NULL
CategoryHelperFactory.jclinitDone <- FALSE
CategoryHelperFactory.jclinit <- function() {
    if (!CategoryHelperFactory.jclinitDone) {
        CategoryHelperFactory.jclinitDone <<- TRUE
        CategoryHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.CategoryHelper"
        CategoryHelperFactory.jcell_FACTORYNAME <<- "CategoryHelperFactory"
    }
    invisible(NULL)
}
CategoryHelperFactory.jstatic_CLASSNAME <- function() { CategoryHelperFactory.jclinit(); CategoryHelperFactory.jcell_CLASSNAME }
CategoryHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { CategoryHelperFactory.jclinit(); CategoryHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
CategoryHelperFactory.jstatic_FACTORYNAME <- function() { CategoryHelperFactory.jclinit(); CategoryHelperFactory.jcell_FACTORYNAME }
CategoryHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { CategoryHelperFactory.jclinit(); CategoryHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

CategoryHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

CategoryHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CategoryHelperFactory.jfields(this)
    invisible(this)
}
CategoryHelperFactory.jnew_0 <- function() { this <- JR.newObject(CategoryHelperFactory.jclass); CategoryHelperFactory.jinit_0(this); this }

CategoryHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(CategoryHelperFactory.jstatic_FACTORYNAME(), CategoryHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(CategoryHelperFactory.jclass, "jm_getInstance_2", CategoryHelperFactory.jvm_getInstance_2)



