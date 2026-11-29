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
# package org.allbinary.graphics.j2me.workarea.tools

PointsDomUtil.jclass <- JR.newClass("PointsDomUtil", function() JObject.jclass, function() list(),
    list(LINES = NULL, POINTONE = NULL, POINTTWO = NULL, ROTATEDPOINTONE = NULL, ROTATEDPOINTTWO = NULL, LINE = NULL), FALSE)
PointsDomUtil.jcell_instance <- NULL
PointsDomUtil.jclinitDone <- FALSE
PointsDomUtil.jclinit <- function() {
    if (!PointsDomUtil.jclinitDone) {
        PointsDomUtil.jclinitDone <<- TRUE
        PointsDomUtil.jcell_instance <<- PointsDomUtil.jnew_0()
    }
    invisible(NULL)
}
PointsDomUtil.jstatic_instance <- function() { PointsDomUtil.jclinit(); PointsDomUtil.jcell_instance }
PointsDomUtil.jsetstatic_instance <- function(jvalue) { PointsDomUtil.jclinit(); PointsDomUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PointsDomUtil.jfields <- function(this) {
    this$LINES <- "lines"
    this$POINTONE <- "pointOne"
    this$POINTTWO <- "pointTwo"
    this$ROTATEDPOINTONE <- "rotatedPointOne"
    this$ROTATEDPOINTTWO <- "rotatedPointTwo"
    this$LINE <- "line"
    invisible(NULL)
}
PointsDomUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointsDomUtil.jfields(this)
    invisible(this)
}
PointsDomUtil.jnew_0 <- function() { this <- JR.newObject(PointsDomUtil.jclass); PointsDomUtil.jinit_0(this); this }

PointsDomUtil.jm_getInstance_0 <- function() {
        return(PointsDomUtil.jstatic_instance())
}

PointsDomUtil.jvm_toDom_2 <- function(this, canvasDom, pointVector) {
        tempPointVector <- JR.send(PointsUtil.jm_getInstance_0(), "jm_doTransforms_3", pointVector, JR.send(canvasDom, "jm_getAngle_0"), JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(JR.send(canvasDom, "jm_getDimension_0"), "jm_getWidth_0"), JR.send(JR.send(canvasDom, "jm_getDimension_0"), "jm_getHeight_0")))
        document <- WorkAreaJPanel.jm_getDocument_0()
        linesNode <- JR.send(document, "jm_createElement_1", this$LINES)
        size2 <- JR.send(tempPointVector, "jm_size_0")
        size <- JR.send(pointVector, "jm_size_0")
        firstPoint <- NULL
        rotatedFirstPoint <- NULL
        index <- 0
        if (index < size && index < size2) {
            rotatedFirstPoint <- JR.send(tempPointVector, "jm_get_1", index)
            firstPoint <- JR.send(pointVector, "jm_get_1", index)
            index <- JR.i32(index + 1)
        }
        while (index < size && index < size2) {
            lineNode <- JR.send(document, "jm_createElement_1", this$LINE)
            rotatedSecondPoint <- JR.send(tempPointVector, "jm_get_1", index)
            secondPoint <- JR.send(pointVector, "jm_get_1", index)
            pointOneNode <- JR.send(this, "jm_getPointNode_2", firstPoint, this$POINTONE)
            pointTwoNode <- JR.send(this, "jm_getPointNode_2", secondPoint, this$POINTTWO)
            rotatedPointOneNode <- JR.send(this, "jm_getPointNode_2", rotatedFirstPoint, this$ROTATEDPOINTONE)
            rotatedPointTwoNode <- JR.send(this, "jm_getPointNode_2", rotatedSecondPoint, this$ROTATEDPOINTTWO)
            JR.send(lineNode, "jm_appendChild_1", pointOneNode)
            JR.send(lineNode, "jm_appendChild_1", pointTwoNode)
            JR.send(lineNode, "jm_appendChild_1", rotatedPointOneNode)
            JR.send(lineNode, "jm_appendChild_1", rotatedPointTwoNode)
            firstPoint <- secondPoint
            rotatedFirstPoint <- rotatedSecondPoint
            JR.send(linesNode, "jm_appendChild_1", lineNode)
            index <- JR.i32(index + 1)
        }
        return(linesNode)
}
JR.defineMethod(PointsDomUtil.jclass, "jm_toDom_2", PointsDomUtil.jvm_toDom_2)

PointsDomUtil.jvm_getPointNode_2 <- function(this, point, pointName) {
        document <- WorkAreaJPanel.jm_getDocument_0()
        pointNode <- JR.send(document, "jm_createElement_1", pointName)
        xNode <- JR.send(document, "jm_createElement_1", JR.get(PositionStrings.jm_getInstance_0(), "X"))
        xTextNode <- JR.send(document, "jm_createTextNode_1", JR.str(JR.send(point, "jm_getX_0")))
        JR.send(xNode, "jm_appendChild_1", xTextNode)
        yNode <- JR.send(document, "jm_createElement_1", JR.get(PositionStrings.jm_getInstance_0(), "Y"))
        yTextNode <- JR.send(document, "jm_createTextNode_1", JR.str(JR.send(point, "jm_getY_0")))
        JR.send(yNode, "jm_appendChild_1", yTextNode)
        JR.send(pointNode, "jm_appendChild_1", xNode)
        JR.send(pointNode, "jm_appendChild_1", yNode)
        return(pointNode)
}
JR.defineMethod(PointsDomUtil.jclass, "jm_getPointNode_2", PointsDomUtil.jvm_getPointNode_2)



