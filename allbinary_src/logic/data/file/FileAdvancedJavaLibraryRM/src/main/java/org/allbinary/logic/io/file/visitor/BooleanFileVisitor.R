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
# package org.allbinary.logic.io.file.visitor

BooleanFileVisitor.jclass <- JR.newClass("BooleanFileVisitor", function() JObject.jclass, function() list(VisitorInterface.jclass),
    list(commonStrings = NULL, filterStringBasicArrayList = NULL), FALSE)
BooleanFileVisitor.jclinitDone <- FALSE
BooleanFileVisitor.jclinit <- function() {
    if (!BooleanFileVisitor.jclinitDone) {
        BooleanFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BooleanFileVisitor.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BooleanFileVisitor.jinit_1 <- function(this, filterStringBasicArrayList) {
    JObject.jinit_0(this)
    BooleanFileVisitor.jfields(this)
        JR.send(this, "jm_setFilterStringBasicArrayList_1", filterStringBasicArrayList)
        PreLogUtil.jm_put_3(JR.concat("Filter BasicArrayList: ", JR.str(JR.toString(JR.send(this, "jm_getFilterStringBasicArrayList_0")))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
BooleanFileVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(BooleanFileVisitor.jclass); BooleanFileVisitor.jinit_1(this, jp1); this }

BooleanFileVisitor.jvm_visit_1 <- function(this, jp1) {
}
JR.defineMethod(BooleanFileVisitor.jclass, "jm_visit_1", BooleanFileVisitor.jvm_visit_1)

BooleanFileVisitor.jvm_getFilterStringBasicArrayList_0 <- function(this) {
        return(this$filterStringBasicArrayList)
}
JR.defineMethod(BooleanFileVisitor.jclass, "jm_getFilterStringBasicArrayList_0", BooleanFileVisitor.jvm_getFilterStringBasicArrayList_0)

BooleanFileVisitor.jvm_setFilterStringBasicArrayList_1 <- function(this, filterStringBasicArrayList) {
        this$filterStringBasicArrayList <- filterStringBasicArrayList
}
JR.defineMethod(BooleanFileVisitor.jclass, "jm_setFilterStringBasicArrayList_1", BooleanFileVisitor.jvm_setFilterStringBasicArrayList_1)

BooleanFileVisitor.jvm_visit_2 <- function(this, file, fileNameString) {
        return(FALSE)
}
JR.defineMethod(BooleanFileVisitor.jclass, "jm_visit_2", BooleanFileVisitor.jvm_visit_2)



