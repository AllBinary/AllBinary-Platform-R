# Generated Code Do Not Modify
# package org.allbinary.graphics.form

ABCustomForm.jclass <- JR.newClass("ABCustomForm", function() AllBinaryCustomScreen.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
ABCustomForm.jclinitDone <- FALSE
ABCustomForm.jclinit <- function() {
    if (!ABCustomForm.jclinitDone) {
        ABCustomForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABCustomForm.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

ABCustomForm.jinit_4 <- function(this, title, items, backgroundBasicColor, foregroundBasicColor) {
    AllBinaryCustomScreen.jinit_0(this)
    ABCustomForm.jfields(this)
    invisible(this)
}
ABCustomForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ABCustomForm.jclass); ABCustomForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

ABCustomForm.jvm_getAllitems_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(ABCustomForm.jclass, "jm_getAllitems_0", ABCustomForm.jvm_getAllitems_0)

ABCustomForm.jvm_size_0 <- function(this) {
        return(0)
}
JR.defineMethod(ABCustomForm.jclass, "jm_size_0", ABCustomForm.jvm_size_0)

ABCustomForm.jvm_setSelectedIndex_1 <- function(this, index) {
}
JR.defineMethod(ABCustomForm.jclass, "jm_setSelectedIndex_1", ABCustomForm.jvm_setSelectedIndex_1)

ABCustomForm.jvm_getSelectedIndex_0 <- function(this) {
        return(0)
}
JR.defineMethod(ABCustomForm.jclass, "jm_getSelectedIndex_0", ABCustomForm.jvm_getSelectedIndex_0)

ABCustomForm.jvm_deleteAll_0 <- function(this) {
}
JR.defineMethod(ABCustomForm.jclass, "jm_deleteAll_0", ABCustomForm.jvm_deleteAll_0)

ABCustomForm.jvm_delete_1 <- function(this, itemNum) {
}
JR.defineMethod(ABCustomForm.jclass, "jm_delete_1", ABCustomForm.jvm_delete_1)

ABCustomForm.jvm_append_1 <- function(this, item) {
        return(JR.i32(-1))
}
JR.defineMethod(ABCustomForm.jclass, "jm_append_1", ABCustomForm.jvm_append_1)

ABCustomForm.jvm_insert_2 <- function(this, itemNum, item) {
}
JR.defineMethod(ABCustomForm.jclass, "jm_insert_2", ABCustomForm.jvm_insert_2)

ABCustomForm.jvm_set_2 <- function(this, itemNum, item) {
}
JR.defineMethod(ABCustomForm.jclass, "jm_set_2", ABCustomForm.jvm_set_2)

ABCustomForm.jvm_get_1 <- function(this, itemNum) {
        return(ABCustomItem.jm_getNullInstance_0())
}
JR.defineMethod(ABCustomForm.jclass, "jm_get_1", ABCustomForm.jvm_get_1)

ABCustomForm.jvm_getWidth_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ABCustomForm.jclass, "jm_getWidth_0", ABCustomForm.jvm_getWidth_0)

ABCustomForm.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(ABCustomForm.jclass, "jm_paint_1", ABCustomForm.jvm_paint_1)

ABCustomForm.jvm_getTitle_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ABCustomForm.jclass, "jm_getTitle_0", ABCustomForm.jvm_getTitle_0)



