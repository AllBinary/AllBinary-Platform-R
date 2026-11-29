# Generated Code Do Not Modify
# package org.allbinary.android

ToastUtil.jclass <- JR.newClass("ToastUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ToastUtil.jcell_instance <- NULL
ToastUtil.jclinitDone <- FALSE
ToastUtil.jclinit <- function() {
    if (!ToastUtil.jclinitDone) {
        ToastUtil.jclinitDone <<- TRUE
        ToastUtil.jcell_instance <<- ToastUtil.jnew_0()
    }
    invisible(NULL)
}
ToastUtil.jstatic_instance <- function() { ToastUtil.jclinit(); ToastUtil.jcell_instance }
ToastUtil.jsetstatic_instance <- function(jvalue) { ToastUtil.jclinit(); ToastUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ToastUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
ToastUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ToastUtil.jfields(this)
    invisible(this)
}
ToastUtil.jnew_0 <- function() { this <- JR.newObject(ToastUtil.jclass); ToastUtil.jinit_0(this); this }

ToastUtil.jm_getInstance_0 <- function() {
        return(ToastUtil.jstatic_instance())
}

ToastUtil.jvm_makeToast_4 <- function(this, view, context, message, time) {
        JR.send(view, "jm_post_1", ToastUtil_MakeToast.jnew_3(context, message, time))
}
JR.defineMethod(ToastUtil.jclass, "jm_makeToast_4", ToastUtil.jvm_makeToast_4)

#A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
ToastUtil_MakeToast.jclass <- JR.newClass("ToastUtil_MakeToast", function() JObject.jclass, function() list(Runnable.jclass),
    list(context = NULL, string = NULL, time = 0), FALSE)
ToastUtil_MakeToast.jclinitDone <- FALSE
ToastUtil_MakeToast.jclinit <- function() {
    if (!ToastUtil_MakeToast.jclinitDone) {
        ToastUtil_MakeToast.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ToastUtil_MakeToast.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ToastUtil_MakeToast.jinit_3 <- function(this, context, string, time) {
        JObject.jinit_0(this)
        ToastUtil_MakeToast.jfields(this)
            this$context <- context
            this$string <- string
            this$time <- time
        invisible(this)
}
ToastUtil_MakeToast.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ToastUtil_MakeToast.jclass); ToastUtil_MakeToast.jinit_3(this, jp1, jp2, jp3); this }

ToastUtil_MakeToast.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            jcaught1 <- tryCatch({
                JR.send(Toast.jm_makeText_3(this$context, this$string, this$time), "jm_show_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(ToastUtil_MakeToast.jclass, "jm_run_0", ToastUtil_MakeToast.jvm_run_0)




