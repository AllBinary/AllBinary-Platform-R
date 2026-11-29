# Generated Code Do Not Modify
# package org.allbinary.time

StupidTimer.jclass <- JR.newClass("StupidTimer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, nullUtil = NULL, threadObjectUtil = NULL), FALSE)
StupidTimer.jclinitDone <- FALSE
StupidTimer.jclinit <- function() {
    if (!StupidTimer.jclinitDone) {
        StupidTimer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StupidTimer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$nullUtil <- NullUtil.jm_getInstance_0()
    this$threadObjectUtil <- ThreadObjectUtil.jm_getInstance_0()
    invisible(NULL)
}
StupidTimer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StupidTimer.jfields(this)
    invisible(this)
}
StupidTimer.jnew_0 <- function() { this <- JR.newObject(StupidTimer.jclass); StupidTimer.jinit_0(this); this }

StupidTimer.jvm_visitBool_1 <- function(this, visitorInterface) {
        result <- JR.send(visitorInterface, "jm_visit_1", JR.get(this$nullUtil, "NULL_OBJECT"))
        result2 <- JR.send(result, "jm_booleanValue_0")
        return(result2)
}
JR.defineMethod(StupidTimer.jclass, "jm_visitBool_1", StupidTimer.jvm_visitBool_1)

StupidTimer.jvm_visit_2 <- function(this, visitorInterface, timeDelayHelper) {
        tookTooLong <- FALSE
        WAITING_FOR <- "Waiting for: "
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", WAITING_FOR), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", visitorInterface))), this, JR.get(this$commonStrings, "VISIT"))
        index <- 0
        while (JR.send(this, "jm_visitBool_1", visitorInterface)) {
            if (JR.irem(index, 10) == 0) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", WAITING_FOR), "jm_appendint_1", index)), this, JR.get(this$commonStrings, "VISIT"))
            }
            index <- JR.i32(index + 1)
            {
                JR.send(this$threadObjectUtil, "jm_waitObjectFor_2", this, 1800)
            }
            if (JR.send(timeDelayHelper, "jm_isTimeTNT_0")) {
                tookTooLong <- TRUE
                break
            }
        }
        if (tookTooLong) {
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "VISIT"), Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Took Too Long: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", visitorInterface)))))
        } else {
            PreLogUtil.jm_put_3(JR.toString(timeDelayHelper), this, JR.get(this$commonStrings, "VISIT"))
        }
}
JR.defineMethod(StupidTimer.jclass, "jm_visit_2", StupidTimer.jvm_visit_2)

StupidTimer.jvm_stopWaiting_0 <- function(this) {
        {
            JR.send(this$threadObjectUtil, "jm_notifyObject_1", this)
        }
}
JR.defineMethod(StupidTimer.jclass, "jm_stopWaiting_0", StupidTimer.jvm_stopWaiting_0)



