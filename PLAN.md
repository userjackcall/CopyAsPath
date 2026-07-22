# 規劃紀錄：Win10 右鍵「複製路徑」工具

## 最終方案

改用 **SendTo（傳送到）** 方式，完全繞過登錄檔修改。

## 資料夾結構

```
CopyAsPath/
├── install.bat        # 安裝：複製 copy-path.bat 到 SendTo
├── uninstall.bat      # 卸載：從 SendTo 刪除
├── copy-path.bat      # 核心腳本：echo "%~1" | clip
├── README.md          # 中文說明
└── PLAN.md            # 規劃記錄
```

## 原理

Windows 的「傳送到」資料夾位於：
`%APPDATA%\Microsoft\Windows\SendTo\`

放入的 .bat 檔案會出現在右鍵選單中，選取的檔案路徑會作為參數傳入。

## 核心腳本 (copy-path.bat)

```bat
@echo off
if "%~1"=="" exit /b
echo "%~1"| clip
```

`%~1` 去除引號後取第一個檔案路徑，加上雙引號輸出到 `clip`。

## 安裝流程 (install.bat)

1. 詢問是否安裝（Y/N）
2. 檢查 `%SendTo%\複製路徑.bat` 是否已存在
3. 已存在 → 詢問是否覆蓋
4. 複製 `copy-path.bat` → `%SendTo%\複製路徑.bat`
5. 顯示安裝成功

## 卸載流程 (uninstall.bat)

1. 詢問是否移除（Y/N）
2. 檢查檔案是否存在
3. 存在 → 刪除，顯示「已成功移除」
4. 不存在 → 顯示「尚未安裝」

## 與 Registry 版本差異

| 項目 | Registry 版 | SendTo 版 |
|------|-------------|-----------|
| 安全性 | 有風險（動到登錄檔） | 完全安全 |
| 右鍵位置 | 直接顯示 3 個位置 | 在「傳送到」子選單 |
| 空白處右鍵 | 支援 | 不支援 |
| 安裝方式 | 寫入 registry | 複製檔案 |
| 卸載方式 | 刪除 registry | 刪除檔案 |
