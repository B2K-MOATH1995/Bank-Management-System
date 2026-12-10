# Bank Management System

A Windows C++ console application that simulates banking operations with role-based permissions and file-based storage.

## Features

- Create, search, update, and list client accounts.
- Deposit, withdraw, and transfer funds. Review balances and transfer history.
- Manage application users and assign permissions for individual menus.
- Review successful logins by timestamp, username, and permission level.
- List currencies, update sample rates, and calculate conversions.

## Build and run in Visual Studio

1. Install the **Desktop development with C++** workload with the **MSVC v143** x64 toolset and a Windows SDK.
2. Open `Bank-Management-System.sln` from the repository root.
3. Choose **Debug | x64** and press **Ctrl+F5** to build and run.

Sign in with username **demo** and password **demo-only**. The build copies the fictional sample data to the build output directory on first use. Later builds preserve the data already there.

## Build from PowerShell

From the repository root, run the following in Developer PowerShell for Visual Studio:

```powershell
.\Bank-Management-System\build.ps1
```

To build with a Windows LLVM-MinGW toolchain, pass its `clang++.exe`:

```powershell
.\Bank-Management-System\build.ps1 -Compiler 'C:\tools\llvm-mingw\bin\clang++.exe'
```

Run the application from its build output directory so it can find the data files:

```powershell
Push-Location .\Bank-Management-System\build
try {
    & .\BankManagementSystem.exe
} finally {
    Pop-Location
}
```

## Repository layout

```text
Bank-Management-System/
├── Bank-Management-System.sln
├── Bank-Management-System/
│   ├── Bank-Management-System.vcxproj
│   ├── main.cpp
│   ├── *.h
│   ├── Clients.txt
│   ├── Currencies.txt
│   ├── Users.txt
│   └── build.ps1
├── .gitattributes
├── .gitignore
└── README.md
```

The sample exchange rates are fixed. Use fictional data only. Amounts use floating-point arithmetic and the user store uses reversible password encoding.
