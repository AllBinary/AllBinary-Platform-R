# Generated Code Do Not Modify
# package org.allbinary.configuration

ApplicationConfiguration.jclass <- JR.newClass("ApplicationConfiguration", function() JObject.jclass, function() list(),
    list(logUtil = NULL, fullscreen = FALSE, showTitleBar = FALSE, progressBarView = FALSE, FILE = NULL), FALSE)
ApplicationConfiguration.jcell_instance <- NULL
ApplicationConfiguration.jclinitDone <- FALSE
ApplicationConfiguration.jclinit <- function() {
    if (!ApplicationConfiguration.jclinitDone) {
        ApplicationConfiguration.jclinitDone <<- TRUE
        ApplicationConfiguration.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
ApplicationConfiguration.jstatic_instance <- function() { ApplicationConfiguration.jclinit(); ApplicationConfiguration.jcell_instance }
ApplicationConfiguration.jsetstatic_instance <- function(jvalue) { ApplicationConfiguration.jclinit(); ApplicationConfiguration.jcell_instance <<- jvalue; invisible(jvalue) }

ApplicationConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$fullscreen <- TRUE
    this$showTitleBar <- FALSE
    this$progressBarView <- FALSE
    this$FILE <- "ReloadConfiguration.dat"
    invisible(NULL)
}

ApplicationConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ApplicationConfiguration.jfields(this)
        jcaught1 <- tryCatch({
            if (JR.send(FileFactory.jm_getInstance_0(), "jm_isFile_1", this$FILE)) {
                JR.send(this, "jm_read_0")
            } else {
                JR.send(this, "jm_write_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
ApplicationConfiguration.jnew_0 <- function() { this <- JR.newObject(ApplicationConfiguration.jclass); ApplicationConfiguration.jinit_0(this); this }

ApplicationConfiguration.jm_getInstance_0 <- function() {
        if (JR.same(ApplicationConfiguration.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            ApplicationConfiguration.jsetstatic_instance(ApplicationConfiguration.jnew_0())
        }
        return(ApplicationConfiguration.jstatic_instance())
}

ApplicationConfiguration.jvm_read_0 <- function(this) {
        fileInputStreamFactory <- FileStreamFactory.jm_getInstance_0()
        fileInputStream <- JR.send(fileInputStreamFactory, "jm_getFileInputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$FILE)
        dataInputStream <- AbDataInputStream.jnew_1(fileInputStream)
        fullScreen <- JR.send(dataInputStream, "jm_readInt_0")
        if (fullScreen == 0) {
            JR.send(this, "jm_setFullscreen_1", FALSE)
        } else if (fullScreen == 1) {
            JR.send(this, "jm_setFullscreen_1", TRUE)
        } else {
            JR.throw(Exception.jnew_1("Invalid FullScreen ActivityConfiguration"))
        }
        progressBarView <- JR.send(dataInputStream, "jm_readInt_0")
        if (progressBarView == 0) {
            JR.send(this, "jm_setProgressBarView_1", FALSE)
        } else if (progressBarView == 1) {
            JR.send(this, "jm_setProgressBarView_1", TRUE)
        } else {
            JR.throw(Exception.jnew_1("Invalid ProgressBarView ActivityConfiguration"))
        }
        showTitleBar <- JR.send(dataInputStream, "jm_readInt_0")
        if (showTitleBar == 0) {
            JR.send(this, "jm_setShowTitleBar_1", FALSE)
        } else if (showTitleBar == 1) {
            JR.send(this, "jm_setShowTitleBar_1", TRUE)
        } else {
            JR.throw(Exception.jnew_1("Invalid ShowTitleBar ActivityConfiguration"))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Read Configuration: ", JR.str(JR.send(this, "jm_toString_0"))), this, "read")
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_read_0", ApplicationConfiguration.jvm_read_0)

ApplicationConfiguration.jvm_write_0 <- function(this) {
        closeable <- NullCloseable.jstatic_NULL_CLOSEABLE()
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Write Configuration: ", JR.str(JR.send(this, "jm_toString_0"))), this, "write")
            fileInputStreamFactory <- FileStreamFactory.jm_getInstance_0()
            fileOutputStream <- JR.send(fileInputStreamFactory, "jm_getFileOutputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$FILE)
            dataOutputStream <- AbDataOutputStream.jnew_1(fileOutputStream)
            closeable <- dataOutputStream
            if (JR.send(this, "jm_isFullscreen_0")) {
                JR.send(dataOutputStream, "jm_writeInt_1", 1)
            } else {
                JR.send(dataOutputStream, "jm_writeInt_1", 0)
            }
            if (JR.send(this, "jm_isProgressBarView_0")) {
                JR.send(dataOutputStream, "jm_writeInt_1", 1)
            } else {
                JR.send(dataOutputStream, "jm_writeInt_1", 0)
            }
            if (JR.send(this, "jm_isShowTitleBar_0")) {
                JR.send(dataOutputStream, "jm_writeInt_1", 1)
            } else {
                JR.send(dataOutputStream, "jm_writeInt_1", 0)
            }
            JR.send(dataOutputStream, "jm_flush_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", closeable)
        })
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_write_0", ApplicationConfiguration.jvm_write_0)

ApplicationConfiguration.jvm_update_1 <- function(this, gameFeature) {
        if (JR.same(gameFeature, JR.get(MainFeatureFactory.jm_getInstance_0(), "FULL_SCREEN"))) {
            features <- Features.jm_getInstance_0()
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                if (!JR.send(this, "jm_isFullscreen_0")) {
                    JR.send(this, "jm_setFullscreen_1", TRUE)
                    JR.send(this, "jm_write_0")
                }
            } else {
                if (JR.send(this, "jm_isFullscreen_0")) {
                    JR.send(this, "jm_setFullscreen_1", FALSE)
                    JR.send(this, "jm_write_0")
                }
            }
        }
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_update_1", ApplicationConfiguration.jvm_update_1)

ApplicationConfiguration.jvm_setFullscreen_1 <- function(this, fullscreen) {
        this$fullscreen <- fullscreen
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_setFullscreen_1", ApplicationConfiguration.jvm_setFullscreen_1)

ApplicationConfiguration.jvm_isFullscreen_0 <- function(this) {
        return(this$fullscreen)
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_isFullscreen_0", ApplicationConfiguration.jvm_isFullscreen_0)

ApplicationConfiguration.jvm_setShowTitleBar_1 <- function(this, showTitleBar) {
        this$showTitleBar <- showTitleBar
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_setShowTitleBar_1", ApplicationConfiguration.jvm_setShowTitleBar_1)

ApplicationConfiguration.jvm_isShowTitleBar_0 <- function(this) {
        return(this$showTitleBar)
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_isShowTitleBar_0", ApplicationConfiguration.jvm_isShowTitleBar_0)

ApplicationConfiguration.jvm_setProgressBarView_1 <- function(this, progressBarView) {
        this$progressBarView <- progressBarView
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_setProgressBarView_1", ApplicationConfiguration.jvm_setProgressBarView_1)

ApplicationConfiguration.jvm_isProgressBarView_0 <- function(this) {
        return(this$progressBarView)
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_isProgressBarView_0", ApplicationConfiguration.jvm_isProgressBarView_0)

ApplicationConfiguration.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "isFullscreen: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isFullscreen_0"))
        JR.send(stringBuffer, "jm_append_1", " isProgressBarView: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isProgressBarView_0"))
        JR.send(stringBuffer, "jm_append_1", " isShowTitleBar: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isShowTitleBar_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ApplicationConfiguration.jclass, "jm_toString_0", ApplicationConfiguration.jvm_toString_0)



