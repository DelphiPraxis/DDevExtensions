unit RemovePixelsPerInchProperty;

// * Copyright: ©2021 Fred Schetterer

{$I ..\DelphiExtension.inc}

interface

{$IFDEF COMPILER28_UP}

uses
  SysUtils, Classes, Forms, Controls, IDEHooks, Hooking;

procedure SetRemovePixelsPerInchPropertyActive(Active: Boolean);

{$ENDIF COMPILER28_UP}

implementation

{$IFDEF COMPILER28_UP}

uses
//  CodeSiteLogging,
  IDEUtils;

var
  HookTControl_DefineProperties: TRedirectCode;

type
  /// <summary>
  ///   Access to Private Parts
  /// </summary>
  TDataModuleHelper = class helper for TDataModule
    procedure DefineProperties2(Filer: TFiler);
  end;

type
  TOpenDataModule = class(TDataModule);
  TOpenComponent = class(TComponent);
  TDefinePropertiesProc = procedure(Filer: TFiler) of object;

var
  IsActive: Boolean;

procedure SetRemovePixelsPerInchPropertyActive(Active: Boolean);
begin
  if Active <> IsActive then
  begin
    IsActive := Active;
    if Active then
      CodeRedirect(@TOpenDataModule.DefineProperties, @TDataModule.DefineProperties2, HookTControl_DefineProperties)
    else
      UnhookFunction(HookTControl_DefineProperties);
  end;
end;

procedure TDataModuleHelper.DefineProperties2(Filer: TFiler);
var
  Ancestor: TDataModule;
  InheritedDefineProperties: TDefinePropertiesProc;

  function DoWriteWidth: Boolean;
  begin
    Result := True;
    if Ancestor <> nil then
      Result := DesignSize.X <> Ancestor.DesignSize.X;
  end;

  function DoWriteHorizontalOffset: Boolean;
  begin
    if Ancestor <> nil then
      Result := DesignOffset.X <> Ancestor.DesignOffset.X else
      Result := DesignOffset.X <> 0;
  end;

  function DoWriteVerticalOffset: Boolean;
  begin
    if Ancestor <> nil then
      Result := DesignOffset.Y <> Ancestor.DesignOffset.Y else
      Result := DesignOffset.Y <> 0;
  end;

  function DoWriteHeight: Boolean;
  begin
    Result := True;
    if Ancestor <> nil then Result := DesignSize.Y <> Ancestor.DesignSize.Y;
  end;

begin
{$If Declared(TCodeSiteLogger)}
  CodeSite.Send('DefineProperties');
{$IfEnd}

  // TComponent reads and writes Left and Top. "inherited" would call the replaced method again
  TMethod(InheritedDefineProperties).Code := @TOpenComponent.DefineProperties;
  TMethod(InheritedDefineProperties).Data := Self;
  InheritedDefineProperties(Filer);

  Ancestor := TDataModule(Filer.Ancestor);
  with self do begin // access to private parts
    Filer.DefineProperty('Height', ReadHeight, WriteHeight, DoWriteHeight);
    Filer.DefineProperty('HorizontalOffset', ReadHorizontalOffset,
      WriteHorizontalOffset, DoWriteHorizontalOffset);
    Filer.DefineProperty('VerticalOffset', ReadVerticalOffset,
      WriteVerticalOffset, DoWriteVerticalOffset);
    Filer.DefineProperty('Width', ReadWidth, WriteWidth, DoWriteWidth);
    Filer.DefineProperty('OldCreateOrder', IgnoreIdent, nil, False);
    // We need to read if it exists else it Errors, but never write it..
    Filer.DefineProperty('PixelsPerInch', ReadPixelsPerInch, WritePixelsPerInch, (csReading in ComponentState));
  end;

{$IF CompilerVersion > 37}
  Check if anything changed in System.Classes.TDataModule.DefineProperties
{$IFEND}
end;

{$ENDIF COMPILER28_UP}

end.
