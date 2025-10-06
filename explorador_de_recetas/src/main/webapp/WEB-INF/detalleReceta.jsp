<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title> Detalle de Receta </title>
        <link rel="stylesheet" href="/css/estilos.css">
    </head>
    <c:choose>
        <c:when test="${not empty noEncontrada}">
            <h2>La receta no se encuentra en nuestra lista.</h2>
        </c:when>
        <c:otherwise>
            <h1>${nombreReceta}</h1>
            <h3>Ingredientes:</h3>
            <ul>
                <c:forEach var="ingrediente" items="${ingredientes}">
                    <li>${ingrediente}</li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>
</body>
</html>