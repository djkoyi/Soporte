<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="WebForm2.aspx.vb" Inherits="SoporteVersion_2.WebForm2" %>

<!DOCTYPE html>
<html>
<head>
    <title></title>
</head>
<body>

    <link rel="stylesheet" href="/bower_components/bootstrap/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/plugins/bootstrap-slider/slider.css">
    <div class="row">
        <div class="col-xs-12">
            <input type="text" value="" class="slider form-control" data-slider-min="1990" data-slider-max="2020"
                data-slider-step="1" data-slider-orientation="horizontal"
                data-slider-selection="before" data-slider-tooltip="show" data-slider-id="red">
            <!-- /.box -->
        </div>
        <!-- /.col -->
    </div>
    <!-- /.row -->
    <script src="/bower_components/jquery/dist/jquery.min.js"></script>
    <script src="/bower_components/bootstrap/dist/js/bootstrap.min.js"></script>
    <script src="/plugins/bootstrap-slider/bootstrap-slider.js"></script>
    <script>
        $(function () {
            $('.slider').slider()
        })
    </script>
</body>
</html>
