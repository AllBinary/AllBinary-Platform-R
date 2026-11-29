# Generated Code Do Not Modify
# package org.allbinary.android

ViewSwapper.jclass <- JR.newClass("ViewSwapper", function() JObject.jclass, function() list(),
    list(rootViewId = 0, activity = NULL, currentMainViewId = 0, mainViewArray = NULL, topViewArray = NULL), FALSE)
ViewSwapper.jcell_NULL_VIEW_ARRAY <- NULL
ViewSwapper.jclinitDone <- FALSE
ViewSwapper.jclinit <- function() {
    if (!ViewSwapper.jclinitDone) {
        ViewSwapper.jclinitDone <<- TRUE
        ViewSwapper.jcell_NULL_VIEW_ARRAY <<- JR.newArray(NULL, 0)
    }
    invisible(NULL)
}
ViewSwapper.jstatic_NULL_VIEW_ARRAY <- function() { ViewSwapper.jclinit(); ViewSwapper.jcell_NULL_VIEW_ARRAY }
ViewSwapper.jsetstatic_NULL_VIEW_ARRAY <- function(jvalue) { ViewSwapper.jclinit(); ViewSwapper.jcell_NULL_VIEW_ARRAY <<- jvalue; invisible(jvalue) }

ViewSwapper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$currentMainViewId <- JR.i32(-1)
    this$mainViewArray <- ViewSwapper.jstatic_NULL_VIEW_ARRAY()
    this$topViewArray <- ViewSwapper.jstatic_NULL_VIEW_ARRAY()
    invisible(NULL)
}

ViewSwapper.jinit_2 <- function(this, activity, rootViewId) {
    JObject.jinit_0(this)
    ViewSwapper.jfields(this)
        this$activity <- activity
        this$rootViewId <- rootViewId
    invisible(this)
}
ViewSwapper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ViewSwapper.jclass); ViewSwapper.jinit_2(this, jp1, jp2); this }

ViewSwapper.jvm_setMainViews_1 <- function(this, viewArray) {
        this$mainViewArray <- viewArray
}
JR.defineMethod(ViewSwapper.jclass, "jm_setMainViews_1", ViewSwapper.jvm_setMainViews_1)

ViewSwapper.jvm_setTopViewArray_1 <- function(this, topViewArray) {
        this$topViewArray <- topViewArray
}
JR.defineMethod(ViewSwapper.jclass, "jm_setTopViewArray_1", ViewSwapper.jvm_setTopViewArray_1)

ViewSwapper.jvm_setMainView_1 <- function(this, id) {
        viewGroup <- JR.send(this$activity, "jm_findViewById_1", this$rootViewId)
        if (id != this$currentMainViewId) {
            {
                index <- 0
                while (index < JR.alength(this$topViewArray)) {
                JR.send(viewGroup, "jm_removeView_1", JR.aget(this$topViewArray, index))
                    index <- JR.i32(index + 1)
                }
            }
            {
                index <- 0
                while (index < JR.alength(this$mainViewArray)) {
                if (!JR.same(id, JR.send(JR.aget(this$mainViewArray, index), "jm_getId_0"))) {
                    JR.send(viewGroup, "jm_removeView_1", JR.aget(this$mainViewArray, index))
                }
                    index <- JR.i32(index + 1)
                }
            }
            {
                index <- 0
                while (index < JR.alength(this$mainViewArray)) {
                if (JR.same(id, JR.send(JR.aget(this$mainViewArray, index), "jm_getId_0"))) {
                    JR.send(viewGroup, "jm_addView_1", JR.aget(this$mainViewArray, index))
                    this$currentMainViewId <- id
                }
                    index <- JR.i32(index + 1)
                }
            }
            {
                index <- 0
                while (index < JR.alength(this$topViewArray)) {
                JR.send(viewGroup, "jm_addView_1", JR.aget(this$topViewArray, index))
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(ViewSwapper.jclass, "jm_setMainView_1", ViewSwapper.jvm_setMainView_1)



