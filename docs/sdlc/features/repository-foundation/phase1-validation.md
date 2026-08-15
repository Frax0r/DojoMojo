# Repository Foundation Phase 1 Validation

## Metadata

- **Feature slug:** `repository-foundation`
- **Phase:** 1 — pin and bootstrap tools
- **Validated:** 2026-08-15
- **Outcome:** PASS
- **Branch:** `feature/repository-foundation`
- **Start commit:** `66073537bac0a6d09e0b8f641073fa68375481bf`

## Evidence

- `global.json` resolves .NET SDK `10.0.400` with no prerelease SDK.
- `scripts/bootstrap-godot.ps1` discovers the external editor without storing
  its personal path and reports
  `4.7.1.stable.mono.official.a13da4feb`.
- The bootstrap script parses without PowerShell syntax errors and pins the
  official archive URL plus SHA-256
  `764A089809FB1A6F745686CE9F6D3CA83ADCE8FB60FB9A4E2324B63BAAEBAA45`.
- `global.json` parses as JSON and `Directory.Build.props` parses as XML.
- Seven generated/local path controls are ignored: repository tools, local
  Godot configuration, Godot imports, Core build output, and test output.
- Five negative controls remain visible: the engineering standard, Godot
  project/scene/source-asset paths, and the Core project path.
- `.editorconfig`, `.gitattributes`, and `Directory.Build.props` establish LF,
  UTF-8, nullable, deterministic build, warnings-as-errors, and formatting
  defaults without hiding source.
- No `.exe`, `.zip`, `.dll`, `.pdb`, `.cs`, `.csproj`, `.sln`, `.slnx`, or
  `project.godot` file exists in the repository after Phase 1.
- `git diff --check` passes; nothing is staged.
- Decision validation passes with 14 records and zero `Exploring`.

## Limits

- The fallback download path was not executed because the verified external
  editor already exists. Its checksum control and failure paths are present;
  network use remains subject to explicit sandbox/user approval.
- Godot-generated metadata, restore/build, MSTest, and headless engine smoke
  validation belong to Phase 2.

## Disposition

**PASS.** Phase 1 is ready for the optional user-owned checkpoint commit.
Phase 2 must not start until the user either records that commit or explicitly
chooses to continue without it.
