# Bank Management System

A Windows console application that simulates banking operations with C++ classes, role-based permissions, and file-based storage.

## Features

- Create, search, update, and list client accounts.
- Deposit, withdraw, and transfer funds. Review balances and transfer history.
- Manage application users and assign permissions for individual menus.
- Review successful logins by timestamp, username, and permission level.
- List currencies, update sample rates, and calculate conversions.

## Build

Use Windows and open the **Developer PowerShell for Visual Studio** with the Desktop development with C++ workload installed. From the repository root, run:

```powershell
.\build.ps1
```

A Windows LLVM-MinGW compiler also works. Pass the path to its `clang++.exe`:

```powershell
.\build.ps1 -Compiler 'C:\tools\llvm-mingw\bin\clang++.exe'
```

Both commands build `build\BankManagementSystem.exe`.

## Run with sample data

From the repository root, create a fresh working directory and copy in the example files. The program reads and writes data relative to its current working directory.

```powershell
New-Item -ItemType Directory run
Copy-Item .\examples\*.txt .\run\
Push-Location .\run
try {
    & ..\build\BankManagementSystem.exe
} finally {
    Pop-Location
}
```

Sign in with username **demo** and password **demo-only**. The sample records are fictional and the example exchange rates are fixed. On later runs, launch from `run\` to keep the changes you made. The application writes login and transfer logs as those actions occur.

This project is a learning simulation. Use fictional data only. Amounts use floating-point arithmetic and the user store uses reversible password encoding.

## Project layout

| Path | Contents |
| --- | --- |
| `src/main.cpp` | Application entry point |
| `src/bank/` | Clients, users, transactions, and currencies |
| `src/core/` | Date, string, input, and shared helpers |
| `src/screens/` | Menus and console screens |
| `examples/` | Sample users, accounts, and exchange rates |
| `build.ps1` | Windows build command |
