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
# package views.generic.inventory

InventorySearchLoopInfo.jclass <- JR.newClass("InventorySearchLoopInfo", function() JObject.jclass, function() list(),
    list(lastPage = 0, currentPage = 0, numberOfResultsOnCurrentPage = 0, numberOfResults = 0, CURRENT = NULL, NUM = NULL, LAST = NULL), FALSE)
InventorySearchLoopInfo.jclinitDone <- FALSE
InventorySearchLoopInfo.jclinit <- function() {
    if (!InventorySearchLoopInfo.jclinitDone) {
        InventorySearchLoopInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventorySearchLoopInfo.jfields <- function(this) {
    this$lastPage <- JR.i32(-1)
    this$currentPage <- JR.i32(-1)
    this$numberOfResultsOnCurrentPage <- 0
    this$numberOfResults <- 0
    this$CURRENT <- "current: "
    this$NUM <- " num: "
    this$LAST <- " last: "
    invisible(NULL)
}
InventorySearchLoopInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventorySearchLoopInfo.jfields(this)
    invisible(this)
}
InventorySearchLoopInfo.jnew_0 <- function() { this <- JR.newObject(InventorySearchLoopInfo.jclass); InventorySearchLoopInfo.jinit_0(this); this }

InventorySearchLoopInfo.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$CURRENT)
        JR.send(stringBuffer, "jm_appendint_1", this$currentPage)
        JR.send(stringBuffer, "jm_append_1", this$NUM)
        JR.send(stringBuffer, "jm_appendint_1", this$numberOfResults)
        JR.send(stringBuffer, "jm_append_1", this$LAST)
        JR.send(stringBuffer, "jm_appendint_1", this$lastPage)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(InventorySearchLoopInfo.jclass, "jm_toString_0", InventorySearchLoopInfo.jvm_toString_0)



