Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Drawing.Printing

$out = Join-Path $PSScriptRoot 'cv-hugo-herrera.pdf'
$doc = New-Object System.Drawing.Printing.PrintDocument
$doc.PrinterSettings.PrinterName = 'Microsoft Print to PDF'
$doc.PrinterSettings.PrintToFile = $true
$doc.PrinterSettings.PrintFileName = $out
$doc.DefaultPageSettings.PaperSize = New-Object System.Drawing.Printing.PaperSize('A4',827,1169)
$doc.DefaultPageSettings.Margins = New-Object System.Drawing.Printing.Margins(50,50,42,42)

$doc.add_PrintPage({
  param($sender,$e)
  $g=$e.Graphics
  $blue=[Drawing.Color]::FromArgb(25,55,88)
  $muted=[Drawing.Color]::FromArgb(75,87,101)
  $ink=[Drawing.Color]::FromArgb(35,45,58)
  $teal=[Drawing.Color]::FromArgb(35,115,145)
  $title=New-Object Drawing.Font('Arial',19,[Drawing.FontStyle]::Bold)
  $sub=New-Object Drawing.Font('Arial',9.5,[Drawing.FontStyle]::Regular)
  $head=New-Object Drawing.Font('Arial',9.5,[Drawing.FontStyle]::Bold)
  $body=New-Object Drawing.Font('Arial',8.4,[Drawing.FontStyle]::Regular)
  $bold=New-Object Drawing.Font('Arial',8.4,[Drawing.FontStyle]::Bold)
  $small=New-Object Drawing.Font('Arial',7.7,[Drawing.FontStyle]::Regular)
  $x=50; $script:y=42; $w=727
  $g.DrawString('HUGO EDUARDO HERRERA INOSTROZA',$title,(New-Object Drawing.SolidBrush($blue)), $x,$script:y); $script:y+=30
  $g.DrawString('Egresado de Ingenieria en Redes y Telecomunicaciones | Redes - soporte TI - ciberseguridad',$sub,(New-Object Drawing.SolidBrush($muted)),$x,$script:y); $script:y+=18
  $g.DrawString('Santiago, Chile  |  +56 9 6580 1184  |  hu.herrera@outlook.com',$small,(New-Object Drawing.SolidBrush($ink)),$x,$script:y); $script:y+=14
  $g.DrawString('cv-hh.pages.dev  |  linkedin.com/in/hugo-herrera-redes  |  github.com/hu-herrera',$small,(New-Object Drawing.SolidBrush($teal)),$x,$script:y); $script:y+=24

  function Section($name) {
    $script:y=$script:y+4
    $g.DrawString($name.ToUpper(),$head,(New-Object Drawing.SolidBrush($blue)),$x,$script:y)
    $script:y=$script:y+15
    $g.DrawLine((New-Object Drawing.Pen($teal,0.7)),$x,$script:y,$x+$w,$script:y)
    $script:y=$script:y+8
  }
  function Wrap($text,$font,$brush,$indent=0,$leading=12) {
    $max=$w-$indent
    foreach($para in ($text -split "`n")) {
      $words=$para -split ' '; $line=''
      foreach($word in $words) {
        $test=if($line){$line+' '+$word}else{$word}
        if($g.MeasureString($test,$font).Width -gt $max -and $line) { $g.DrawString($line,$font,$brush,$x+$indent,$script:y); $script:y+=$leading; $line=$word } else { $line=$test }
      }
      if($line){$g.DrawString($line,$font,$brush,$x+$indent,$script:y);$script:y+=$leading}
    }
  }
  function Job($role,$org,$date,$bullets) {
    $g.DrawString($role,$bold,(New-Object Drawing.SolidBrush($blue)),$x,$script:y); $g.DrawString($date,$small,(New-Object Drawing.SolidBrush($muted)),$x+$w-150,$script:y); $script:y+=13
    $g.DrawString($org,$small,(New-Object Drawing.SolidBrush($muted)),$x,$script:y); $script:y+=12
    foreach($b in $bullets){$g.DrawString('-',$body,(New-Object Drawing.SolidBrush($teal)),$x,$script:y);Wrap $b $body (New-Object Drawing.SolidBrush($ink)) 13 11}
    $script:y+=3
  }

  Section 'Perfil profesional'
  Wrap 'Egresado de Ingenieria en Redes y Telecomunicaciones en Duoc UC. Todos los ramos y el proyecto de titulo estan aprobados; solo queda completar la practica profesional. Formacion en CCNA, CCNP Enterprise, CyberOps y DevNet, con experiencia en soporte TI, redes, infraestructura, seguridad web y Linux.' $body (New-Object Drawing.SolidBrush($ink)) 0 12
  $script:y+=3

  Section 'Competencias tecnicas'
  Wrap 'Redes: switching, VLAN, ACL, STP, EtherChannel, HSRP, OSPF, WAN/MPLS, Wi-Fi, Packet Tracer y GNS3' $body (New-Object Drawing.SolidBrush($ink)) 0 12
  Wrap 'Ciberseguridad: OWASP ZAP, Burp Suite, Nmap, Wireshark, IPsec, segmentacion, hardening y firewalls' $body (New-Object Drawing.SolidBrush($ink)) 0 12
  Wrap 'Sistemas y desarrollo: Linux, Git, Python, Bash, PHP, JavaScript, HTML/CSS, WordPress y cPanel' $body (New-Object Drawing.SolidBrush($ink)) 0 12

  Section 'Experiencia'
  Job 'Soporte tecnico y seguridad web' 'BlackShark Studios - proyecto breve' 'Oct 2026' @('Diagnostico de incidencias en sitios web y entornos Linux; revision de rendimiento, configuracion y seguridad.','Mantenimiento de WordPress, PHP, cPanel y Linux; actualizacion de PHP y correccion de incompatibilidades.','Aplicacion de hardening, cabeceras HTTP, reglas de firewall y ajustes de servidor.')
  Job 'Practica de soporte TI y redes - 180 horas' 'RH Rental Arriendo de Maquinarias SpA - Santiago' 'Jun-Jul 2026' @('Despliegue de routers, switches y puntos de acceso; cableado estructurado y organizacion de racks.','Aplicacion de controles perimetrales y de acceso, monitoreo de conectividad y soporte TI nivel 1 y 2.')

  Section 'Formacion'
  $g.DrawString('Ingenieria en Redes y Telecomunicaciones - Duoc UC',$bold,(New-Object Drawing.SolidBrush($blue)),$x,$script:y);$g.DrawString('Egresado',$small,(New-Object Drawing.SolidBrush($muted)),$x+$w-100,$script:y);$script:y+=13
  Wrap 'Proyecto de titulo aprobado; practica profesional pendiente. Formacion Cisco Networking Academy: CCNA, CCNP Enterprise, CyberOps y DevNet.' $small (New-Object Drawing.SolidBrush($ink)) 0 11
  $g.DrawString('Tecnico en Administracion de Redes y Telecomunicaciones - Duoc UC',$bold,(New-Object Drawing.SolidBrush($blue)),$x,$script:y);$script:y+=14

  Section 'Proyectos destacados'
  $g.DrawString('Financiera Pacifico - Simulador WAN empresarial',$bold,(New-Object Drawing.SolidBrush($blue)),$x,$script:y);$script:y+=12
  Wrap 'Simulador interactivo de una WAN de 23 sedes con redundancia inalambrica, comparacion MPLS y recuperacion de rutas. hu-herrera.github.io/fina/' $small (New-Object Drawing.SolidBrush($ink)) 0 11
  $g.DrawString('Auditoria de seguridad web - aplicacion Flask',$bold,(New-Object Drawing.SolidBrush($blue)),$x,$script:y);$script:y+=12
  Wrap 'Identificacion y correccion documentada de fallos de inyeccion de comandos, XSS, CSRF, contrasenas sin salt y consola debug/RCE usando OWASP ZAP y Burp Suite.' $small (New-Object Drawing.SolidBrush($ink)) 0 11
  $g.DrawString('Sistemas IoT y automatizacion',$bold,(New-Object Drawing.SolidBrush($blue)),$x,$script:y);$script:y+=12
  Wrap 'Proyectos con Python, Arduino y Raspberry Pi, incluyendo sensores, automatizacion y paneles locales.' $small (New-Object Drawing.SolidBrush($ink)) 0 11
})
$doc.Print()
$doc.Dispose()
Write-Output $out
