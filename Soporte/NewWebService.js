$(document).ready(function () {

    $('#LlamadaServicio').click(function () {

        $.ajax({
            type: 'POST',
            url: '/WebService/MyWebService.asmx/HolaServicio',
            data: "",
            data: "{'Usuario':'" + "Jaime Arosemena" + "'}",
            contentType: 'application/json; utf-8',
            dataType: 'json',
            success: function (data) {
                if (data.d != null) {
                    alert(data.d);
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }

        });
    });

    $('#ServicioHora').click(function () {

        $.ajax({
            type: 'POST',
            url: '/WebService/MyWebService.asmx/EnviarHora',
            data: "{}",
            contentType: 'application/json; utf-8',
            dataType: 'json',
            success: function (data) {
                if (data.d != null) {
                    alert("La hora es: " + data.d.Date + " gracias " + data.d.UserName);
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }

        });
    });

    $('#ServicioEnviarDatos').click(function () {

        var SendObj = {
            "BrowserName": navigator.appName,
            "BrowserVersion": navigator.appVersion,
            "UserAgent": navigator.userAgent
        }
        var stringData = JSON.stringify(SendObj);
        $.ajax({
            type: 'POST',
            url: '/WebService/MyWebService.asmx/HolaObjeto',
            data: "{'newClass':" + stringData + "}",
            contentType: 'application/json; utf-8',
            dataType: 'json',
            success: function (data) {
                if (data.d != null) {
                    alert(data.d);
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }

        });
    });

});