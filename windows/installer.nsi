; SPDX-License-Identifier: AGPL-3.0-or-later
; Time For Gold Bible for Windows: installs for this user only (no administrator rights needed).
Unicode true
!include "MUI2.nsh"
Name "Time For Gold Bible"
OutFile "${OUT}"
InstallDir "$LOCALAPPDATA\Programs\Time For Gold Bible"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!define UKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\TimeForGoldBible"
!define MUI_ICON "${SRC}/resources/app/icon.ico"
!insertmacro MUI_PAGE_LICENSE "${SRC}/LICENSE.txt"
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\TimeForGoldBible.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
Section
  SetOutPath "$INSTDIR"
  File /r "${SRC}/*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\Time For Gold Bible.lnk" "$INSTDIR\TimeForGoldBible.exe" "" "$INSTDIR\resources\app\icon.ico"
  CreateShortcut "$DESKTOP\Time For Gold Bible.lnk" "$INSTDIR\TimeForGoldBible.exe" "" "$INSTDIR\resources\app\icon.ico"
  WriteRegStr HKCU "${UKEY}" "DisplayName" "Time For Gold Bible"
  WriteRegStr HKCU "${UKEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section "Uninstall"
  Delete "$SMPROGRAMS\Time For Gold Bible.lnk"
  Delete "$DESKTOP\Time For Gold Bible.lnk"
  RMDir /r "$LOCALAPPDATA\Programs\Time For Gold Bible"
  DeleteRegKey HKCU "${UKEY}"
SectionEnd
