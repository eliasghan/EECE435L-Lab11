Name:           helloworld
Version:        1.0
Release:        1%{?dist}
Summary:        A simple Hello World application
License:        GPL
Source0:        %{name}-%{version}.tar.gz
BuildArch:      x86_64

%global debug_package %{nil}

%description
Prints "Hello, World from Elias_Ghanem!" to the console.

%prep
%setup -q

%build
gcc -o helloworld helloworld.c

%install
mkdir -p %{buildroot}/usr/local/bin
mkdir -p %{buildroot}/usr/share/doc/helloworld
cp -a helloworld %{buildroot}/usr/local/bin/
cp -a README.md %{buildroot}/usr/share/doc/helloworld/
cp -a user_guide.txt %{buildroot}/usr/share/doc/helloworld/
cp -a help.txt %{buildroot}/usr/share/doc/helloworld/
chmod 644 %{buildroot}/usr/share/doc/helloworld/*

%files
/usr/local/bin/helloworld
/usr/share/doc/helloworld/README.md
/usr/share/doc/helloworld/user_guide.txt
/usr/share/doc/helloworld/help.txt

%changelog
* Thu Dec 03 2026 Elias Ghanem <elias.s.ghnm@gmail.com> 1.0-1
- Initial package
