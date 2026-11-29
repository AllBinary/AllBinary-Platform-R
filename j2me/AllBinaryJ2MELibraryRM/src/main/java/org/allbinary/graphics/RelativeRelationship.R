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
# package org.allbinary.graphics

RelativeRelationship.jclass <- JR.newClass("RelativeRelationship", function() JObject.jclass, function() list(),
    list(typesAllowedList = NULL, x = 0, y = 0, z = 0), FALSE)
RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP <- NULL
RelativeRelationship.jclinitDone <- FALSE
RelativeRelationship.jclinit <- function() {
    if (!RelativeRelationship.jclinitDone) {
        RelativeRelationship.jclinitDone <<- TRUE
        RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP <<- RelativeRelationship.jnew_2(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
    }
    invisible(NULL)
}
RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP <- function() { RelativeRelationship.jclinit(); RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP }
RelativeRelationship.jsetstatic_NULL_RELATIVE_RELATIONSHIP <- function(jvalue) { RelativeRelationship.jclinit(); RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP <<- jvalue; invisible(jvalue) }

RelativeRelationship.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RelativeRelationship.jinit_2 <- function(this, point, typesAllowedList) {
    JObject.jinit_0(this)
    RelativeRelationship.jfields(this)
        this$x <- JR.send(point, "jm_getX_0")
        this$y <- JR.send(point, "jm_getY_0")
        this$z <- JR.send(point, "jm_getZ_0")
        this$typesAllowedList <- typesAllowedList
    invisible(this)
}
RelativeRelationship.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RelativeRelationship.jclass); RelativeRelationship.jinit_2(this, jp1, jp2); this }

RelativeRelationship.jvm_getX_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(RelativeRelationship.jclass, "jm_getX_0", RelativeRelationship.jvm_getX_0)

RelativeRelationship.jvm_getY_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(RelativeRelationship.jclass, "jm_getY_0", RelativeRelationship.jvm_getY_0)

RelativeRelationship.jvm_getZ_0 <- function(this) {
        return(this$z)
}
JR.defineMethod(RelativeRelationship.jclass, "jm_getZ_0", RelativeRelationship.jvm_getZ_0)

RelativeRelationship.jvm_getTypesAllowedList_0 <- function(this) {
        return(this$typesAllowedList)
}
JR.defineMethod(RelativeRelationship.jclass, "jm_getTypesAllowedList_0", RelativeRelationship.jvm_getTypesAllowedList_0)

RelativeRelationship.jvm_setTypesAllowedList_1 <- function(this, typesAllowedList) {
        this$typesAllowedList <- typesAllowedList
}
JR.defineMethod(RelativeRelationship.jclass, "jm_setTypesAllowedList_1", RelativeRelationship.jvm_setTypesAllowedList_1)



