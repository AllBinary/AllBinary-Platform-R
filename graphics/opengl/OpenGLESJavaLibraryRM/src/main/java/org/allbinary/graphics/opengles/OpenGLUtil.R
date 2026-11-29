# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

OpenGLUtil.jclass <- JR.newClass("OpenGLUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, renderStrings = NULL, canvasStrings = NULL, displayInfoSingleton = NULL, preResourceImageUtil = NULL, lockObject = NULL, anyType = NULL, list = NULL, runnableList = NULL, created = FALSE, surfaceCreatedAndInitialized = FALSE), FALSE)
OpenGLUtil.jcell_instance <- NULL
OpenGLUtil.jclinitDone <- FALSE
OpenGLUtil.jclinit <- function() {
    if (!OpenGLUtil.jclinitDone) {
        OpenGLUtil.jclinitDone <<- TRUE
        OpenGLUtil.jcell_instance <<- OpenGLUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLUtil.jstatic_instance <- function() { OpenGLUtil.jclinit(); OpenGLUtil.jcell_instance }
OpenGLUtil.jsetstatic_instance <- function(jvalue) { OpenGLUtil.jclinit(); OpenGLUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$renderStrings <- RendererStrings.jm_getInstance_0()
    this$canvasStrings <- CanvasStrings.jm_getInstance_0()
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
    this$lockObject <- SynchObject.jnew_0()
    this$anyType <- SynchObject.jnew_0()
    this$list <- BasicArrayListD.jnew_0()
    this$runnableList <- BasicArrayListD.jnew_0()
    this$created <- FALSE
    this$surfaceCreatedAndInitialized <- FALSE
    invisible(NULL)
}
OpenGLUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLUtil.jfields(this)
    invisible(this)
}
OpenGLUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLUtil.jclass); OpenGLUtil.jinit_0(this); this }

OpenGLUtil.jm_getInstance_0 <- function() {
        return(OpenGLUtil.jstatic_instance())
}

OpenGLUtil.jvm_onSurfaceCreated_1 <- function(this, gl) {
        jcaught1 <- tryCatch({
            if (!this$created) {
                this$created <- TRUE
                PreLogUtil.jm_put_3(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), JR.str(JR.toString(OpenGLCapabilities.jm_getInstance_0()))), this, JR.get(this$renderStrings, "ON_SURFACE_CREATED"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$renderStrings, "ON_SURFACE_CREATED"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OpenGLUtil.jclass, "jm_onSurfaceCreated_1", OpenGLUtil.jvm_onSurfaceCreated_1)

OpenGLUtil.jvm_onSurfaceCreated_2 <- function(this, gl, loadTextures) {
        jcaught1 <- tryCatch({
            JR.send(loadTextures, "jm_load_1", gl)
            JR.send(OpenGLLogUtil.jm_getInstance_0(), "jm_logError_1", gl)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$renderStrings, "ON_SURFACE_CREATED"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OpenGLUtil.jclass, "jm_onSurfaceCreated_2", OpenGLUtil.jvm_onSurfaceCreated_2)

OpenGLUtil.jvm_onSurfaceChanged_2 <- function(this, gl, graphics) {
        if (!this$surfaceCreatedAndInitialized) {
            JR.send(graphics, "jm_init_0")
            this$surfaceCreatedAndInitialized <- TRUE
        }
        JR.send(graphics, "jm_update_0")
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_update_1", graphics)
        JR.send((OpenGLImageCacheFactory.jm_getInstance_0()), "jm_update_1", gl)
        JR.send(this, "jm_processRunnables_0")
        JR.send(this, "jm_set_1", gl)
}
JR.defineMethod(OpenGLUtil.jclass, "jm_onSurfaceChanged_2", OpenGLUtil.jvm_onSurfaceChanged_2)

OpenGLUtil.jvm_addImage_1 <- function(this, image) {
        encapsulateImage <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", image)
        if (!JR.same(encapsulateImage, image)) {
            {
                JR.send(this$list, "jm_add_1", encapsulateImage)
            }
            return(encapsulateImage)
        }
        return(image)
}
JR.defineMethod(OpenGLUtil.jclass, "jm_addImage_1", OpenGLUtil.jvm_addImage_1)

OpenGLUtil.jvm_clear_0 <- function(this) {
        {
            JR.send(this$list, "jm_clear_0")
        }
}
JR.defineMethod(OpenGLUtil.jclass, "jm_clear_0", OpenGLUtil.jvm_clear_0)

OpenGLUtil.jvm_addRunnable_1 <- function(this, runnable) {
        {
            if (!JR.send(this$runnableList, "jm_contains_1", runnable)) {
                JR.send(this$runnableList, "jm_add_1", runnable)
                JR.send(this$displayInfoSingleton, "jm_add_1", JR.get(this$canvasStrings, "SCALED_IMAGES"))
            }
        }
}
JR.defineMethod(OpenGLUtil.jclass, "jm_addRunnable_1", OpenGLUtil.jvm_addRunnable_1)

OpenGLUtil.jvm_processRunnables_0 <- function(this) {
        {
            runnable <- NULL
            size <- JR.send(this$runnableList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                runnable <- JR.send(this$runnableList, "jm_get_1", index)
                JR.send(runnable, "jm_run_0")
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this$runnableList, "jm_clear_0")
        }
}
JR.defineMethod(OpenGLUtil.jclass, "jm_processRunnables_0", OpenGLUtil.jvm_processRunnables_0)

OpenGLUtil.jvm_set_1 <- function(this, gl) {
        size <- JR.send(this$list, "jm_size_0")
        image <- NULL
        {
            index2 <- 0
            while (index2 < size) {
            image <- JR.send(this$list, "jm_get_1", index2)
            JR.send(image, "jm_set_1", gl)
                index2 <- JR.i32(index2 + 1)
            }
        }
}
JR.defineMethod(OpenGLUtil.jclass, "jm_set_1", OpenGLUtil.jvm_set_1)



