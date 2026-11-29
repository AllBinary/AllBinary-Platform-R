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
# package org.allbinary.data.tables.category

CategoryEntityFactory.jclass <- JR.newClass("CategoryEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CategoryEntityFactory.jcell_instance <- NULL
CategoryEntityFactory.jclinitDone <- FALSE
CategoryEntityFactory.jclinit <- function() {
    if (!CategoryEntityFactory.jclinitDone) {
        CategoryEntityFactory.jclinitDone <<- TRUE
        CategoryEntityFactory.jcell_instance <<- CategoryEntityFactory.jnew_0()
    }
    invisible(NULL)
}
CategoryEntityFactory.jstatic_instance <- function() { CategoryEntityFactory.jclinit(); CategoryEntityFactory.jcell_instance }
CategoryEntityFactory.jsetstatic_instance <- function(jvalue) { CategoryEntityFactory.jclinit(); CategoryEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CategoryEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CategoryEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CategoryEntityFactory.jfields(this)
    invisible(this)
}
CategoryEntityFactory.jnew_0 <- function() { this <- JR.newObject(CategoryEntityFactory.jclass); CategoryEntityFactory.jinit_0(this); this }

CategoryEntityFactory.jm_getInstance_0 <- function() {
        return(CategoryEntityFactory.jstatic_instance())
}

CategoryEntityFactory.jvm_getCategoryEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(CategoryEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getCategoryEntityInstance()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryEntityFactory.jclass, "jm_getCategoryEntityInstance_0", CategoryEntityFactory.jvm_getCategoryEntityInstance_0)



