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
# package org.allbinary.animation.vector

VectorCenterGenerator.jclass <- JR.newClass("VectorCenterGenerator", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, minX = 0, minY = 0, maxX = 0, maxY = 0, dx = 0, dy = 0, width = 0, height = 0), FALSE)
VectorCenterGenerator.jclinitDone <- FALSE
VectorCenterGenerator.jclinit <- function() {
    if (!VectorCenterGenerator.jclinitDone) {
        VectorCenterGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorCenterGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$minX <- Integer.jstatic_MAX_VALUE()
    this$minY <- Integer.jstatic_MAX_VALUE()
    this$maxX <- Integer.jstatic_MIN_VALUE()
    this$maxY <- Integer.jstatic_MIN_VALUE()
    this$dx <- 0
    this$dy <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

VectorCenterGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorCenterGenerator.jfields(this)
    invisible(this)
}
VectorCenterGenerator.jnew_0 <- function() { this <- JR.newObject(VectorCenterGenerator.jclass); VectorCenterGenerator.jinit_0(this); this }

VectorCenterGenerator.jvm_calculate_1 <- function(this, hashMap) {
        graphicItemArray <- JR.send(JR.send(hashMap, "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(hashMap, "jm_get_1", JR.aget(graphicItemArray, index))
            if (JR.same(JR.send(item, "jm_getName_0"), LinesGraphicItem.jm_getStaticName_0())) {
                JR.send(this, "jm_getInstance_1", JR.send(JR.send(item, "jm_getPointsInterface_0"), "jm_getPoints_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("minX: ", JR.str(this$minX))), " minY: ")), JR.str(this$minY))), " maxX: ")), JR.str(this$maxX))), " maxY: ")), JR.str(this$maxY)), this, JR.get(this$commonStrings, "GET_INSTANCE"))
        JR.send(this, "jm_setWidth_1", JR.i32(this$maxX - this$minX))
        JR.send(this, "jm_setHeight_1", JR.i32(this$maxY - this$minY))
        max <- JR.send(this, "jm_getWidth_0")
        if (JR.send(this, "jm_getHeight_0") > max) {
            max <- JR.send(this, "jm_getHeight_0")
        }
        middle <- JR.idiv(max, 2)
        commonLabels <- CommonLabels.jm_getInstance_0()
        s <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL")), "jm_appendint_1", JR.send(this, "jm_getWidth_0")), "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL")), "jm_appendint_1", JR.send(this, "jm_getHeight_0")), "jm_append_1", " max: "), "jm_appendint_1", max), "jm_append_1", " middle: "), "jm_appendint_1", middle))
        JR.send(this$logUtil, "jm_putF_3", s, this, JR.get(this$commonStrings, "GET_INSTANCE"))
        currentMiddleX <- JR.i32(this$minX + JR.idiv(JR.send(this, "jm_getWidth_0"), 2))
        currentMiddleY <- JR.i32(this$minY + JR.idiv(JR.send(this, "jm_getHeight_0"), 2))
        this$dx <- JR.i32(middle - currentMiddleX)
        this$dy <- JR.i32(middle - currentMiddleY)
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_calculate_1", VectorCenterGenerator.jvm_calculate_1)

VectorCenterGenerator.jvm_transform_1 <- function(this, hashMap) {
        JR.send(this, "jm_calculate_1", hashMap)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", " dx: "), "jm_appendint_1", this$dx), "jm_append_1", " dy: "), "jm_appendint_1", this$dy)), this, JR.get(this$commonStrings, "GET_INSTANCE"))
        graphicItemArray <- JR.send(JR.send(hashMap, "jm_keySet_0"), "jm_toArray_0")
        size <- JR.alength(graphicItemArray)
        {
            index <- 0
            while (index < size) {
            item <- JR.send(hashMap, "jm_get_1", JR.aget(graphicItemArray, index))
            list <- VectorCenterGenerator.jm_translate_3(JR.send(JR.send(item, "jm_getPointsInterface_0"), "jm_getPoints_0"), this$dx, this$dy)
            newPoints <- Points.jnew_0()
            JR.send(newPoints, "jm_addPoints_1", list)
            JR.send(item, "jm_setPointsInterface_1", newPoints)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_transform_1", VectorCenterGenerator.jvm_transform_1)

VectorCenterGenerator.jvm_getInstance_1 <- function(this, pointVector) {
        jcaught1 <- tryCatch({
            size <- JR.send(pointVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                point <- JR.send(pointVector, "jm_get_1", index)
                if (JR.send(point, "jm_getX_0") < this$minX) {
                    this$minX <- JR.send(point, "jm_getX_0")
                }
                if (JR.send(point, "jm_getX_0") > this$maxX) {
                    this$maxX <- JR.send(point, "jm_getX_0")
                }
                if (JR.send(point, "jm_getY_0") < this$minY) {
                    this$minY <- JR.send(point, "jm_getY_0")
                }
                if (JR.send(point, "jm_getY_0") > this$maxY) {
                    this$maxY <- JR.send(point, "jm_getY_0")
                }
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET_INSTANCE"), e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_getInstance_1", VectorCenterGenerator.jvm_getInstance_1)

VectorCenterGenerator.jm_translate_3 <- function(list, x, y) {
        graphicsPipe <- BasicGraphicsPipeline.jnew_1(list)
        JR.send(graphicsPipe, "jm_createMatrix_0")
        JR.send(graphicsPipe, "jm_translate_2", x, y)
        return(JR.send(graphicsPipe, "jm_getMatrix_0"))
}

VectorCenterGenerator.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_getWidth_0", VectorCenterGenerator.jvm_getWidth_0)

VectorCenterGenerator.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_setWidth_1", VectorCenterGenerator.jvm_setWidth_1)

VectorCenterGenerator.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_getHeight_0", VectorCenterGenerator.jvm_getHeight_0)

VectorCenterGenerator.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(VectorCenterGenerator.jclass, "jm_setHeight_1", VectorCenterGenerator.jvm_setHeight_1)



