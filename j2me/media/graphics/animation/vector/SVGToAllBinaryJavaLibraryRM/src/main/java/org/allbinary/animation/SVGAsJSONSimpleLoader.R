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
# package org.allbinary.animation

SVGAsJSONSimpleLoader.jclass <- JR.newClass("SVGAsJSONSimpleLoader", function() JObject.jclass, function() list(),
    list(graphicsStrings = NULL, shapeTypeFactory = NULL, KEY_SVG = NULL, KEY_X1 = NULL, KEY_Y1 = NULL, KEY_X2 = NULL, KEY_Y2 = NULL, KEY_CX = NULL, KEY_CY = NULL, KEY_R = NULL, KEY_X = NULL, KEY_Y = NULL, ERROR_PARSE_SVG_JSON = NULL, ERROR_MISSING_KEY_PREFIX = NULL, ERROR_INVALID_NUMBER_PREFIX = NULL, ERROR_EXPECTED_OBJECT_PREFIX = NULL, EMPTY_POINTS = NULL, SHAPE_SEPARATOR = NULL, CIRCLE_SEGMENTS = 0), FALSE)
SVGAsJSONSimpleLoader.jcell_instance <- NULL
SVGAsJSONSimpleLoader.jclinitDone <- FALSE
SVGAsJSONSimpleLoader.jclinit <- function() {
    if (!SVGAsJSONSimpleLoader.jclinitDone) {
        SVGAsJSONSimpleLoader.jclinitDone <<- TRUE
        SVGAsJSONSimpleLoader.jcell_instance <<- SVGAsJSONSimpleLoader.jnew_0()
    }
    invisible(NULL)
}
SVGAsJSONSimpleLoader.jstatic_instance <- function() { SVGAsJSONSimpleLoader.jclinit(); SVGAsJSONSimpleLoader.jcell_instance }
SVGAsJSONSimpleLoader.jsetstatic_instance <- function(jvalue) { SVGAsJSONSimpleLoader.jclinit(); SVGAsJSONSimpleLoader.jcell_instance <<- jvalue; invisible(jvalue) }

SVGAsJSONSimpleLoader.jfields <- function(this) {
    this$graphicsStrings <- GraphicsStrings.jm_getInstance_0()
    this$shapeTypeFactory <- ShapeTypeFactory.jm_getInstance_0()
    this$KEY_SVG <- "svg"
    this$KEY_X1 <- "x1"
    this$KEY_Y1 <- "y1"
    this$KEY_X2 <- "x2"
    this$KEY_Y2 <- "y2"
    this$KEY_CX <- "cx"
    this$KEY_CY <- "cy"
    this$KEY_R <- "r"
    this$KEY_X <- JR.get(PositionStrings.jm_getInstance_0(), "X")
    this$KEY_Y <- JR.get(PositionStrings.jm_getInstance_0(), "Y")
    this$ERROR_PARSE_SVG_JSON <- "Unable to parse SVG JSON"
    this$ERROR_MISSING_KEY_PREFIX <- "Missing key: "
    this$ERROR_INVALID_NUMBER_PREFIX <- "Invalid number for key: "
    this$ERROR_EXPECTED_OBJECT_PREFIX <- "Expected object for: "
    this$EMPTY_POINTS <- PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0()
    this$SHAPE_SEPARATOR <- JR.arrayOf(numeric(0), 1000, 1000)
    this$CIRCLE_SEGMENTS <- 16
    invisible(NULL)
}
SVGAsJSONSimpleLoader.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SVGAsJSONSimpleLoader.jfields(this)
    invisible(this)
}
SVGAsJSONSimpleLoader.jnew_0 <- function() { this <- JR.newObject(SVGAsJSONSimpleLoader.jclass); SVGAsJSONSimpleLoader.jinit_0(this); this }

SVGAsJSONSimpleLoader.jm_getInstance_0 <- function() {
        return(SVGAsJSONSimpleLoader.jstatic_instance())
}

SVGAsJSONSimpleLoader.jvm_load_1 <- function(this, svgAsJson) {
        if (is.null(svgAsJson)) {
            return(this$EMPTY_POINTS)
        }
        jcaught1 <- tryCatch({
            root <- JSONObject.jnew_1(svgAsJson)
            svgValue <- JR.send(root, "jm_opt_1", this$KEY_SVG)
            svg <- (if (is.null(svgValue)) root else JR.send(this, "jm_asObject_2", svgValue, this$KEY_SVG))
            pointVector <- BasicArrayListD.jnew_0()
            objectArray <- JR.send(svg, "jm_keysAsArray_0")
            size <- JR.alength(objectArray)
            {
                index <- 0
                while (index < size) {
                key <- JR.aget(objectArray, index)
                value <- JR.send(svg, "jm_opt_1", key)
                if (JR.equals(JR.get(this$shapeTypeFactory, "KEY_LINE"), key)) {
                    JR.send(this, "jm_addShapes_3", pointVector, value, JR.get(this$shapeTypeFactory, "LINE"))
                } else if (JR.equals(this$shapeTypeFactory, key)) {
                    JR.send(this, "jm_addShapes_3", pointVector, value, JR.get(this$shapeTypeFactory, "CIRCLE"))
                } else if (JR.equals(JR.get(this$shapeTypeFactory, "KEY_RECT"), key) || JR.equals(JR.get(this$shapeTypeFactory, "KEY_RECTANGLE"), key)) {
                    JR.send(this, "jm_addShapes_3", pointVector, value, JR.get(this$shapeTypeFactory, "RECTANGLE"))
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(JR.send(this, "jm_toPoints_1", pointVector))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, JSONException.jclass)) {
                e <- jcaught1
            JR.throw(IllegalArgumentException.jnew_2(this$ERROR_PARSE_SVG_JSON, e))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_load_1", SVGAsJSONSimpleLoader.jvm_load_1)

SVGAsJSONSimpleLoader.jvm_addShapes_3 <- function(this, pointVector, value, shapeType) {
        if (JR.instanceOf(value, JSONArray.jclass)) {
            array <- value
            size <- JR.send(array, "jm_length_0")
            {
                index <- 0
                while (index < size) {
                JR.send(this, "jm_addShape_3", pointVector, JR.send(array, "jm_opt_1", index), shapeType)
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.send(this, "jm_addShape_3", pointVector, value, shapeType)
        }
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addShapes_3", SVGAsJSONSimpleLoader.jvm_addShapes_3)

SVGAsJSONSimpleLoader.jvm_addShape_3 <- function(this, pointVector, value, shapeType) {
        shape <- JR.send(this, "jm_asObject_2", value, JR.send(shapeType, "jm_getName_0"))
        if (JR.same(shapeType, JR.get(this$shapeTypeFactory, "LINE"))) {
            JR.send(this, "jm_addLine_2", pointVector, shape)
        } else if (JR.same(shapeType, JR.get(this$shapeTypeFactory, "CIRCLE"))) {
            JR.send(this, "jm_addCircle_2", pointVector, shape)
        } else {
            JR.send(this, "jm_addRectangle_2", pointVector, shape)
        }
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addShape_3", SVGAsJSONSimpleLoader.jvm_addShape_3)

SVGAsJSONSimpleLoader.jvm_addLine_2 <- function(this, pointVector, line) {
        JR.send(this, "jm_addPoint_3", pointVector, JR.send(this, "jm_readInt_2", line, this$KEY_X1), JR.send(this, "jm_readInt_2", line, this$KEY_Y1))
        JR.send(this, "jm_addPoint_3", pointVector, JR.send(this, "jm_readInt_2", line, this$KEY_X2), JR.send(this, "jm_readInt_2", line, this$KEY_Y2))
        JR.send(this, "jm_addSeparator_1", pointVector)
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addLine_2", SVGAsJSONSimpleLoader.jvm_addLine_2)

SVGAsJSONSimpleLoader.jvm_addCircle_2 <- function(this, pointVector, circle) {
        cx <- JR.send(this, "jm_readInt_2", circle, this$KEY_CX)
        cy <- JR.send(this, "jm_readInt_2", circle, this$KEY_CY)
        radius <- JR.send(this, "jm_readInt_2", circle, this$KEY_R)
        {
            index <- 0
            while (index <= this$CIRCLE_SEGMENTS) {
            angle <- (Math.jstatic_PI() * 2.0 * index) / this$CIRCLE_SEGMENTS
            x <- Math.jm_round_1(cx + (Math.jm_cos_1(angle) * radius))
            y <- Math.jm_round_1(cy + (Math.jm_sin_1(angle) * radius))
            JR.send(this, "jm_addPoint_3", pointVector, x, y)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_addSeparator_1", pointVector)
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addCircle_2", SVGAsJSONSimpleLoader.jvm_addCircle_2)

SVGAsJSONSimpleLoader.jvm_addRectangle_2 <- function(this, pointVector, rectangle) {
        x <- JR.send(this, "jm_readInt_3", rectangle, this$KEY_X, 0)
        y <- JR.send(this, "jm_readInt_3", rectangle, this$KEY_Y, 0)
        width <- JR.send(this, "jm_readInt_2", rectangle, JR.get(this$graphicsStrings, "WIDTH"))
        height <- JR.send(this, "jm_readInt_2", rectangle, JR.get(this$graphicsStrings, "HEIGHT"))
        JR.send(this, "jm_addPoint_3", pointVector, x, y)
        JR.send(this, "jm_addPoint_3", pointVector, JR.i32(x + width), y)
        JR.send(this, "jm_addPoint_3", pointVector, JR.i32(x + width), JR.i32(y + height))
        JR.send(this, "jm_addPoint_3", pointVector, x, JR.i32(y + height))
        JR.send(this, "jm_addPoint_3", pointVector, x, y)
        JR.send(this, "jm_addSeparator_1", pointVector)
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addRectangle_2", SVGAsJSONSimpleLoader.jvm_addRectangle_2)

SVGAsJSONSimpleLoader.jvm_addPoint_3 <- function(this, pointVector, x, y) {
        JR.send(pointVector, "jm_add_1", JR.arrayOf(numeric(0), x, y))
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addPoint_3", SVGAsJSONSimpleLoader.jvm_addPoint_3)

SVGAsJSONSimpleLoader.jvm_addSeparator_1 <- function(this, pointVector) {
        JR.send(pointVector, "jm_add_1", JR.arrayOf(numeric(0), JR.aget(this$SHAPE_SEPARATOR, 0), JR.aget(this$SHAPE_SEPARATOR, 1)))
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_addSeparator_1", SVGAsJSONSimpleLoader.jvm_addSeparator_1)

SVGAsJSONSimpleLoader.jvm_readInt_2 <- function(this, anyType, key) {
        value <- JR.send(anyType, "jm_get_1", key)
        if (is.null(value)) {
            JR.throw(IllegalArgumentException.jnew_1(JR.concat(JR.str(this$ERROR_MISSING_KEY_PREFIX), JR.str(key))))
        }
        return(JR.send(this, "jm_toInt_2", value, key))
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_readInt_2", SVGAsJSONSimpleLoader.jvm_readInt_2)

SVGAsJSONSimpleLoader.jvm_readInt_3 <- function(this, anyType, key, defaultValue) {
        jcaught1 <- tryCatch({
            if (JR.send(anyType, "jm_has_1", key)) {
                value <- JR.send(anyType, "jm_get_1", key)
                return(JR.send(this, "jm_toInt_2", value, key))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(e, "jm_printStackTrace_0")
            } else JR.throw(jcaught1)
        }
        return(defaultValue)
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_readInt_3", SVGAsJSONSimpleLoader.jvm_readInt_3)

SVGAsJSONSimpleLoader.jvm_toInt_2 <- function(this, value, key) {
        if (JR.instanceOf(value, Number.jclass)) {
            return(Math.jm_round_1(JR.send((value), "jm_doubleValue_0")))
        }
        if (is.character(value)) {
            return(Math.jm_round_1(Double.jm_parseDouble_1(value)))
        }
        JR.throw(IllegalArgumentException.jnew_1(JR.concat(JR.str(this$ERROR_INVALID_NUMBER_PREFIX), JR.str(key))))
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_toInt_2", SVGAsJSONSimpleLoader.jvm_toInt_2)

SVGAsJSONSimpleLoader.jvm_asObject_2 <- function(this, value, name) {
        if (JR.instanceOf(value, JSONObject.jclass)) {
            return(value)
        }
        JR.throw(IllegalArgumentException.jnew_1(JR.concat(JR.str(this$ERROR_EXPECTED_OBJECT_PREFIX), JR.str(name))))
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_asObject_2", SVGAsJSONSimpleLoader.jvm_asObject_2)

SVGAsJSONSimpleLoader.jvm_toPoints_1 <- function(this, pointVector) {
        if (JR.send(pointVector, "jm_size_0") == 0) {
            return(this$EMPTY_POINTS)
        }
        points <- JR.newArray(0, JR.send(pointVector, "jm_size_0"), 2)
        {
            index <- 0
            while (index < JR.send(pointVector, "jm_size_0")) {
            point <- JR.send(pointVector, "jm_get_1", index)
            JR.aset(points, index, point)
                index <- JR.i32(index + 1)
            }
        }
        return(points)
}
JR.defineMethod(SVGAsJSONSimpleLoader.jclass, "jm_toPoints_1", SVGAsJSONSimpleLoader.jvm_toPoints_1)

SVGAsJSONSimpleLoader.jm_main_1 <- function(args) {
        svgAsJson <- JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("{\"svg\": {\n", "    \"rect\": {\n")), "        \"width\": 20,\n")), "        \"fill\": \"#008c00\",\n")), "        \"height\": 20\n")), "    },\n")), "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n")), "    \"width\": 20,\n")), "    \"height\": 20\n")), "}}\n")
        points <- JR.send(SVGAsJSONSimpleLoader.jm_getInstance_0(), "jm_load_1", svgAsJson)
        stringBuilder <- StringMaker.jnew_0()
        size <- JR.alength(points)
        {
            index <- 0
            while (index < size) {
            size2 <- JR.alength(JR.aget(points, index))
            {
                index2 <- 0
                while (index2 < size2) {
                JR.send(stringBuilder, "jm_appendint_1", JR.aget(JR.aget(points, index), index2))
                JR.send(stringBuilder, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA"))
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.println(JR.str(JR.toString(stringBuilder)))
}



