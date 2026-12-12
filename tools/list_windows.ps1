param([int]$OwnerPid = 0)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public class WinEnum {
   public delegate bool EnumProc(IntPtr h, IntPtr p);
   [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr p);
   [DllImport("user32.dll")] public static extern int GetWindowTextLength(IntPtr h);
   [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
   [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
   [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
   public static List<string> List(uint filter) {
      List<string> res = new List<string>();
      EnumWindows(delegate(IntPtr h, IntPtr p) {
         uint pid; GetWindowThreadProcessId(h, out pid);
         if (filter != 0 && pid != filter) return true;
         if (!IsWindowVisible(h)) return true;
         int len = GetWindowTextLength(h);
         StringBuilder sb = new StringBuilder(len + 2);
         GetWindowText(h, sb, sb.Capacity);
         string t = sb.ToString();
         if (t.Length > 0) res.Add(pid + "  " + t);
         return true;
      }, IntPtr.Zero);
      return res;
   }
}
"@
foreach ($s in [WinEnum]::List([uint32]$OwnerPid)) { Write-Output $s }
