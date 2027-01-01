{******************************************************************************}
{*                                                                            *}
{* DDevExtensions                                                             *}
{*                                                                            *}
{* (C) 2006-2011 Andreas Hausladen                                            *}
{*                                                                            *}
{******************************************************************************}

unit FrmeOptionPageDSUFeatures;

{$I ..\DelphiExtension.inc}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, ToolsAPI,
  {$IF CompilerVersion >= 23.0}
  PlatformAPI,
  {$IFEND}
  {$IF CompilerVersion >= 20.0} // 2009+ (DCCStrs/IOTAProjectOptionsConfigurations)
  DCCStrs,
  {$IFEND}
  FrmTreePages, PluginConfig, StdCtrls,
  ModuleData, FrmeBase, ExtCtrls, ActnList, Menus, VirtTreeHandler, ComCtrls;

type
  TEditorDblClickAction = (ecaNone, ecaZoom, ecaSuperZoom);

  TDSUFeaturesConfig = class(TPluginConfig)
  private
    FDisablePackageCache: Boolean;
    FEditorDblClickAction: TEditorDblClickAction;
    FZoomModeOffset: Integer;
    {$IF CompilerVersion = 21.0} // Delphi 2010
    FIncBuildNumOnBuildOnly: Boolean;
    {$IFEND}
    {$IF CompilerVersion >= 21.0} // Delphi 2010+
    FDisableSourceFormatterHotkey: Boolean;
    FFormatSourceOrgShortCut: TShortCut;
    {$ELSE}
    FDisableCodeFolding: Boolean;
    {$IFEND}
    {$IF (CompilerVersion < 21.0) or (CompilerVersion >= 37.0)} // pre-2010 + Delphi 13 (string-based ProcessAddCommand)
    FReplacePackageAddContain: Boolean;
    {$IFEND}
    FShowFileProjectInPrjMgr: Boolean;
    FStructureViewSearchHotKey: TShortCut;
    FReplaceOpenFileAtCursor: Boolean;
    FShowAllFrames: Boolean;
    FDontBreakOnSpawnedProcesses: Boolean;
    FKillDExplore: Boolean;
    FConfirmDlgOnDebugCtrlF1: Boolean;
    FDisableAlphaSortClassCompletion: Boolean;
    FF12HotKeySupport: Boolean;
    FNormalizeLineEndings: Boolean;
    FDisableWelcomePageFeed: Boolean;
    FDisableDebugHeap: Boolean;
    FEvaluateIfDirectives: Boolean;
    FCleanupDebuggeeAtoms: Boolean;

    procedure SetDisablePackageCache(Value: Boolean);
    procedure SetEditorDblClickAction(Value: TEditorDblClickAction);
    {$IF CompilerVersion = 21.0} // Delphi 2010
    procedure SetIncBuildNumOnBuildOnly(const Value: Boolean);
    {$IFEND}
    {$IF CompilerVersion >= 21.0} // Delphi 2010+
    procedure SetDisableSourceFormatterHotkey(Value: Boolean);
    {$ELSE}
    procedure SetDisableCodeFolding(const Value: Boolean);
    {$IFEND}
    {$IF (CompilerVersion < 21.0) or (CompilerVersion >= 37.0)} // pre-2010 + Delphi 13
    procedure SetReplacePackageAddContain(const Value: Boolean);
    {$IFEND}
    procedure SetShowFileProjectInPrjMgr(const Value: Boolean);
    procedure SetStructureViewSearchHotKey(const Value: TShortCut);
    procedure SetReplaceOpenFileAtCursor(const Value: Boolean);
    procedure SetShowAllFrames(const Value: Boolean);
    procedure SetDontBreakOnSpawnedProcesses(const Value: Boolean);
    procedure SetConfirmDlgOnDebugCtrlF1(const Value: Boolean);
    procedure SetDisableAlphaSortClassCompletion(const Value: Boolean);
    procedure SetF12HotKeySupport(const Value: Boolean);
    procedure SetNormalizeLineEndings(const Value: Boolean);
    procedure SetDisableWelcomePageFeed(const Value: Boolean);
    procedure SetDisableDebugHeap(const Value: Boolean);
    procedure SetEvaluateIfDirectives(const Value: Boolean);
    procedure SetCleanupDebuggeeAtoms(const Value: Boolean);
  protected
    FTimerStructureView: TTimer;
    FLastParsingDots: Integer;
    FParseThread: TThread;
    {$IF CompilerVersion >= 21.0} // Rtti-based VirtTreeHandler (2010+)
    FPrjMgrTree: TIDEVirtualTreeHandler;
    FOrgPMGetTextEvent: TVSTGetTextEvent;

    procedure PMGetText(Sender: TObject; Node: PVirtualNode; Column: Integer;
      TextType: TVSTTextType; var CellText: WideString);
    {$IFEND}

    procedure SetRegValue(var Value: Boolean; NewValue: Boolean; const ValueName: string);
    function GetOptionPages: TTreePage; override;
    procedure Init; override;
    procedure LoadFromRegistry;
    procedure Loaded; override;

    procedure StructureViewTimer(Sender: TObject);
    function IsBackgroundParsing: Boolean;

    procedure UpdateEditorDblClickAction;
  public
    constructor Create;
    destructor Destroy; override;
  published
    property DisablePackageCache: Boolean read FDisablePackageCache write SetDisablePackageCache;
    property ReplaceOpenFileAtCursor: Boolean read FReplaceOpenFileAtCursor write SetReplaceOpenFileAtCursor;
    property ShowAllFrames: Boolean read FShowAllFrames write SetShowAllFrames;
    {$IF CompilerVersion = 21.0} // Delphi 2010
    property IncBuildNumOnBuildOnly: Boolean read FIncBuildNumOnBuildOnly write SetIncBuildNumOnBuildOnly;
    {$IFEND}
    {$IF CompilerVersion >= 21.0} // Delphi 2010+
    property DisableSourceFormatterHotkey: Boolean read FDisableSourceFormatterHotkey write SetDisableSourceFormatterHotkey;
    {$ELSE}
    property DisableCodeFolding: Boolean read FDisableCodeFolding write SetDisableCodeFolding;
    {$IFEND}
    {$IF (CompilerVersion < 21.0) or (CompilerVersion >= 37.0)} // pre-2010 + Delphi 13
    property ReplacePackageAddContain: Boolean read FReplacePackageAddContain write SetReplacePackageAddContain;
    {$IFEND}
    property ShowFileProjectInPrjMgr: Boolean read FShowFileProjectInPrjMgr write SetShowFileProjectInPrjMgr;
    property EditorDblClickAction: TEditorDblClickAction read FEditorDblClickAction write SetEditorDblClickAction;
    property StructureViewSearchHotKey: TShortCut read FStructureViewSearchHotKey write SetStructureViewSearchHotKey;
    property DontBreakOnSpawnedProcesses: Boolean read FDontBreakOnSpawnedProcesses write SetDontBreakOnSpawnedProcesses;
    property KillDExplore: Boolean read FKillDExplore write FKillDExplore;
    property ConfirmDlgOnDebugCtrlF1: Boolean read FConfirmDlgOnDebugCtrlF1 write SetConfirmDlgOnDebugCtrlF1;
    property DisableAlphaSortClassCompletion: Boolean read FDisableAlphaSortClassCompletion write SetDisableAlphaSortClassCompletion;
    property F12HotKeySupport: Boolean read FF12HotKeySupport write SetF12HotKeySupport;
    property NormalizeLineEndings: Boolean read FNormalizeLineEndings write SetNormalizeLineEndings;
    property DisableWelcomePageFeed: Boolean read FDisableWelcomePageFeed write SetDisableWelcomePageFeed;
    property DisableDebugHeap: Boolean read FDisableDebugHeap write SetDisableDebugHeap;
    property EvaluateIfDirectives: Boolean read FEvaluateIfDirectives write SetEvaluateIfDirectives;
    property CleanupDebuggeeAtoms: Boolean read FCleanupDebuggeeAtoms write SetCleanupDebuggeeAtoms;
  end;

  TFrameOptionPageDSUFeatures = class(TFrameBase, ITreePageComponent)
    chkDisablePackageCache: TCheckBox;
    cbxEditorTabDblClickAction: TComboBox;
    lblEditorTabDblClickAction: TLabel;
    chkDisableSourceFormatterHotkey: TCheckBox;
    chkShowFileProjectInPrjMgr: TCheckBox;
    HotKeyStructureViewSearch: THotKey;
    LabelStructureViewSearchHotkey: TLabel;
    chkIncBuildNumOnBuildOnly: TCheckBox;
    chkDisableCodeFolding: TCheckBox;
    chkReplaceOpenFileAtCursor: TCheckBox;
    chkShowAllFrames: TCheckBox;
    chkDontBreakOnSpawnedProcesses: TCheckBox;
    chkKillDExplore: TCheckBox;
    chkConfirmDlgOnDebugCtrlF1: TCheckBox;
    chkDisableAlphaSortClassCompletion: TCheckBox;
    chkAutoCloseCompileDlg: TCheckBox;
    chkF12HotKeySupport: TCheckBox;
    chkNormalizeLineEndings: TCheckBox;
    chkDisableWelcomePageFeed: TCheckBox;
    chkDisableDebugHeap: TCheckBox;
    chkEvaluateIfDirectives: TCheckBox;
    chkCleanupDebuggeeAtoms: TCheckBox;
  private
    { Private-Deklarationen }
    FDSUFeatures: TDSUFeaturesConfig;
  public
    { Public-Deklarationen }
    procedure SetUserData(UserData: TObject);
    procedure LoadData;
    procedure SaveData;
    procedure Selected;
    procedure Unselected;
  end;

procedure InitPlugin(Unload: Boolean);

var
  DSUFeaturesConfig: TDSUFeaturesConfig;

implementation

uses
  Main, DSUFeatures, StrUtils, IDEHooks, Hooking, IDEUtils, StrucViewSearch, ToolsAPIHelpers,
  AppConsts, DisableAlphaSortClassCompletion, F12HotKeySupport, NormalizeLineEndings, CompileProgress,
  DisableWelcomePageFeed, DisableDebugHeap, FixIfDirectiveParsing, CleanupDebuggeeAtoms;

{$R *.dfm}

var
  GlobalBaseRegKey: string;
  {$IF CompilerVersion < 21.0} // Delphi 2009-
  DisabledGetRegionsHook: TRedirectCode;

  ProcessAddCommandHook: TRedirectCode;
  Package_AddProjectModuleHook: TRedirectCode;
  TPascalProjectUpdater_AddProjectModule: procedure(Instance: TObject);
  TPascalPackageCodeUpdater_AddProjectModule: procedure(Instance: TObject);
  TStdPackageProjectContainer_ProcessAddCommand: procedure(Instance: TObject; Command: Integer);
  TStdProjectContainer_AddToProject: procedure(Instance: TObject);
  {$IFEND}
  {$IF CompilerVersion >= 37.0} // Delphi 13+: ReplacePackageAddContain (string-based ProcessAddCommand)
  ProcessAddCommandHook: TRedirectCode;
  Package_AddProjectModuleHook: TRedirectCode;
  TPascalProjectUpdater_AddProjectModule: procedure(Instance: TObject);
  TPascalPackageCodeUpdater_AddProjectModule: procedure(Instance: TObject);
  TStdPackageProjectContainer_ProcessAddCommand: procedure(Instance: TObject; const Command: UnicodeString);
  TStdProjectContainer_AddToProject: procedure(Instance: TObject);
  {$IFEND}

procedure InitPlugin(Unload: Boolean);
begin
  DSUFeatures.InitPlugin(Unload);
  if not Unload then
    DSUFeaturesConfig := TDSUFeaturesConfig.Create
  else
    FreeAndNil(DSUFeaturesConfig);
end;

{ TFrameOptionPageDSUFeatures }

procedure TFrameOptionPageDSUFeatures.SetUserData(UserData: TObject);
begin
  FDSUFeatures := UserData as TDSUFeaturesConfig;
end;

procedure TFrameOptionPageDSUFeatures.LoadData;
begin
  chkDisablePackageCache.Checked := FDSUFeatures.DisablePackageCache;
  {$IF CompilerVersion = 21.0} // Delphi 2010
  chkIncBuildNumOnBuildOnly.Checked := FDSUFeatures.IncBuildNumOnBuildOnly;
  {$ELSE}
  chkIncBuildNumOnBuildOnly.Free;
  {$IFEND}

  {$IF CompilerVersion >= 21.0} // Delphi 2010+
  chkDisableSourceFormatterHotkey.Checked := FDSUFeatures.DisableSourceFormatterHotkey;

  chkDisableCodeFolding.Free;
  {$ELSE}
  chkDisableCodeFolding.Top := chkDisableSourceFormatterHotkey.Top;
  chkDisableCodeFolding.Checked := FDSUFeatures.DisableCodeFolding;

  chkDisableSourceFormatterHotkey.Free;
  // (chkIncBuildNumOnBuildOnly is already freed above - freeing it again corrupted the heap
  //  and caused random AVs when closing the options dialog)
  {$IFEND}
  chkShowFileProjectInPrjMgr.Checked := FDSUFeatures.ShowFileProjectInPrjMgr;
  cbxEditorTabDblClickAction.ItemIndex := Ord(FDSUFeatures.EditorDblClickAction);
  HotKeyStructureViewSearch.HotKey := FDSUFeatures.StructureViewSearchHotKey;
  chkReplaceOpenFileAtCursor.Checked := FDSUFeatures.ReplaceOpenFileAtCursor;
  chkShowAllFrames.Checked := FDSUFeatures.ShowAllFrames;
  chkDontBreakOnSpawnedProcesses.Checked := FDSUFeatures.DontBreakOnSpawnedProcesses;
  chkKillDExplore.Checked := FDSUFeatures.KillDExplore;
  chkConfirmDlgOnDebugCtrlF1.Checked := FDSUFeatures.ConfirmDlgOnDebugCtrlF1;
  chkDisableAlphaSortClassCompletion.Checked := FDSUFeatures.DisableAlphaSortClassCompletion;
  chkF12HotKeySupport.Checked := FDSUFeatures.F12HotKeySupport;
  chkNormalizeLineEndings.Checked := FDSUFeatures.NormalizeLineEndings;
  chkDisableWelcomePageFeed.Checked := FDSUFeatures.DisableWelcomePageFeed;
  chkDisableDebugHeap.Checked := FDSUFeatures.DisableDebugHeap;
  chkEvaluateIfDirectives.Checked := FDSUFeatures.EvaluateIfDirectives;
  chkCleanupDebuggeeAtoms.Checked := FDSUFeatures.CleanupDebuggeeAtoms;
  {$IF CompilerVersion < 35.0} // pre-Delphi 11: no separate feed package, the whole start page goes
  chkDisableWelcomePageFeed.Caption := 'Don''t load the Start Page package (needs IDE restart)';
  {$IFEND}

  {$IF CompilerVersion < 20.0}
  // mirror of the checkbox injected into the compile progress dialog - with
  // auto-close active and a fast build there is no chance to uncheck it there
  chkAutoCloseCompileDlg.Checked := (CompileProgressConfig <> nil) and
    CompileProgressConfig.AutoCloseProgressDialog;
  {$ELSE}
  chkAutoCloseCompileDlg.Free; // 2009+: the IDE has its own AutoCloseProgressDlg option
  {$IFEND}

  { Disable options whose IDE hooks do not exist in this IDE version
    (disabled instead of hidden - the gaps looked odd) }
  {$IF CompilerVersion < 20.0} // pre-2009
  chkDisableAlphaSortClassCompletion.Enabled := False;
  chkDontBreakOnSpawnedProcesses.Enabled := False;
  chkShowAllFrames.Enabled := False;
  chkReplaceOpenFileAtCursor.Enabled := False;
  chkDisableCodeFolding.Enabled := False; // code folding itself is 2005+, the hook 2009-only
  chkDisableWelcomePageFeed.Enabled := False; // Delphi 7 registers no start page package at all
  chkEvaluateIfDirectives.Enabled := False; // the scanner hook is 2009+
  {$IFEND}
  {$IF CompilerVersion < 21.0} // pre-2010: Rtti-based VirtTreeHandler/StructureViewAPI stubs
  chkShowFileProjectInPrjMgr.Enabled := False;
  HotKeyStructureViewSearch.Enabled := False;
  LabelStructureViewSearchHotkey.Enabled := False;
  {$IFEND}
  {$IFDEF COMPILER7} // Delphi 7 has no native editor-tab double-click zoom (TEditWindow.TabControlDblClick
                     // does not exist until Delphi 2005), so there is no zoom-mode field for us to set
  cbxEditorTabDblClickAction.Enabled := False;
  lblEditorTabDblClickAction.Enabled := False;
  // DisablePackageCache patches Pascpppakmgr/Comppalmgr in delphicoreide - Galileo (2005+)
  // units that do not exist in Delphi 7, so the InjectCode calls resolve to nil and no-op
  chkDisablePackageCache.Enabled := False;
  {$ENDIF}
end;

procedure TFrameOptionPageDSUFeatures.SaveData;
begin
  FDSUFeatures.DisablePackageCache := chkDisablePackageCache.Checked;
  {$IF CompilerVersion = 21.0} // Delphi 2010
  FDSUFeatures.IncBuildNumOnBuildOnly := chkIncBuildNumOnBuildOnly.Checked;
  {$IFEND}

  {$IF CompilerVersion >= 21.0} // Delphi 2010+
  FDSUFeatures.DisableSourceFormatterHotkey := chkDisableSourceFormatterHotkey.Checked;
  {$ELSE}
  FDSUFeatures.DisableCodeFolding := chkDisableCodeFolding.Checked;
  {$IFEND}
  FDSUFeatures.ShowFileProjectInPrjMgr := chkShowFileProjectInPrjMgr.Checked;
  FDSUFeatures.EditorDblClickAction := TEditorDblClickAction(cbxEditorTabDblClickAction.ItemIndex);
  FDSUFeatures.StructureViewSearchHotKey := HotKeyStructureViewSearch.HotKey;
  FDSUFeatures.ReplaceOpenFileAtCursor := chkReplaceOpenFileAtCursor.Checked;
  FDSUFeatures.ShowAllFrames := chkShowAllFrames.Checked;
  FDSUFeatures.DontBreakOnSpawnedProcesses := chkDontBreakOnSpawnedProcesses.Checked;
  FDSUFeatures.KillDExplore := chkKillDExplore.Checked;
  FDSUFeatures.ConfirmDlgOnDebugCtrlF1 := chkConfirmDlgOnDebugCtrlF1.Checked;
  FDSUFeatures.DisableAlphaSortClassCompletion := chkDisableAlphaSortClassCompletion.Checked;
  FDSUFeatures.F12HotKeySupport := chkF12HotKeySupport.Checked;
  FDSUFeatures.NormalizeLineEndings := chkNormalizeLineEndings.Checked;
  FDSUFeatures.DisableWelcomePageFeed := chkDisableWelcomePageFeed.Checked;
  FDSUFeatures.DisableDebugHeap := chkDisableDebugHeap.Checked;
  FDSUFeatures.EvaluateIfDirectives := chkEvaluateIfDirectives.Checked;
  FDSUFeatures.CleanupDebuggeeAtoms := chkCleanupDebuggeeAtoms.Checked;
  FDSUFeatures.Save;

  {$IF CompilerVersion < 20.0}
  if CompileProgressConfig <> nil then
  begin
    CompileProgressConfig.AutoCloseProgressDialog := chkAutoCloseCompileDlg.Checked;
    CompileProgressConfig.Save;
  end;
  {$IFEND}
end;

procedure TFrameOptionPageDSUFeatures.Selected;
begin
end;

procedure TFrameOptionPageDSUFeatures.Unselected;
begin
end;

{ TDSUFeaturesConfig }

type
  TOpenControl = class(TControl);

{$IFNDEF CPUX64}
procedure OrgLoadRuntimeDesktop(Instance: TObject);
  external coreide_bpl name '@Desktop@TDesktopStates@LoadRuntimeDesktop$qqrv';
{$ENDIF}
{$IFDEF CPUX64}
procedure OrgLoadRuntimeDesktop(Instance: TObject);
  external coreide_bpl name '_ZN7Desktop14TDesktopStates18LoadRuntimeDesktopEv';
{$ENDIF}

var
  HookDesktopLoadRuntimeDesktop: TRedirectCode;

procedure UndoEditorZoom;
var
  I, Index: Integer;
  EditWindow: TCustomForm;
  EditorDockPanel: TPanel;
  FoundVisible: Boolean;
begin
  EditWindow := FindForm('EditWindow_0', 'TEditWindow');
  if EditWindow <> nil then
  begin
    { When the IDE switches to the Debug Desktop and then back, the
      zoomed editor can't be restored anymore. The following code
      restores the zommed editor before the IDE switches to the Debug
      Desktop. }
    FoundVisible := False;
    for I := 0 to EditWindow.ControlCount - 1 do
    begin
      if EditWindow.Controls[I].ClassName = 'TEditorDockPanel' then
      begin
        EditorDockPanel := TPanel(EditWindow.Controls[I]);
        for Index := 0 to EditorDockPanel.DockClientCount - 1 do
        begin
          if EditorDockPanel.DockClients[Index].Visible then
          begin
            FoundVisible := True;
            Break;
          end;
        end;
      end;
      if FoundVisible then
        Break;
    end;

    if not FoundVisible then
      TOpenControl(EditWindow.FindComponent('TabControl')).DblClick;
  end;
end;

procedure DesktopLoadRuntimeDesktop(Instance: TObject);
begin
  UndoEditorZoom;
  CodeRestore(HookDesktopLoadRuntimeDesktop);
  try
    OrgLoadRuntimeDesktop(Instance);
  finally
    CodeRedirect(@OrgLoadRuntimeDesktop, @DesktopLoadRuntimeDesktop, HookDesktopLoadRuntimeDesktop);
  end;
end;


{
coreide140.@Editorform@TEditWindow@TabControlDblClick$qqrp14System@TObject:
2084FB10 55               push ebp
2084FB11 8BEC             mov ebp,esp
2084FB13 83C4F0           add esp,-$10
2084FB16 53               push ebx
2084FB17 56               push esi
2084FB18 57               push edi
2084FB19 8945FC           mov [ebp-$04],eax
2084FB1C 8B45FC           mov eax,[ebp-$04]
2084FB1F 80B85105000000   cmp byte ptr [eax+$00000551],$00  <<< we are interested in this variable
}

type
  PTabControlDblClickRec = ^TTabControlDblClickRec;
  TTabControlDblClickRec = packed record
    PushEbp: Byte;
    MovEbpEsp: Word;
    AddEsp_10: array[0..2] of Byte;
    PushEbx: Byte;
    PushEsi: Byte;
    PushEdi: Byte;
    MovMemEax: array[0..2] of Byte;
    MovEaxMem: array[0..2] of Byte;
    CmpMem0: packed record
               CmpEax: Word;
               Offset: Integer;
               Zero: Byte;
             end;
  end;

procedure TDSUFeaturesConfig.UpdateEditorDblClickAction;
const
  ZoomModes: array[TEditorDblClickAction] of Byte = (0, 2, 3);
  {$IFDEF CPUX64}
  DblClickCode: array[0..24] of Byte = (
    $55, $41, $56, $41, $55, $57, $56, $53,
    $48, $83, $EC, $38,
    $48, $8B, $EC,
    $48, $89, $4D, $70,
    $48, $8B, $45, $70,
    $80, $B8
  );
  {$ENDIF}
var
  LibHandle: THandle;

  {$IFDEF CPUX64}
  DblClick: PByte;
  {$ELSE}
  DblClick: PTabControlDblClickRec;
  {$ENDIF}

  EditWindow: TCustomForm;
begin
  if FZoomModeOffset = 0 then
  begin
    LibHandle := GetModuleHandle(coreide_bpl);
    if LibHandle <> 0 then
    begin
      DblClick := DbgStrictGetProcAddress(LibHandle,
        {$IFNDEF CPUX64}'@Editorform@TEditWindow@TabControlDblClick$qqrp14System@TObject'{$ENDIF}
        {$IFDEF CPUX64}'_ZN10Editorform11TEditWindow18TabControlDblClickEPN6System7TObjectE'{$ENDIF});

      if DblClick <> nil then
      begin
        {$IFDEF CPUX64}
        if CompareMem(DblClick, @DblClickCode, SizeOf(DblClickCode)) and
           (PByte(DblClick + 29)^ = 0)
        then
          FZoomModeOffset := PInteger(DblClick + 25)^;
        {$ELSE}
        if (DblClick.PushEbp = $55) and
           (DblClick.MovEbpEsp = $EC8B) and
           (DblClick.AddEsp_10[0] = $83) and
           (DblClick.AddEsp_10[1] = $C4) and
           (DblClick.AddEsp_10[2] = $F0) and
           (DblClick.PushEbx = $53) and
           (DblClick.PushEsi = $56) and
           (DblClick.PushEdi = $57) and
           (DblClick.MovMemEax[0] = $89) and
           (DblClick.MovMemEax[1] = $45) and
           (DblClick.MovMemEax[2] = $FC) and
           (DblClick.MovEaxMem[0] = $8B) and
           (DblClick.MovEaxMem[1] = $45) and
           (DblClick.MovEaxMem[2] = $FC) and
           (DblClick.CmpMem0.CmpEax = $B880) and
           (DblClick.CmpMem0.Zero = $00)
        then
        begin
          FZoomModeOffset := DblClick.CmpMem0.Offset;
        end;
        {$ENDIF}
      end;
    end;
  end;

  { Only for the main editor window }
  if FZoomModeOffset <> 0 then
  begin
    EditWindow := FindForm('EditWindow_0', 'TEditWindow');
    if EditWindow <> nil then
      PByte(PAnsiChar(Pointer(EditWindow)) + FZoomModeOffset)^ := ZoomModes[FEditorDblClickAction];
  end;
end;
{$IF CompilerVersion = 21.0} // Delphi 2010
{
org
8B45F3           mov eax,[ebp-$0d]
803800           cmp byte ptr [eax],$00
740F             jz +$0F
8A45FB           mov al,[ebp-$05]
*2C02             sub al,$02
*7308             jnb +$08
8B45FC           mov eax,[ebp-$04]
E8C2FBFFFF       call $05a1e078

803E00           cmp byte ptr [esi],$00
*740C             jz $2190f0de
*80EB02           sub bl,$02
7307             jnb $2190f0de
8BC7             mov eax,edi
E86AD4FFFF       call $2190c548
33C0             xor eax,eax

patched:

8B45F3           mov eax,[ebp-$0d]
803800           cmp byte ptr [eax],$00
740F             jz +$0F
8A45FB           mov al,[ebp-$05]
*2C01             sub al,$01
*7508             jnz +$08
8B45FC           mov eax,[ebp-$04]
E8C2FBFFFF       call $05a1e078
}

const
  PascalProjectUpdaterBytesIdx = 7;
  PascalProjectUpdaterBytes: array[0..12] of SmallInt = (
    $80, $3F, $00,           // cmp byte ptr [edi],$00
    $74, $0C,                // jz +$0c
    $80, $EB, -1,            // sub bl,$02   => sub bl,1
    -1, $07,                 // jnb +$07     => jnz +$07
    $8B, $C6,                // mov eax,esi
    $E8                      // call
  );

  PascalPackageCodeUpdaterBytesIdx = 7;
  PascalPackageCodeUpdaterBytes: array[0..18] of SmallInt = (
    $80, $3E, $00,           // cmp byte ptr [esi],$00
    $74, $0C,                // jz $+0c
    $80, $EB, -1,            // sub bl,$02   => sub bl,$01
    -1, $07,                 // jnb +$07     => jnz $+07
    $8B, $C7,                // mov eax,edi
    $E8, -1, -1, -1, -1,     // call
    $33, $C0                 // xor eax,eax
  );

  CppProjectUpdaterBytesIdx = 12;
  CppProjectUpdaterBytes: array[0..18] of SmallInt = (
    $8B, $45, $F3,           // mov eax,[ebp-$0d]
    $80, $38, $00,           // cmp byte ptr [eax],$00
    $74, $0F,                // jz +$0f
    $8A, $45, $FB,           // mov al,[ebp-$05]
    $2C, -1,                 // sub al,$02    => sub al,$01
    -1, $08,                 // jnb +$08      => jnz +$08
    $8B, $45, $FC,           // mov eax,[ebp-$04]
    $E8                      // call
  );

  CppPackageProjectUpdaterBytesIdx = 12;
  CppPackageProjectUpdaterBytes: array[0..18] of SmallInt = (
    $8B, $45, $F3,           // mov eax,[ebp-$0d]
    $80, $38, $00,           // cmp byte ptr [eax],$00
    $74, $0F,                // jz +$0f
    $8A, $45, $FB,           // mov al,[ebp-$05]
    $2C, -1,                 // sub al,$02    => sub al,$01
    -1, $08,                 // jnb +$08      => jnz +$08
    $8B, $45, $FC,           // mov eax,[ebp-$04]
    $E8                      // call
  );

procedure TDSUFeaturesConfig.SetIncBuildNumOnBuildOnly(const Value: Boolean);

  procedure Patch(ModuleName: PChar; ProcName: PAnsiChar; EnablePatch: Boolean;
    const Bytes: array of SmallInt; PatchIndex: Integer);
  type
    PPatchArray = ^TPatchArray;
    TPatchArray = array[0..1] of Byte;
  const
    EnableValue: TPatchArray = ($01, $75);
    DisableValue: TPatchArray = ($02, $73);
  var
    Value: PPatchArray;
    Proc: Pointer;
    P: PByte;
    n: SIZE_T;
  begin
    if EnablePatch then
      Value := @EnableValue
    else
      Value := @Disablevalue;

    Proc := DbgStrictGetProcAddress(GetModuleHandle(ModuleName), ProcName);
    if Proc <> nil then
    begin
      P := FindMethodPtr(Proc, Bytes, 256);
      if P <> nil then
        WriteProcessMemory(GetCurrentProcess, @P[PatchIndex], Value, SizeOf(TPatchArray), n);

      {if P = nil then
      asm
        call Proc
      end;}
    end;
  end;

begin
  if Value <> IncBuildNumOnBuildOnly then
  begin
    FIncBuildNumOnBuildOnly := Value;

    {$IFNDEF CPUX64}
    // IncBuildNumOnBuildOnly uses x86 byte-pattern patching - not supported on x64
    Patch(delphicoreide_bpl, '@Pasmgr@TPascalPackageCodeUpdater@AfterCompile$qqr21Compintf@TCompileModeroo',
      FIncBuildNumOnBuildOnly, PascalPackageCodeUpdaterBytes, PascalPackageCodeUpdaterBytesIdx);
    Patch(delphicoreide_bpl, '@Pasmgr@TPascalProjectUpdater@AfterCompile$qqr21Compintf@TCompileModeroo',
      FIncBuildNumOnBuildOnly, PascalProjectUpdaterBytes, PascalProjectUpdaterBytesIdx);

    if GetModuleHandle(bcbide_bpl) <> 0 then
    begin
      Patch(bcbide_bpl, '@Cppmgr@TCppProjectUpdater@AfterCompile$qqr21Compintf@TCompileModeroo',
        FIncBuildNumOnBuildOnly, CppProjectUpdaterBytes, CppProjectUpdaterBytesIdx);
      Patch(bcbide_bpl, '@Cppmgr@TCppPackageProjectUpdater@AfterCompile$qqr21Compintf@TCompileModeroo',
        FIncBuildNumOnBuildOnly, CppPackageProjectUpdaterBytes, CppPackageProjectUpdaterBytesIdx);
    end;
    {$ENDIF ~CPUX64}
  end;
end;
{$IFEND}

{$IF CompilerVersion >= 37.0} // Delphi 13+
{ Delphi 13 changed TStdPackageProjectContainer.ProcessAddCommand from the
  TLocalCommand enum (the old Delphi 2009 hook replaced Command = 4) to a
  command string; a diagnostic hook confirmed the "add contains" command is
  the string 'Add'. Same replacement as the 2009 feature: use the standard
  "Add to project" dialog instead of the package "Add" dialog, and let the
  package code updater use the plain project updater's AddProjectModule. }

procedure HookedProcessAddCommand(Instance: TObject; const Command: UnicodeString);
begin
  CodeRestore(ProcessAddCommandHook);
  try
    if Command = 'Add' then
      TStdProjectContainer_AddToProject(Instance)
    else
      TStdPackageProjectContainer_ProcessAddCommand(Instance, Command);
  finally
    CodeRedirect(@TStdPackageProjectContainer_ProcessAddCommand, @HookedProcessAddCommand, ProcessAddCommandHook);
  end;
end;

procedure HookedPackage_AddProjectModule(Instance: TObject);
begin
  TPascalProjectUpdater_AddProjectModule(Instance);
end;

procedure TDSUFeaturesConfig.SetReplacePackageAddContain(const Value: Boolean);
const
  {$IFNDEF CPUX64}
  sAddProjectModule = '@Pasmgr@TPascalProjectUpdater@AddProjectModule$qqrv';
  sPackage_AddProjectModule = '@Pasmgr@TPascalPackageCodeUpdater@AddProjectModule$qqrv';
  sProcessAddCommand = '@Pkgcontainers@TStdPackageProjectContainer@ProcessAddCommand$qqrx20System@UnicodeString';
  sAddToProject = '@Containers@TStdProjectContainer@AddToProject$qqrv';
  {$ENDIF}
  {$IFDEF CPUX64}
  sAddProjectModule = '_ZN6Pasmgr21TPascalProjectUpdater16AddProjectModuleEv';
  sPackage_AddProjectModule = '_ZN6Pasmgr25TPascalPackageCodeUpdater16AddProjectModuleEv';
  sProcessAddCommand = '_ZN13Pkgcontainers27TStdPackageProjectContainer17ProcessAddCommandEN6System13UnicodeStringE';
  sAddToProject = '_ZN10Containers20TStdProjectContainer12AddToProjectEv';
  {$ENDIF}
var
  Lib: THandle;
begin
  if Value <> FReplacePackageAddContain then
  begin
    FReplacePackageAddContain := Value;

    if not Assigned(TStdPackageProjectContainer_ProcessAddCommand) then
    begin
      Lib := GetModuleHandle(delphicoreide_bpl);
      if Lib <> 0 then
      begin
        TStdPackageProjectContainer_ProcessAddCommand := DbgStrictGetProcAddress(Lib, PAnsiChar(sProcessAddCommand));
        TPascalProjectUpdater_AddProjectModule := DbgStrictGetProcAddress(Lib, PAnsiChar(sAddProjectModule));
        TPascalPackageCodeUpdater_AddProjectModule := DbgStrictGetProcAddress(Lib, PAnsiChar(sPackage_AddProjectModule));
      end;
    end;
    if not Assigned(TStdProjectContainer_AddToProject) then
    begin
      Lib := GetModuleHandle(coreide_bpl);
      if Lib <> 0 then
        TStdProjectContainer_AddToProject := DbgStrictGetProcAddress(Lib, PAnsiChar(sAddToProject));
    end;

    if Assigned(TStdPackageProjectContainer_ProcessAddCommand) and Assigned(TStdProjectContainer_AddToProject) and
       Assigned(TPascalPackageCodeUpdater_AddProjectModule) and Assigned(TPascalProjectUpdater_AddProjectModule) then
    begin
      if FReplacePackageAddContain then
      begin
        CodeRedirect(@TStdPackageProjectContainer_ProcessAddCommand, @HookedProcessAddCommand, ProcessAddCommandHook);
        CodeRedirect(@TPascalPackageCodeUpdater_AddProjectModule, @HookedPackage_AddProjectModule, Package_AddProjectModuleHook);
      end
      else
      begin
        CodeRestore(ProcessAddCommandHook);
        CodeRestore(Package_AddProjectModuleHook);
      end;
    end;
  end;
end;
{$IFEND}

constructor TDSUFeaturesConfig.Create;
begin
  if BorlandIDEServices <> nil then
  begin
    GlobalBaseRegKey := (BorlandIDEServices as IOTAServices).GetBaseRegistryKey + '\Globals';
    if GlobalBaseRegKey[1] = '\' then
      GlobalBaseRegKey := Copy(GlobalBaseRegKey, 2, MaxInt);
  end;
  FTimerStructureView := TTimer.Create(nil);
  FTimerStructureView.Interval := 800;
  FTimerStructureView.OnTimer := StructureViewTimer;
  FTimerStructureView.Enabled := True;

  inherited Create(AppDataDirectory + '\DSUFeatures.xml', 'DSUFeatures');
end;

destructor TDSUFeaturesConfig.Destroy;
begin
  {$IF (CompilerVersion >= 20.0) and (CompilerVersion < 21.0)} // Delphi 2009
  UnhookFunction(DisabledGetRegionsHook);
  CodeRestore(ProcessAddCommandHook);
  CodeRestore(Package_AddProjectModuleHook);
  {$IFEND}
  {$IF CompilerVersion >= 37.0} // Delphi 13+
  CodeRestore(ProcessAddCommandHook);
  CodeRestore(Package_AddProjectModuleHook);
  {$IFEND}
  FTimerStructureView.Free;
  {$IF CompilerVersion <= 28.0} // XE7-, XE8 replaced DExplorer with *.chm files
  if KillDExplore then
    KillAllDExplore;
  {$IFEND}
  inherited Destroy;
end;

procedure TDSUFeaturesConfig.Init;
begin
  inherited Init;
  ShowFileProjectInPrjMgr := True;
  EditorDblClickAction := ecaZoom;

  {$IF CompilerVersion = 21.0} // Delphi 2010
  IncBuildNumOnBuildOnly := True;
  {$IFEND}

  {$IF CompilerVersion >= 21.0} // Delphi 2010+
  {$ELSE}
  FDisableCodeFolding := False;
  {$IFEND}
  {$IF (CompilerVersion < 21.0) or (CompilerVersion >= 37.0)} // pre-2010 + Delphi 13
  ReplacePackageAddContain := True;
  {$IFEND}

  FKillDExplore := True;
  ConfirmDlgOnDebugCtrlF1 := True;
  EvaluateIfDirectives := True;
  CleanupDebuggeeAtoms := True;

  LoadFromRegistry;
end;

procedure TDSUFeaturesConfig.Loaded;
begin
  inherited Loaded;
  // Installing an IDE update (or a new IDE build) writes the package list anew
  // and brings the feed package back. The XML still says it was switched off,
  // so take it out again - effective from the next IDE start.
  if FDisableWelcomePageFeed and WelcomePageFeedRegistered then
    SetWelcomePageFeedDisabled(True);
  LoadFromRegistry; // overwrite the XML settings
end;

function TDSUFeaturesConfig.GetOptionPages: TTreePage;
begin
  Result := TTreePage.Create('Extended IDE Settings', TFrameOptionPageDSUFeatures, Self);
end;

procedure TDSUFeaturesConfig.LoadFromRegistry;
begin
  if GlobalBaseRegKey <> '' then
  begin
    FDisablePackageCache := RegReadBoolDef(HKEY_CURRENT_USER, GlobalBaseRegKey, 'DDevExDisablePackageCache', False);
  end;
  // the package list is the state - the XML copy is only there for the options dialog
  FDisableWelcomePageFeed := WelcomePageFeedDisabled;
end;

procedure TDSUFeaturesConfig.SetRegValue(var Value: Boolean; NewValue: Boolean; const ValueName: string);
begin
  if NewValue <> Value then
  begin
    Value := NewValue;
    if not Loading and (GlobalBaseRegKey <> '') then
    begin
      if Value then
        RegWriteString(HKEY_CURRENT_USER, GlobalBaseRegKey, ValueName, '1')
      else
        RegDeleteEntry(HKEY_CURRENT_USER, GlobalBaseRegKey, ValueName);
    end;
  end;
end;

procedure TDSUFeaturesConfig.SetDisablePackageCache(Value: Boolean);
begin
  SetRegValue(FDisablePackageCache, Value, 'DDevExDisablePackageCache');
end;


var
  TProcess_stopOnFirstAddrHook: TRedirectCode;

{$IF CompilerVersion < 20.0} // pre-2009: debugger BPL import below not available
procedure TDSUFeaturesConfig.SetDontBreakOnSpawnedProcesses(const Value: Boolean);
begin
  FDontBreakOnSpawnedProcesses := Value;
end;
{$ELSE}

{$IFNDEF CPUX64}
const
  {$IF CompilerVersion >= 28.0} // XE7+
  _IDbkThread_ = '41System@%DelphiInterface$14Dbk@IDbkThread%'; // XE7+
  {$ELSE}
  _IDbkThread_ = '42System@%DelphiInterface$t14Dbk@IDbkThread%'; // 2007-XE6
  {$IFEND}

function TProcess_stopOnFirstAddr(Process: TObject; Addr: Pointer; const Intf: IInterface; var ShouldStop: LongWord): HRESULT; stdcall;
  external dbkdebugide_bpl name '@Debug@TProcess@stopOnFirstAddr$qqs' + _xp_ + '17Dbk@DbkProcAddr_tx' + _IDbkThread_ + 'rui';
{$ENDIF ~CPUX64}
{$IFDEF CPUX64}
function TProcess_stopOnFirstAddr(Process: TObject; Addr: Pointer; const Intf: IInterface; var ShouldStop: LongWord): HRESULT;
  external dbkdebugide_bpl name '_ZN5Debug8TProcess15stopOnFirstAddrEPN3Dbk13DbkProcAddr_tEN6System15DelphiInterfaceINS1_10IDbkThreadEEERj';
{$ENDIF CPUX64}

function DbgStopOnFirstAddr(Process: TObject; Addr: Pointer; const Intf: IInterface; var ShouldStop: LongWord): HRESULT; stdcall;
begin
  if (BorlandIDEServices as IOTADebuggerServices).ProcessCount <= 1 then
    ShouldStop := 1
  else
    ShouldStop := 0;
  Result := S_OK;
end;

procedure TDSUFeaturesConfig.SetDontBreakOnSpawnedProcesses(const Value: Boolean);
begin
  if Value <> FDontBreakOnSpawnedProcesses then
  begin
    if FDontBreakOnSpawnedProcesses then
      CodeRestore(TProcess_stopOnFirstAddrHook);
    FDontBreakOnSpawnedProcesses := Value;
    if FDontBreakOnSpawnedProcesses then
      CodeRedirect(@TProcess_stopOnFirstAddr, @DbgStopOnFirstAddr, TProcess_stopOnFirstAddrHook);
  end;
end;
{$IFEND}

{$IF CompilerVersion >= 21.0} // Delphi 2010+
procedure TDSUFeaturesConfig.SetDisableSourceFormatterHotkey(Value: Boolean);
var
  FormatterModule: TComponent;

  function UpdateAction(const ActionName: string): TAction;
  begin
    Result := TAction(FormatterModule.FindComponent(ActionName));
    if Result <> nil then
    begin
      if FFormatSourceOrgShortCut = 0 then
        FFormatSourceOrgShortCut := Result.ShortCut;

      if FDisableSourceFormatterHotkey then
        Result.ShortCut := 0
      else
        Result.ShortCut := FFormatSourceOrgShortCut;
    end;
  end;

var
  I: Integer;
  actnFormatSource: TAction;
  MenuItem: TMenuItem;
begin
  if Value <> FDisableSourceFormatterHotkey then
  begin
    FDisableSourceFormatterHotkey := Value;

    FormatterModule := Application.FindComponent('TogetherCommands');
    if FormatterModule <> nil then
    begin
      actnFormatSource := UpdateAction('actnFormatSource');
      if actnFormatSource <> nil then
      begin
        MenuItem := TMenuItem(Application.MainForm.FindComponent('mnuFormatSource'));
        if (MenuItem <> nil) and (MenuItem.Action <> nil) then
          TAction(MenuItem.Action).ShortCut := actnFormatSource.ShortCut;
      end;
    end
    else
    begin
      // Newer IDEs (seen in Delphi 13): the formatter has its own data module in
      // coreide. It has no owner, so only Screen knows it. Both actions have Ctrl+D.
      for I := 0 to Screen.DataModuleCount - 1 do
      begin
        if Screen.DataModules[I].ClassName = 'TFormatterActions' then
        begin
          FormatterModule := Screen.DataModules[I];
          UpdateAction('actFormatSource');
          UpdateAction('actFormatSource2');
          Break;
        end;
      end;
    end;
  end;
end;
{$IFEND}

{$IF CompilerVersion < 20.0} // pre-2009: the IDE has no code folding; hook symbols below are 2009+
procedure TDSUFeaturesConfig.SetDisableCodeFolding(const Value: Boolean);
begin
  FDisableCodeFolding := Value;
end;

procedure TDSUFeaturesConfig.SetReplacePackageAddContain(const Value: Boolean);
begin
  FReplacePackageAddContain := Value;
end;
{$IFEND}

{$IF (CompilerVersion >= 20.0) and (CompilerVersion < 21.0)} // Delphi 2009
function DisabledGetRegions(Instance: TObject): TOTARegions;
begin
  Result := nil;
end;

procedure TDSUFeaturesConfig.SetDisableCodeFolding(const Value: Boolean);
{ In Delphi 2009 Code Folding is done in the main thread and it is very
  slow (much improved in Delphi 2010). }
const
  SGetRegions = '@Pasmgr@TUnitManager@GetRegions$qqrv';
begin
  if Value <> FDisableCodeFolding then
  begin
    FDisableCodeFolding := Value;
    if FDisableCodeFolding then
      HookFunction(delphicoreide_bpl, SGetRegions, @DisabledGetRegions, DisabledGetRegionsHook)
    else
      UnhookFunction(DisabledGetRegionsHook);
  end;
end;

procedure HookedProcessAddCommand(Instance: TObject; Command: Integer);
begin
  CodeRestore(ProcessAddCommandHook);
  try
    if Command = 4 then
      TStdProjectContainer_AddToProject(Instance)
    else
      TStdPackageProjectContainer_ProcessAddCommand(Instance, Command);
  finally
    CodeRedirect(@TStdPackageProjectContainer_ProcessAddCommand, @HookedProcessAddCommand, ProcessAddCommandHook);
  end;
end;

procedure HookedPackage_AddProjectModule(Instance: TObject);
begin
  TPascalProjectUpdater_AddProjectModule(Instance);
end;

procedure TDSUFeaturesConfig.SetReplacePackageAddContain(const Value: Boolean);
const
  {$IFNDEF CPUX64}
  sAddProjectModule = '@Pasmgr@TPascalProjectUpdater@AddProjectModule$qqrv';
  sPackage_AddProjectModule = '@Pasmgr@TPascalPackageCodeUpdater@AddProjectModule$qqrv';
  sProcessAddCommand = '@Pkgcontainers@TStdPackageProjectContainer@ProcessAddCommand$qqrx27Containerintf@TLocalCommand';
  sAddToProject = '@Containers@TStdProjectContainer@AddToProject$qqrv';
  {$ENDIF}
  {$IFDEF CPUX64}
  sAddProjectModule = '_ZN6Pasmgr21TPascalProjectUpdater16AddProjectModuleEv';
  sPackage_AddProjectModule = ''; // NOT FOUND on x64
  sProcessAddCommand = ''; // NOT FOUND on x64
  sAddToProject = '_ZN10Containers20TStdProjectContainer12AddToProjectEv';
  {$ENDIF}
var
  Lib: THandle;
begin
  if Value <> FReplacePackageAddContain then
  begin
    FReplacePackageAddContain := Value;

    if not Assigned(TStdPackageProjectContainer_ProcessAddCommand) then
    begin
      Lib := GetModuleHandle(delphicoreide_bpl);
      if Lib <> 0 then
      begin
        if sProcessAddCommand <> '' then
          TStdPackageProjectContainer_ProcessAddCommand := DbgStrictGetProcAddress(Lib, PAnsiChar(sProcessAddCommand));
        if sAddProjectModule <> '' then
          TPascalProjectUpdater_AddProjectModule := DbgStrictGetProcAddress(Lib, PAnsiChar(sAddProjectModule));
        if sPackage_AddProjectModule <> '' then
          TPascalPackageCodeUpdater_AddProjectModule := DbgStrictGetProcAddress(Lib, PAnsiChar(sPackage_AddProjectModule));
      end;
    end;
    if not Assigned(TStdProjectContainer_AddToProject) then
    begin
      Lib := GetModuleHandle(coreide_bpl);
      if Lib <> 0 then
        if sAddToProject <> '' then
          TStdProjectContainer_AddToProject := DbgStrictGetProcAddress(Lib, PAnsiChar(sAddToProject));
    end;

    if Assigned(TStdPackageProjectContainer_ProcessAddCommand) and Assigned(TStdProjectContainer_AddToProject) and
       Assigned(TPascalPackageCodeUpdater_AddProjectModule) and Assigned(TPascalProjectUpdater_AddProjectModule) then
    begin
      if FReplacePackageAddContain then
      begin
        CodeRedirect(@TStdPackageProjectContainer_ProcessAddCommand, @HookedProcessAddCommand, ProcessAddCommandHook);
        CodeRedirect(@TPascalPackageCodeUpdater_AddProjectModule, @HookedPackage_AddProjectModule, Package_AddProjectModuleHook);
      end
      else
      begin
        CodeRestore(ProcessAddCommandHook);
        CodeRestore(Package_AddProjectModuleHook);
      end;
    end;
  end;
end;
{$IFEND}

type
  IBorlandIDE = interface
    ['{94E8CFB7-D95E-11D1-AB02-00C04FB16FB3}']
    function CreateProjectGroup(const AProjectGroup, AFileSystem: string; Existing: Boolean): Boolean;
    function OpenFile(const AFileName: string; MustExist, Show: Boolean): TObject;
    function Compile(CompileMode: {TCompileMode}Integer; Wait: Boolean): Boolean;
    procedure FileOpenDialog(const AFileName: string);
    function CloseProjectGroup: Boolean;
    function TerminateDebugging: Boolean;
    {...}
  end;

var
  OrgCallOpenModuleFile: procedure(const ModuleName, EditorFileName: string);

{$IF CompilerVersion >= 20.0} // 2009+: pre-2009 coreide has no Commonpasreg.OpenModuleFile hook point
{$IFNDEF CPUX64}
procedure OpenModuleFile(const ModuleName, EditorFileName: string);
  external delphicoreide_bpl name '@Commonpasreg@OpenModuleFile$qqrx20System@UnicodeStringt1';
{$ENDIF}
{$IFDEF CPUX64}
procedure OpenModuleFile(const ModuleName, EditorFileName: string);
  external delphicoreide_bpl name '_ZN12Commonpasreg14OpenModuleFileEN6System13UnicodeStringES1_';
{$ENDIF}
{$IFEND}

{$IFNDEF CPUX64}
{$IF CompilerVersion >= 22.0} // Delphi XE+
function ExpandRootMacro(const InString: string; const AdditionalVars: TObject = nil): string;
  external coreide_bpl name '@Uiutils@ExpandRootMacro$qqrx20System@UnicodeString' + _xp_ + '22Codemgr@TNameValueHash';
{$ELSE}
function ExpandRootMacro(const Name: string): string;
  external coreide_bpl name '@Uiutils@ExpandRootMacro$qqrx' + {$IF CompilerVersion >= 20.0}'20System@UnicodeString'{$ELSE}'17System@AnsiString'{$IFEND};
{$IFEND}
{$ENDIF ~CPUX64}
{$IFDEF CPUX64}
function ExpandRootMacro(const InString: string; const AdditionalVars: TObject = nil): string;
  external coreide_bpl name '_ZN7Uiutils15ExpandRootMacroEN6System13UnicodeStringEPN7Codemgr14TNameValueHashE';
{$ENDIF CPUX64}

{$IFNDEF CPUX64}
procedure VarBorlandIDE;
  external coreide_bpl name '@Ideintf@BorlandIDE';
{$ENDIF}
{$IFDEF CPUX64}
procedure VarBorlandIDE;
  external coreide_bpl name '_ZN7Ideintf10BorlandIDEE';
{$ENDIF}

procedure HookedOpenModuleFile(const ModuleName, EditorFileName: string);
const
  InvalidNames: array[0..9] of string = (
    'LPT1', 'LPT2', 'LPT3', 'COM1', 'COM2', 'COM3', 'COM4', 'CON', 'AUX', 'PRN'
  );

  cWin32Platform = 'Win32';
  cWinNX32Platform = 'WinNX32';
  cOSX32Platform = 'OSX32';
  cWin64Platform = 'Win64';
  cLinux32Platform = 'Linux32';
  cAndroidPlatform = 'Android';
  ciOSSimulatorPlatform = 'iOSSimulator';
  ciOSDevicePlatform = 'iOSDevice';

  function FindEditorFileProject(const FileName: string): IOTAProject;
  var
    ProjectIndex, I: Integer;
    Group: IOTAProjectGroup;
  begin
    Result := GetActiveProject();
    if Result <> nil then
      if FindModuleInfo(Result, FileName) <> nil then // ToolsAPIHelpers (D7's IOTAProject has no FindModuleInfo)
        Exit;

    Group := GetActiveProjectGroup();
    if Group <> nil then
    begin
      for ProjectIndex := 0 to Group.ProjectCount - 1 do
      begin
        Result := Group.Projects[ProjectIndex];
        if AnsiSameText(FileName, Result.FileName) or (FindModuleInfo(Result, FileName) <> nil) then
          Exit;
        for I := 0 to Result.ModuleFileCount - 1 do
          if AnsiSameText(FileName, Result.ModuleFileEditors[I].FileName) then
            Exit;
      end;
    end;
    Result := GetActiveProject();
  end;

  function FindProjectModuleInfo(const Project: IOTAProject; const ModuleFileName: string): IOTAModuleInfo;
  var
    I: Integer;
    FileName: string;
  begin
    for I := 0 to Project.GetModuleCount - 1 do
    begin
      Result := Project.GetModule(I);
      FileName := ExtractFileName(Result.FileName);
      if FileName <> '' then
      begin
        if AnsiSameText(FileName, ModuleFileName) or
           AnsiSameText(FileName, ModuleFileName + ExtractFileExt(FileName)) or
           (AnsiSameText(ChangeFileExt(FileName, '.dfm'), ModuleFileName)
            and FileExists(ChangeFileExt(Result.FileName, '.dfm'))) then
        begin
          Exit;
        end;
      end;
    end;
    for I := 0 to Project.ModuleFileCount - 1 do
    begin
      FileName := Project.ModuleFileEditors[I].FileName;
      if AnsiSameText(FileName, ModuleFileName) or
         AnsiSameText(FileName, ModuleFileName + ExtractFileExt(FileName)) then
        Exit;
    end;
    Result := nil;
  end;

  procedure AppendPath(var Path: string; const AppendPath: string);
  begin
    if Path = '' then
      Path := Trim(AppendPath)
    else
      Path := Path + ';' + Trim(AppendPath);
  end;

  procedure AppendProjectSearchDirs(var SearchPaths: string; const Project: IOTAProject);
  var
    {$IF CompilerVersion >= 20.0} // 2009+
    OptionConfig: IOTAProjectOptionsConfigurations;
    BuildConfig: IOTABuildConfiguration;
    {$IFEND}
    Dirs: TStrings;
    CurDir: string;
    I: Integer;
  begin
    AppendPath(SearchPaths, ExtractFileDir(Project.FileName));

    Dirs := TStringList.Create;
    try
      {$IF CompilerVersion >= 20.0} // 2009+
      if Supports(Project.ProjectOptions, IOTAProjectOptionsConfigurations, OptionConfig) then
      begin
        BuildConfig := OptionConfig.ActiveConfiguration;
        if (BuildConfig = nil) and (OptionConfig.ConfigurationCount > 0) then
          BuildConfig := OptionConfig.Configurations[0];

        if BuildConfig <> nil then
          BuildConfig.GetValues(DCCStrs.sUnitSearchPath, Dirs);
      end
      else
      {$IFEND}
        SplitPaths(Dirs, VarToStrDef(Project.ProjectOptions.Values['UnitDir'], ''));

      CurDir := GetCurrentDir;
      try
        SetCurrentDir(ExtractFileDir(Project.FileName));
        for I := 0 to Dirs.Count - 1 do
          AppendPath(SearchPaths, ExpandFileName(ExpandRootMacro(Dirs[I])));
      finally
        SetCurrentDir(CurDir);
      end;
    finally
      Dirs.Free;
    end;
  end;

  function FindInSearchPath(const FileName, SearchPath: string; Namespaces: TStrings): string;
  var
    I, Count: Integer;
    Name, Dir, BaseName: string;
  begin
    if Namespaces <> nil then
    begin
      Count := Namespaces.Count;
      Dir := ExtractFilePath(FileName);
      BaseName := '.' + ExtractFileName(FileName);
    end
    else
      Count := 1;

    for I := 0 to Count - 1 do
    begin
      if (I = 0) and (Namespaces = nil) then
        Name := FileName
      else
        Name := Dir + Namespaces[I] + BaseName;

      Result := FileSearch(Name, SearchPath);
      if Result <> '' then
        Break;
      Result := FileSearch(Name + '.pas', SearchPath);
      if Result <> '' then
        Break;
      Result := FileSearch(Name + '.inc', SearchPath);
      if Result <> '' then
        Break;
      Result := FileSearch(Name + '.cpp', SearchPath);
      if Result <> '' then
        Break;
      Result := FileSearch(Name + '.h', SearchPath);
      if Result <> '' then
        Break;
      Result := FileSearch(Name + '.hpp', SearchPath);
      if Result <> '' then
        Break;
    end;
  end;

var
  I, ProjectIndex: Integer;
  ModuleFileName: string;
  EditorFileProject: IOTAProject;
  Group: IOTAProjectGroup;
  ModuleInfo: IOTAModuleInfo;
  Module: IOTAModule;
  EnvOptions: IOTAEnvironmentOptions;
  SearchPath, IDESearchPath: string;
  CurDir, FoundFileName: string;
  {$IF CompilerVersion >= 23.0} // Delphi XE2+
  Namespaces: TStrings;
  PlatformName: string;
  FrameworkType: string;
  Configurations: IOTAProjectOptionsConfigurations;
  {$ELSE}
  BorlandIDE: IBorlandIDE;
  {$IFEND}
  OptionNames: TOTAOptionNameArray;
  OptionNameList: TStringList;
begin
  for I := 0 to High(InvalidNames) do
    if SameText(ChangeFileExt(ModuleName, ''), InvalidNames[I]) then
      raise Exception.Create('Cannot open device name');

  EditorFileProject := FindEditorFileProject(EditorFileName);
  Group := GetActiveProjectGroup();

  ModuleFileName := ExtractFileName(ModuleName);
  if ModuleFileName = ModuleName then // No path in the ModuleName => check the projects
  begin
    // Find the module in the active project
    ModuleInfo := nil;
    if EditorFileProject <> nil then
      ModuleInfo := FindProjectModuleInfo(EditorFileProject, ModuleFileName);
    if ModuleInfo = nil then
    begin
      if Group <> nil then
      begin
        // Find the module in the project group
        for ProjectIndex := 0 to Group.ProjectCount - 1 do
        begin
          if Group.Projects[ProjectIndex] <> EditorFileProject then
          begin
            ModuleInfo := FindProjectModuleInfo(Group.Projects[ProjectIndex], ModuleFileName);
            if ModuleInfo <> nil then
              Break;
          end;
        end;
      end;
    end;

    if ModuleInfo <> nil then
    begin
      Module := ModuleInfo.OpenModule;
      if Module <> nil then
      begin
        {$IF CompilerVersion >= 17.0} // 2005+
        Module.ShowFilename(ModuleInfo.FileName);
        {$ELSE} // D7's IOTAModule has no ShowFilename; show the module's main editor
        if Module.GetModuleFileCount > 0 then
          Module.GetModuleFileEditor(0).Show;
        {$IFEND}
        Exit;
      end;
    end;
  end;

  SearchPath := '';
  if EditorFileName <> '' then
    AppendPath(SearchPath, ExtractFileDir(EditorFileName));
  AppendPath(SearchPath, GetCurrentDir);

  // Try to find the file in the project's search path
  if EditorFileProject <> nil then
    AppendProjectSearchDirs(SearchPath, EditorFileProject);
  if Group <> nil then
    for ProjectIndex := 0 to Group.ProjectCount - 1 do
      if Group.Projects[ProjectIndex] <> EditorFileProject then
        AppendProjectSearchDirs(SearchPath, Group.Projects[ProjectIndex]);

  // Try to find the file in the global search paths
  EnvOptions := (BorlandIDEServices as IOTAServices).GetEnvironmentOptions;
  IDESearchPath := '';

  // Don't access EnvOptions that don't exist (in the loaded personalities). The IDE will crash.
  OptionNames := EnvOptions.GetOptionNames;
  OptionNameList := TStringList.Create;
  try
    OptionNameList.Duplicates := dupIgnore; // OptionNames are duplicated for each Platform but there is no way to access them through EnvOptions
    OptionNameList.Sorted := True;

    for I := 0 to High(OptionNames) do
      OptionNameList.Add(OptionNames[I].Name);
    OptionNames := nil; // release memory

    if OptionNameList.IndexOf('LibraryPath') <> -1 then
      AppendPath(IDESearchPath, GetProjectEnvOptionPaths(EditorFileProject, 'LibraryPath'));
    if OptionNameList.IndexOf('BrowsingPath') <> -1 then
      AppendPath(IDESearchPath, GetProjectEnvOptionPaths(EditorFileProject, 'BrowsingPath'));
    if OptionNameList.IndexOf('CppLibraryPath') <> -1 then
      AppendPath(IDESearchPath, GetProjectEnvOptionPaths(EditorFileProject, 'CppLibraryPath'));
    if OptionNameList.IndexOf('CppIncludePath') <> -1 then
      AppendPath(IDESearchPath, GetProjectEnvOptionPaths(EditorFileProject, 'CppIncludePath'));
    if OptionNameList.IndexOf('CppSearchPath') <> -1 then
      AppendPath(IDESearchPath, GetProjectEnvOptionPaths(EditorFileProject, 'CppSearchPath'));
    if OptionNameList.IndexOf('CppBrowsingPath') <> -1 then
      AppendPath(IDESearchPath, GetProjectEnvOptionPaths(EditorFileProject, 'CppBrowsingPath'));
  finally
    OptionNameList.Free;
  end;
  EnvOptions := nil;
  IDESearchPath := ExpandRootMacro(IDESearchPath);

  FoundFileName := '';
  AppendPath(SearchPath, IDESearchPath);
  SearchPath := SplitAndConcatList(SearchPath, ';'); // eliminates duplicates

  CurDir := GetCurrentDir;
  try
    if EditorFileProject <> nil then
      SetCurrentDir(ExtractFileDir(EditorFileProject.FileName));

    FoundFileName := FindInSearchPath(ModuleName, SearchPath, nil);
    if (FoundFileName = '') and (ModuleName <> ModuleFileName) then
      FoundFileName := FindInSearchPath(ModuleFileName, SearchPath, nil);

    {$IF CompilerVersion >= 23.0} // Delphi XE2
    if FoundFileName = '' then
    begin
      Namespaces := TStringList.Create;
      try
        if EditorFileProject <> nil then
        begin
          if Supports(EditorFileProject.ProjectOptions, IOTAProjectOptionsConfigurations, Configurations) then
            ExtractStrings([';'], [], PChar(Configurations.ActiveConfiguration.Value[DCCStrs.sNamespace]), Namespaces);

          PlatformName := EditorFileProject.CurrentPlatform;
          FrameworkType := EditorFileProject.FrameworkType;
        end
        else
        begin
          PlatformName := cWin32Platform;
          FrameworkType := sFrameworkTypeVCL;
        end;

        // RTL
        ExtractStrings([';'], [], 'System;Xml;Data;Datasnap;Web;Soap', Namespaces);
        // Windows
        if (PlatformName = cWin32Platform) or (PlatformName = cWin64Platform) then
          ExtractStrings([';'], [], 'Winapi;System.Win;Data.Win;Datasnap.Win;Web.Win;Soap.Win;Xml.Win', Namespaces);
        // Win32
        if PlatformName = cWin32Platform then
          ExtractStrings([';'], [], 'Bde', Namespaces);
        // MacOS
        if (PlatformName = cOSX32Platform) or {(PlatformName = cOSX64Platform) or}
           (PlatformName = ciOSSimulatorPlatform) or (PlatformName = ciOSDevicePlatform) then
          ExtractStrings([';'], [], 'System.Mac;Macapi;Posix', Namespaces);

        // Framework
        if FrameworkType = sFrameworkTypeVCL then
          ExtractStrings([';'], [], 'Vcl;Vcl.Imaging;Vcl.Touch;Vcl.Samples;Vcl.Shell', Namespaces)
        else if FrameworkType = sFrameworkTypeFMX then
          ExtractStrings([';'], [], 'FMX', Namespaces)
        else if FrameworkType = sFrameworkTypeFMI then
          ExtractStrings([';'], [], 'FMI', Namespaces); // FreePascal version used in XE2, XE3 dropped it

        // remove duplicates
        for I := Namespaces.Count - 1 downto 0 do
          if Namespaces.IndexOf(Namespaces[I]) <> I then
            Namespaces.Delete(I);

        if Namespaces.Count > 0 then
        begin
          FoundFileName := FindInSearchPath(ModuleName, SearchPath, Namespaces);
          if (FoundFileName = '') and (ModuleName <> ModuleFileName) then
            FoundFileName := FindInSearchPath(ModuleFileName, SearchPath, Namespaces);
        end;
      finally
        Namespaces.Free;
      end;
    end;
    {$IFEND}
    if FoundFileName <> '' then
    begin
      // IOTAActionServices.OpenFile needs the full file name. Otherwise it would create the backup
      // file in the wrong folder as we change the current directory.
      FoundFileName := ExpandFileName(FoundFileName);
    end;
  finally
    if EditorFileProject <> nil then
      SetCurrentDir(CurDir);
  end;

  if FoundFileName <> '' then
    (BorlandIDEServices as IOTAActionServices).OpenFile(FoundFileName)
  else
  begin
    {$IF CompilerVersion >= 23.0} // Delphi XE2+
    OrgCallOpenModuleFile(ModuleName, EditorFileName);
    {$ELSE}
    BorlandIDE := IBorlandIDE(GetActualAddr(@VarBorlandIDE)^);
    BorlandIDE.FileOpenDialog(ModuleName);
    {$IFEND}
  end;
end;

procedure TDSUFeaturesConfig.SetReplaceOpenFileAtCursor(const Value: Boolean);
begin
  {$IF CompilerVersion >= 20.0}
  if Value <> FReplaceOpenFileAtCursor then
  begin
    FReplaceOpenFileAtCursor := Value;
    if FReplaceOpenFileAtCursor then
      @OrgCallOpenModuleFile := RedirectOrgCall(@OpenModuleFile, @HookedOpenModuleFile)
    else
      RestoreOrgCall(@OpenModuleFile, @OrgCallOpenModuleFile);
  end;
  {$ELSE} // pre-2009: no OpenModuleFile hook point
  FReplaceOpenFileAtCursor := Value;
  {$IFEND}
end;

{----------------------------------------------------------------------------------}

var
  TDelphiProjectModuleHandler_GetFormListHook: TRedirectCode;
  TDelphiProjectModuleHandler_GetFormList: procedure(Instance: TObject; List: TStrings);

{$IF CompilerVersion < 20.0} // pre-2009: load-time imports below use 2009+ mangled names
procedure TDSUFeaturesConfig.SetShowAllFrames(const Value: Boolean);
begin
  FShowAllFrames := Value;
end;
{$ELSE}

{$IFNDEF CPUX64}
procedure TPascalProjectUpdaterClass;
  external delphicoreide_bpl name '@Pasmgr@TPascalProjectUpdater@';
{$ENDIF}
{$IFDEF CPUX64}
procedure TPascalProjectUpdaterClass;
  external delphicoreide_bpl name '_ZTVN6Pasmgr21TPascalProjectUpdaterE';
{$ENDIF}
{$IFNDEF CPUX64}
procedure TPascalProjectUpdater_GetFormList(Instance: TObject; List: TStrings);
  external delphicoreide_bpl name
    '@Pasmgr@TPascalProjectUpdater@GetFormList$qqrp' + System_Classes_TStrings;
{$ENDIF}
{$IFDEF CPUX64}
procedure TPascalProjectUpdater_GetFormList(Instance: TObject; List: TStrings);
  external delphicoreide_bpl name
    '_ZN6Pasmgr21TPascalProjectUpdater11GetFormListEPN6System7Classes8TStringsE';
{$ENDIF}

procedure HookedTDelphiProjectModuleHandler_GetFormList(Instance: TObject; List: TStrings);
const
  //IID_Project: TGUID = '{0BB18D53-B8C5-4909-A98A-DFD5D3C64336}';
  IID_ProjectUpdater: TGUID = '{291DE60F-6EB6-4A03-B594-52488D52C5E5}';
var
  Group: IOTAProjectGroup;
  I: Integer;
  Prj, InstancePrj: IInterface;
  PrjObj: TObject;
  PascalProjectUpdaterClass: TClass;
begin
  CodeRestore(TDelphiProjectModuleHandler_GetFormListHook);
  try
    TDelphiProjectModuleHandler_GetFormList(Instance, List);

    Group := GetActiveProjectGroup;
    if (Group <> nil) and Supports(Instance, IID_ProjectUpdater, InstancePrj) then
    begin
      PascalProjectUpdaterClass := GetActualAddr(@TPascalProjectUpdaterClass);
      for I := 0 to Group.ProjectCount - 1 do
      begin
        if Group.Projects[I].ProjectType = sPackage then
        begin
          if Supports(Group.Projects[I], IID_ProjectUpdater, Prj) and (Prj <> InstancePrj) then
          begin
            PrjObj := DelphiInterfaceToObject(Prj);
            if PrjObj.InheritsFrom(PascalProjectUpdaterClass) then // protect against new IDE code
              TPascalProjectUpdater_GetFormList(PrjObj, List);
          end;
        end;
      end;
    end;
  finally
    CodeRedirect(@TDelphiProjectModuleHandler_GetFormList, @HookedTDelphiProjectModuleHandler_GetFormList, TDelphiProjectModuleHandler_GetFormListHook);
  end;
end;

procedure TDSUFeaturesConfig.SetShowAllFrames(const Value: Boolean);
const
  {$IFNDEF CPUX64}
  sGetFormList = '@Basedelphiproject@TDelphiProjectModuleHandler@GetFormList$qqrp' + System_Classes_TStrings;
  {$ENDIF}
  {$IFDEF CPUX64}
  sGetFormList = '_ZN17Basedelphiproject27TDelphiProjectModuleHandler11GetFormListEPN6System7Classes8TStringsE';
  {$ENDIF}
begin
  if Value <> FShowAllFrames then
  begin
    FShowAllFrames := Value;
    if not Assigned(TDelphiProjectModuleHandler_GetFormList) then
      TDelphiProjectModuleHandler_GetFormList := DbgStrictGetProcAddress(GetModuleHandle(delphicoreide_bpl), PAnsiChar(sGetFormList));

    if Assigned(TDelphiProjectModuleHandler_GetFormList) then
    begin
      if FShowAllFrames then
        CodeRedirect(@TDelphiProjectModuleHandler_GetFormList, @HookedTDelphiProjectModuleHandler_GetFormList, TDelphiProjectModuleHandler_GetFormListHook)
      else
        CodeRestore(TDelphiProjectModuleHandler_GetFormListHook);
    end;
  end;
end;
{$IFEND}

{----------------------------------------------------------------------------------}

{$IFNDEF CPUX64}
procedure TCustomEditControl_HelpKeyword(Editor: TControl);
  external coreide_bpl name {$IF CompilerVersion >= 20.0}'@Editorcontrol@TCustomEditControl@HelpKeyword$qqrv'{$ELSE}'@Editors@TCustomEditControl@HelpKeyword$qqrv'{$IFEND}; // D7: unit is "Editors"
{$ENDIF}
{$IFDEF CPUX64}
procedure TCustomEditControl_HelpKeyword(Editor: TControl);
  external coreide_bpl name '_ZN13Editorcontrol18TCustomEditControl11HelpKeywordEv';
{$ENDIF}

var
  OrgEditorHelpKeyword: procedure(Editor: TControl);

procedure EditorHelpKeyword(Editor: TControl);
var
  DebuggerServices: IOTADebuggerServices;
begin
  if Supports(BorlandIDEServices, IOTADebuggerServices, DebuggerServices) and
     (DebuggerServices.ProcessCount > 0) and (GetKeyState(VK_CONTROL) and $80 <> 0) then
  begin
    if MessageDlg(sDoYouWantToInvokeTheContextHelp, mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;
  end;
  OrgEditorHelpKeyword(Editor);
end;

procedure TDSUFeaturesConfig.SetConfirmDlgOnDebugCtrlF1(const Value: Boolean);
begin
  if Value <> FConfirmDlgOnDebugCtrlF1 then
  begin
    FConfirmDlgOnDebugCtrlF1 := Value;

    if FConfirmDlgOnDebugCtrlF1 then
    begin
      if Assigned(OrgEditorHelpKeyword) then
        RedirectOrg(@TCustomEditControl_HelpKeyword, @EditorHelpKeyword)
      else
        @OrgEditorHelpKeyword := RedirectOrgCall(@TCustomEditControl_HelpKeyword, @EditorHelpKeyword);
    end
    else
      RestoreOrgCall(@TCustomEditControl_HelpKeyword, @OrgEditorHelpKeyword);
  end;
end;

{----------------------------------------------------------------------------------}

procedure TDSUFeaturesConfig.SetDisableAlphaSortClassCompletion(const Value: Boolean);
begin
  if Value <> FDisableAlphaSortClassCompletion then
  begin
    FDisableAlphaSortClassCompletion := Value;
    InstallDisableAlphaSortClassCompletion(FDisableAlphaSortClassCompletion);
  end;
end;

procedure TDSUFeaturesConfig.SetF12HotKeySupport(const Value: Boolean);
begin
  if Value <> FF12HotKeySupport then
  begin
    FF12HotKeySupport := Value;
    InstallF12HotKeySupport(FF12HotKeySupport);
  end;
end;

procedure TDSUFeaturesConfig.SetNormalizeLineEndings(const Value: Boolean);
begin
  if Value <> FNormalizeLineEndings then
  begin
    FNormalizeLineEndings := Value;
    InstallNormalizeLineEndings(FNormalizeLineEndings);
  end;
end;

procedure TDSUFeaturesConfig.SetDisableWelcomePageFeed(const Value: Boolean);
begin
  if Value <> FDisableWelcomePageFeed then
  begin
    FDisableWelcomePageFeed := Value;
    // not while loading: Loaded reads the live package list back over the XML
    if not Loading then
      SetWelcomePageFeedDisabled(Value);
  end;
end;

procedure TDSUFeaturesConfig.SetDisableDebugHeap(const Value: Boolean);
begin
  if Value <> FDisableDebugHeap then
  begin
    FDisableDebugHeap := Value;
    InstallDisableDebugHeap(FDisableDebugHeap);
  end;
end;

procedure TDSUFeaturesConfig.SetEvaluateIfDirectives(const Value: Boolean);
begin
  if Value <> FEvaluateIfDirectives then
  begin
    FEvaluateIfDirectives := Value;
    InstallFixIfDirectiveParsing(FEvaluateIfDirectives);
  end;
end;

procedure TDSUFeaturesConfig.SetCleanupDebuggeeAtoms(const Value: Boolean);
begin
  if Value <> FCleanupDebuggeeAtoms then
  begin
    FCleanupDebuggeeAtoms := Value;
    InstallCleanupDebuggeeAtoms(FCleanupDebuggeeAtoms);
  end;
end;

{----------------------------------------------------------------------------------}

{$IF CompilerVersion >= 21.0} // Rtti-based VirtTreeHandler (2010+)
procedure TDSUFeaturesConfig.PMGetText(Sender: TObject; Node: PVirtualNode; Column: Integer;
  TextType: TVSTTextType; var CellText: WideString);
type
  PNodeData = ^TNodeData;
  TNodeData = record
    Location: IInterface;
    GraphData: IInterface;
    Used: Boolean;
    OpenIndex, ClosedIndex: Integer;
  end;
var
  P: PVirtualNode;
  Data: PNodeData;
  Obj: TObject;
begin
  FOrgPMGetTextEvent(Sender, Node, Column, TextType, CellText);
  if FPrjMgrTree.Selected[Node] and (FPrjMgrTree.GetNodeLevel(Node) > 1) then
  begin
    if FPrjMgrTree.GetNextSelected(FPrjMgrTree.GetFirstSelected) = nil then // only one node is selected
    begin
      { It must be a file node }
      Data := FPrjMgrTree.GetNodeData(Node);
      {$IF CompilerVersion >= 21.0} // Delphi 2010+
      Obj := Data.Location as TObject;
      {$ELSE}
      Obj := DelphiInterfaceToObject(Data.Location);
      {$IFEND}
      if (Obj = nil) or FPrjMgrTree.IsEditing or
         not InheritsFromClassName(Obj, 'TStdFileContainer') or
         InheritsFromClassName(Obj, 'TStdDirectoryContainer') then
        Exit;
      { Do not show the module's project if there is only one project in the project group }
      if ((BorlandIDEServices as IOTAModuleServices).MainProjectGroup <> nil) and
         ((BorlandIDEServices as IOTAModuleServices).MainProjectGroup.ProjectCount <= 1) then
        Exit;

      { Find the project node }
      P := FPrjMgrTree.NodeParent[Node];
      while (P <> nil) and (FPrjMgrTree.GetNodeLevel(P) > 1) do
        P := FPrjMgrTree.NodeParent[P];

      { Append the project's name }
      CellText := CellText + '  (' + FPrjMgrTree.Text[P, 0] + ')';
    end;
  end;
end;

{$ELSE}
procedure TDSUFeaturesConfig.SetShowFileProjectInPrjMgr(const Value: Boolean);
begin
  FShowFileProjectInPrjMgr := Value;
end;
{$IFEND}

{$IF CompilerVersion >= 21.0}
procedure TDSUFeaturesConfig.SetShowFileProjectInPrjMgr(const Value: Boolean);
var
  ProjectManagerForm: TCustomForm;
  TreeCtrl: TCustomControl;
begin
  if Value <> FShowFileProjectInPrjMgr then
  begin
    { Find the tree and initialize the tree handler }
    if FPrjMgrTree = nil then
    begin
      ProjectManagerForm := FindForm('ProjectManagerForm', '');
      if ProjectManagerForm <> nil then
      begin
        TreeCtrl := ProjectManagerForm.FindComponent('ProjectTree2') as TCustomControl;
        if TreeCtrl <> nil then
        begin
          FPrjMgrTree := TIDEVirtualTreeHandler.Create(TreeCtrl);
          FOrgPMGetTextEvent := FPrjMgrTree.OnGetText;
        end;
      end;
    end;


    if (FPrjMgrTree <> nil) and FShowFileProjectInPrjMgr then
      FPrjMgrTree.OnGetText := FOrgPMGetTextEvent;

    FShowFileProjectInPrjMgr := Value;

    if (FPrjMgrTree <> nil) and FShowFileProjectInPrjMgr then
      FPrjMgrTree.OnGetText := PMGetText;

    if FPrjMgrTree <> nil then
      FPrjMgrTree.Invalidate;
  end;
end;
{$IFEND}

procedure TDSUFeaturesConfig.SetStructureViewSearchHotKey(const Value: TShortCut);
begin
  if Value <> FStructureViewSearchHotKey then
  begin
    FStructureViewSearchHotKey := Value;
    if StructureViewSearch <> nil then
      StructureViewSearch.SetHotkey(FStructureViewSearchHotKey);
  end;
end;

procedure TDSUFeaturesConfig.SetEditorDblClickAction(Value: TEditorDblClickAction);
begin
  if Value <> FEditorDblClickAction then
  begin
    if Value = ecaNone then
    begin
      UndoEditorZoom;
      CodeRestore(HookDesktopLoadRuntimeDesktop);
    end;

    if FEditorDblClickAction = ecaNone then
      CodeRedirect(@OrgLoadRuntimeDesktop, @DesktopLoadRuntimeDesktop, HookDesktopLoadRuntimeDesktop);

    FEditorDblClickAction := Value;
    UpdateEditorDblClickAction;
  end;
end;

function GetStructureView: TCustomForm;
begin
  Result := TCustomForm(Application.FindComponent('StructureViewForm'));
end;

function TDSUFeaturesConfig.IsBackgroundParsing: Boolean;
begin
  try
    if FParseThread = nil then
    begin
      FParseThread := DbgStrictGetProcAddress(GetModuleHandle(coreide_bpl),
        {$IFNDEF CPUX64}'@Parserthread@ParseThread'{$ENDIF}
        {$IFDEF CPUX64}'_ZN12Parserthread11ParseThreadE'{$ENDIF});
      if FParseThread <> nil then
        FParseThread := TThread(Pointer(FParseThread)^);
    end;
    if FParseThread <> nil then
      {$IFDEF CPUX64}
      Result := PBoolean(PByte(Pointer(FParseThread)) + TThread.InstanceSize + $34)^
      {$ELSE}
      Result := PBoolean(DWORD_PTR(FParseThread) + DWORD(TThread.InstanceSize) + $28)^
      {$ENDIF}
    else
      Result := False;
  except
    FTimerStructureView.Enabled := False;
    Result := False;
  end;
end;

procedure TDSUFeaturesConfig.StructureViewTimer(Sender: TObject);
var
  Index: Integer;
  S: string;
  StructView: TCustomForm;
begin
  StructView := GetStructureView;
  if (StructView <> nil) and StructView.Visible and
     (StructView.HandleAllocated and IsWindowVisible(StructView.Handle)) then
  begin
    S := StructView.Caption;
    Index := Pos('.', S);
    if Index > 0 then
      S := Copy(S, 1, Index - 1);
    if IsBackgroundParsing then
    begin
      FLastParsingDots := (FLastParsingDots + 1) mod 4;
      StructView.Caption := S + DupeString('.', FLastParsingDots);
    end
    else
    begin
      FLastParsingDots := 0;
      if Index > 0 then
        StructView.Caption := S;
    end;
  end;
end;

end.
