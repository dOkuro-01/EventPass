Add-Type -AssemblyName System.Drawing

$output = Join-Path $PSScriptRoot 'EventPass_Arquitectura_EFT.png'
$bitmap = [System.Drawing.Bitmap]::new(1920, 1080)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
$graphics.Clear([System.Drawing.Color]::FromArgb(248, 250, 252))

$fontTitle = [System.Drawing.Font]::new('Segoe UI', 24, [System.Drawing.FontStyle]::Bold)
$fontSection = [System.Drawing.Font]::new('Segoe UI', 15, [System.Drawing.FontStyle]::Bold)
$fontHead = [System.Drawing.Font]::new('Segoe UI', 12, [System.Drawing.FontStyle]::Bold)
$fontBody = [System.Drawing.Font]::new('Segoe UI', 10)
$fontSmall = [System.Drawing.Font]::new('Segoe UI', 9)
$ink = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(15, 23, 42))
$muted = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(71, 85, 105))
$border = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(148, 163, 184), 2)

function Draw-Card([int]$x, [int]$y, [int]$w, [int]$h, [string]$title, [string]$body, [string]$color) {
    $fill = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml($color))
    $edge = [System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml($color), 2)
    $rect = [System.Drawing.Rectangle]::new($x, $y, $w, $h)
    $graphics.FillRectangle($fill, $rect)
    $graphics.DrawRectangle($edge, $rect)
    $graphics.DrawString($title, $fontHead, $ink, [System.Drawing.RectangleF]::new($x + 12, $y + 10, $w - 24, 30))
    $graphics.DrawString($body, $fontBody, $muted, [System.Drawing.RectangleF]::new($x + 12, $y + 43, $w - 24, $h - 50))
    $fill.Dispose(); $edge.Dispose()
}

function Draw-Arrow([int]$x1, [int]$y1, [int]$x2, [int]$y2, [string]$color) {
    $pen = [System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml($color), 3)
    $pen.CustomEndCap = [System.Drawing.Drawing2D.AdjustableArrowCap]::new(5, 7)
    $graphics.DrawLine($pen, $x1, $y1, $x2, $y2)
    $pen.Dispose()
}

function Draw-Route([System.Drawing.Point[]]$points, [string]$color) {
    $pen = [System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml($color), 3)
    $pen.CustomEndCap = [System.Drawing.Drawing2D.AdjustableArrowCap]::new(5, 7)
    $graphics.DrawLines($pen, $points)
    $pen.Dispose()
}

# El tema no incluye DrawRoundedRectangle en .NET; dibuja las esquinas como rectángulos legibles.
function Draw-Panel([int]$x, [int]$y, [int]$w, [int]$h, [string]$title, [string]$color) {
    $fill = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
    $edge = [System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml($color), 2)
    $graphics.FillRectangle($fill, $x, $y, $w, $h)
    $graphics.DrawRectangle($edge, $x, $y, $w, $h)
    $titleBrush = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml($color))
    $graphics.DrawString($title, $fontSection, $titleBrush, [System.Drawing.RectangleF]::new($x + 12, $y + 8, $w - 24, 28))
    $fill.Dispose(); $edge.Dispose(); $titleBrush.Dispose()
}

$graphics.DrawString('EventPass | Arquitectura y despliegue', $fontTitle, $ink, 50, 24)
$graphics.DrawString('Microservicios Java, mensajería asíncrona y clúster Docker Swarm', $fontBody, $muted, 52, 62)

Draw-Panel 40 110 260 390 'Clientes' '#0284C7'
Draw-Card 65 165 210 110 'Comprador' 'Consulta eventos y realiza compras por HTTPS.' '#BAE6FD'
Draw-Card 65 315 210 110 'Staff de acceso' 'Valida el código del ticket y registra su uso.' '#FED7AA'

Draw-Panel 330 110 300 390 'Entrada HTTPS' '#2563EB'
Draw-Card 355 175 250 135 'Amazon API Gateway' 'API HTTP en la cuenta del equipo. Reenvía /api al Gateway de Spring en EC2.' '#DBEAFE'
Draw-Card 355 355 250 105 'API Gateway Spring' 'Puerto 8080; enruta peticiones a servicios registrados.' '#E0E7FF'

Draw-Panel 660 110 810 390 'AWS EC2 | Docker Swarm (us-east-1)' '#0F766E'
Draw-Card 690 165 350 105 'Manager' 'Ejecuta runner GitHub Actions, administra el stack y aloja MySQL persistente.' '#CCFBF1'
Draw-Card 1090 165 350 105 'Worker' 'Se incorpora por IP privada y token Swarm; ejecuta réplicas distribuidas.' '#D1FAE5'
Draw-Card 690 300 230 145 'Eureka' 'Registro y descubrimiento de servicios.' '#E0F2FE'
Draw-Card 945 300 230 145 'Servicios Spring Boot' 'Autenticación · Eventos · Órdenes · Tickets' '#DCFCE7'
Draw-Card 1200 300 240 145 'MySQL 8.4' 'Bases por servicio; volumen persistente local fijado al manager.' '#FEF3C7'

Draw-Panel 1500 110 380 390 'Procesamiento asíncrono' '#C2410C'
Draw-Card 1525 165 330 105 'Amazon SQS' 'Cola estándar laboratorio-pedidos; desacopla la aceptación de órdenes.' '#FFEDD5'
Draw-Card 1525 300 330 110 'AWS Lambda' 'laboratorio-receptor-pedidos; reserva aforo y solicita emisión de tickets.' '#FEF3C7'
Draw-Card 1525 435 330 45 'CloudWatch Logs' 'Traza de messageId y pruebaId.' '#EDE9FE'

Draw-Arrow 275 220 350 220 '#0284C7'
Draw-Arrow 275 365 350 250 '#EA580C'
Draw-Arrow 480 310 480 355 '#2563EB'
Draw-Arrow 605 405 685 225 '#2563EB'
Draw-Arrow 1040 220 1090 220 '#0F766E'
Draw-Arrow 1175 365 1200 365 '#0F766E'
Draw-Arrow 920 365 945 365 '#0F766E'
Draw-Route ([System.Drawing.Point[]]@(
    [System.Drawing.Point]::new(1175, 420),
    [System.Drawing.Point]::new(1190, 465),
    [System.Drawing.Point]::new(1480, 465),
    [System.Drawing.Point]::new(1480, 220),
    [System.Drawing.Point]::new(1525, 220)
)) '#C2410C'
Draw-Arrow 1690 270 1690 300 '#C2410C'
Draw-Arrow 1690 410 1690 435 '#7C3AED'

Draw-Panel 40 535 540 475 'Capas del microservicio Eventos' '#4338CA'
Draw-Card 65 600 235 115 'Controller' 'REST: valida solicitudes y entrega códigos HTTP.' '#E0E7FF'
Draw-Card 320 600 235 115 'Service' 'Reglas de negocio, aforo y transacciones.' '#EDE9FE'
Draw-Card 65 760 235 115 'Repository' 'Acceso a datos con Spring Data JPA.' '#F3E8FF'
Draw-Card 320 760 235 115 'Model / JPA' 'Evento 1:N ReservaAforo; persistencia relacional.' '#DBEAFE'
Draw-Arrow 300 655 320 655 '#4338CA'
Draw-Arrow 435 715 180 760 '#4338CA'
Draw-Arrow 300 815 320 815 '#4338CA'

Draw-Panel 610 535 1270 475 'Pipeline CI/CD | GitHub Actions' '#1D4ED8'
Draw-Card 640 600 260 120 '1. CI por rama' 'main · develop · feature/**; Java 17/21; Maven verify; seis módulos y sus pruebas.' '#DBEAFE'
Draw-Card 950 600 260 120 '2. AWS SAM' 'En main: valida y despliega SQS, Lambda y permisos CloudWatch.' '#FFEDD5'
Draw-Card 1260 600 260 120 '3. Build y ECR' 'Construye y publica las seis imágenes con el SHA del commit.' '#DCFCE7'
Draw-Card 1570 600 260 120 '4. Despliegue Swarm' 'Runner self-hosted en manager; stack deploy y health check /api/eventos.' '#CCFBF1'
Draw-Arrow 900 660 950 660 '#1D4ED8'
Draw-Arrow 1210 660 1260 660 '#1D4ED8'
Draw-Arrow 1520 660 1570 660 '#1D4ED8'
$graphics.DrawString('La topología indica el objetivo del laboratorio; confirma en AWS que manager y worker estén Ready antes de mostrar distribución real.', $fontSmall, $muted, 645, 780)
$graphics.DrawString('Escalado de evidencia: API Gateway 1 → 3 → 1 réplicas. No escalar MySQL: usa volumen local.', $fontSmall, $muted, 645, 810)

$bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose(); $bitmap.Dispose()
Write-Output "Diagrama generado: $output"
