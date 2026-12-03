# EECE 435L - Lab 11: Configuration and Deployment Tools

**Elias Ghanem**

A "Hello, World from Elias_Ghanem!" application packaged as:

| Package | File | Tool |
|---------|------|------|
| MSI (Windows) | `helloworld_elias_ghanem.msi` | WiX Toolset v3 |
| DEB (Debian/Ubuntu) | `helloworld_elias_ghanem.deb` | `dpkg-deb` |
| RPM (RedHat/Fedora, optional part) | `helloworld_elias_ghanem.rpm` | `rpmbuild` |

## Repository layout

```
src/helloworld.c        C source used for the Linux packages
src/helloworld.cpp      C++ source used for the Windows executable
docs/README.md          README installed with every package
docs/help.txt           Help file installed with every package
docs/user_guide.txt     User guide installed with every package
windows/helloworld.wxs  WiX source describing the MSI
windows/build_msi.ps1   Builds helloworld.exe and the MSI
linux/control           Debian control file (package metadata)
linux/build_deb.sh      Builds the .deb package
linux/helloworld.spec   RPM SPEC file
linux/build_rpm.sh      Builds the .rpm package
source.zip              Zip of the source code
```

## Compiling and running the application

### Windows

```powershell
g++ -O2 -static -o helloworld.exe src\helloworld.cpp
.\helloworld.exe
```

### Linux

```bash
gcc -o helloworld src/helloworld.c
./helloworld
```

Output:

```
Hello, World from Elias_Ghanem!
```

## Building the MSI package (Windows)

Requirements: MinGW `g++` and the WiX Toolset v3 (`candle.exe`, `light.exe`).

```powershell
.\windows\build_msi.ps1 -WixDir "C:\Program Files (x86)\WiX Toolset v3.14\bin"
```

Install, run and uninstall:

```powershell
msiexec /i helloworld_elias_ghanem.msi /qb
& "C:\Program Files\HelloWorld_Elias_Ghanem\helloworld.exe"
msiexec /x helloworld_elias_ghanem.msi /qb
```

The application then appears in **Settings > Apps > Installed apps** (Add/Remove Programs) as
"Hello World Elias Ghanem".

### MSI structure

- **Directories**: `INSTALLFOLDER` = `C:\Program Files\HelloWorld_Elias_Ghanem`, `DOCSFOLDER` =
  its `docs` subfolder, and a Start Menu folder `Hello World Elias Ghanem`.
- **Components**: the smallest installable unit; each one owns a key path (a file or registry value)
  and has a GUID. Here: `MainExecutable`, `ReadmeFile`, `HelpFile`, `UserGuideFile` and
  `StartMenuShortcuts`.
- **Features**: user-visible groups of components. `MainFeature` holds the executable and shortcuts,
  `DocsFeature` holds the README, help file and user guide.
- **Product/Package**: metadata (name, version, manufacturer, upgrade code) shown in Add/Remove
  Programs and in the MSI summary information.

## Building the DEB package (Debian/Ubuntu or WSL)

```bash
sudo apt install gcc dpkg-dev
bash linux/build_deb.sh
```

The script compiles the binary, builds this tree and runs `dpkg-deb --build`:

```
myapp/
├── DEBIAN/control
└── usr/
    ├── local/bin/helloworld
    └── share/doc/helloworld/{README.md, help.txt, user_guide.txt}
```

Install, verify and run:

```bash
sudo dpkg -i helloworld_elias_ghanem.deb
dpkg -l | grep helloworld
helloworld
sudo dpkg -r helloworld
```

### DEB structure

A `.deb` is an `ar` archive containing `debian-binary` (format version), `control.tar` (the
`DEBIAN/` directory with the `control` file and optional maintainer scripts) and `data.tar` (the
files installed relative to `/`). The `control` file (see `linux/control`) declares the package
name, version, section, priority, architecture, maintainer and description that `dpkg` and `apt`
use to install, upgrade and remove the package.

## Building the RPM package (optional part)

```bash
sudo dnf install gcc rpm-build
bash linux/build_rpm.sh
sudo rpm -i helloworld_elias_ghanem.rpm
helloworld
```

### SPEC file

`linux/helloworld.spec` defines the package metadata (`Name`, `Version`, `Release`, `Summary`,
`License`), the source tarball, the `%prep` step (unpack), the `%build` step (compile with `gcc`),
the `%install` step (copy files into the build root), the `%files` list (the paths owned by the
package) and the `%changelog`.

## Screenshots

### MSI package creation (WiX Toolset)
![MSI build](screenshots/01_msi_build_wix.png)

### MSI metadata
![MSI properties and features](screenshots/02_msi_metadata_properties.png)
![MSI components, directories and files](screenshots/03_msi_metadata_components_files.png)

### MSI installation and running the application
![MSI install and run](screenshots/04_msi_install_and_run.png)

### Installed in Control Panel (Programs and Features)
![Programs and Features](screenshots/05_msi_programs_and_features.png)

### DEB package creation (`dpkg -b`) and metadata
![DEB build](screenshots/06_deb_build_dpkg_b.png)

### DEB installation, `dpkg -l`, `apt list --installed` and running the application
![DEB install and run](screenshots/07_deb_install_dpkg_l_run.png)
