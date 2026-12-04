# Aviso al apagar la notebook del molinete (lo instala IntermediarioEvolution.exe).
# Corre escondido en la sesión de cada usuario que entra a Windows. Si alguien apaga,
# reinicia o cierra sesión, Windows frena y muestra "Molinete Evolution" con este aviso:
# hay que elegir "Cancelar" (queda prendida) o "Apagar de todas formas".
# Cada intento queda anotado en apagados.log, en la misma carpeta.
$ErrorActionPreference = 'Stop'

$mutex = New-Object System.Threading.Mutex($false, 'Local\EvolutionAvisoApagado')
if (-not $mutex.WaitOne(0)) { exit 0 }   # ya está corriendo en esta sesión

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type -ReferencedAssemblies System.Windows.Forms, System.Drawing -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Windows.Forms;

public class AvisoApagado : Form {
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern bool ShutdownBlockReasonCreate(IntPtr hWnd, string reason);
  [DllImport("kernel32.dll")] static extern bool SetProcessShutdownParameters(uint level, uint flags);
  const int WM_QUERYENDSESSION = 0x0011;
  const int WM_ENDSESSION = 0x0016;

  public static string Motivo = "";
  public static string Registro = "";

  public AvisoApagado() {
    Text = "Molinete Evolution";
    FormBorderStyle = FormBorderStyle.None;
    ShowInTaskbar = false;
    StartPosition = FormStartPosition.Manual;
    Location = new System.Drawing.Point(-32000, -32000);
    Size = new System.Drawing.Size(1, 1);
    Opacity = 0;
    // Que Windows nos pregunte antes que a las demás apps
    SetProcessShutdownParameters(0x4FF, 0);
  }

  protected override void OnShown(EventArgs e) {
    base.OnShown(e);
    ShutdownBlockReasonCreate(Handle, Motivo);
  }

  protected override void WndProc(ref Message m) {
    if (m.Msg == WM_QUERYENDSESSION) {
      Anotar("Intentaron apagar o reiniciar: se mostró el aviso.");
      m.Result = IntPtr.Zero;   // frena el apagado y Windows pregunta
      return;
    }
    if (m.Msg == WM_ENDSESSION && m.WParam != IntPtr.Zero) {
      Anotar("Se apagó igual (eligieron 'Apagar de todas formas').");
    }
    base.WndProc(ref m);
  }

  public static void Anotar(string texto) {
    try {
      System.IO.File.AppendAllText(Registro, DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss") + " " + texto + Environment.NewLine);
    } catch { }
  }
}
'@

if ($env:AVISO_SOLO_COMPILAR) { exit 0 }   # prueba automática al generar el .exe

[AvisoApagado]::Motivo = 'El molinete del gimnasio deja de funcionar si se apaga esta notebook. Tocá "Cancelar" y dejala prendida.'
[AvisoApagado]::Registro = Join-Path $PSScriptRoot 'apagados.log'

$icono = New-Object System.Windows.Forms.NotifyIcon
$icono.Icon = [System.Drawing.SystemIcons]::Shield
$icono.Text = 'Molinete Evolution: no apagues esta notebook'
$icono.Visible = $true
try {
  [System.Windows.Forms.Application]::Run((New-Object AvisoApagado))
} finally {
  $icono.Dispose()
}
