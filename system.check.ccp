#include <iostream>
#include <windows.h> // خاصة بنظام ويندوز للوصول للعتاد
#include <iomanip>

using namespace std;

void checkMemory() {
    MEMORYSTATUSEX memInfo;
    memInfo.dwLength = sizeof(MEMORYSTATUSEX);
    GlobalMemoryStatusEx(&memInfo);

    // حساب الذاكرة الكلية والمستخدمة بالـ GB
    long long totalPhysMem = memInfo.ullTotalPhys / (1024 * 1024 * 1024);
    int memUsage = memInfo.dwMemoryLoad;

    cout << "--- Memory Diagnosis ---" << endl;
    cout << "Total RAM:     " << totalPhysMem << " GB" << endl;
    cout << "Memory Usage:  " << memUsage << "%" << endl;
}

void checkSystemInfo() {
    SYSTEM_INFO sysInfo;
    GetSystemInfo(&sysInfo);

    cout << "\n--- Processor Info ---" << endl;
    cout << "Number of Cores: " << sysInfo.dwNumberOfProcessors << endl;
    cout << "Architecture:    ";
    
    if(sysInfo.wProcessorArchitecture == 9) cout << "x64 (64-bit)" << endl;
    else cout << "x86 (32-bit)" << endl;
}

int main() {
    cout << "========================================" << endl;
    cout << "   IT-Systemelektroniker Diagnosis Tool " << endl;
    cout << "========================================" << endl;

    checkMemory();
    checkSystemInfo();

    cout << "========================================" << endl;
    cout << "Diagnosis Complete." << endl;
    
    system("pause"); // لإبقاء النافذة مفتوحة
    return 0;
}