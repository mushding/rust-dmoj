# DMOJ Problem 建立完整指南

這份文檔提供建立 DMOJ problem 的完整端到端流程，包含檔案結構、資料庫設定和常見問題解決方案。

## 📁 Problem 檔案結構

每個 problem 都需要以下檔案結構：

```
problems/
├── judge.yml                    # Judge 總配置
├── <problem_code>/             # Problem 目錄
│   ├── init.yml               # Problem 配置檔案 ⭐
│   ├── <problem_code>.zip     # 測試案例壓縮檔 ⭐
│   ├── <problem_code>.1.in    # 測試案例輸入
│   ├── <problem_code>.1.out   # 測試案例輸出
│   ├── <problem_code>.2.in    # 更多測試案例...
│   └── ...
```

### init.yml 範例

```yaml
archive: helloworld.zip
test_cases:
- in: helloworld.1.in
  out: helloworld.1.out
  points: 10
- in: helloworld.2.in
  out: helloworld.2.out
  points: 10
- in: helloworld.3.in
  out: helloworld.3.out
  points: 10
```

## 🛠️ 建立 Problem 的完整步驟

### 步驟 1：建立測試案例檔案

```bash
# 1. 建立 problem 目錄
mkdir problems/<problem_code>

# 2. 建立測試案例
echo "" > problems/<problem_code>/<problem_code>.1.in
echo "Hello, World!" > problems/<problem_code>/<problem_code>.1.out
# 重複建立更多測試案例...

# 3. 建立 zip 壓縮檔
cd problems/<problem_code>
zip <problem_code>.zip *.in *.out
```

### 步驟 2：建立 init.yml

建立 `problems/<problem_code>/init.yml`：
- 指定 archive 檔案名稱
- 列出所有測試案例及其分數
- 可選：設定 time_limit、memory_limit、checker 等

### 步驟 3：使用虛擬環境執行 Django 命令

⚠️ **重要**：必須使用 DMOJ 的虛擬環境！

#### 基本命令

```bash
# 基本建立 problem（使用預設設定）
cd site
/home/ubuntu/dmojsite/bin/python manage.py create_problem \
    <problem_code> \
    "<Problem Title>" \
    "<Problem Description>" \
    "<Problem Type>" \
    "<Problem Group>"
```

#### 進階命令（包含所有選項）

```bash
# 完整設定的 problem 建立
cd site
/home/ubuntu/dmojsite/bin/python manage.py create_problem \
    <problem_code> \
    "<Problem Title>" \
    "<Problem Description>" \
    "<Problem Type>" \
    "<Problem Group>" \
    --author admin \
    --public \
    --languages RUST 
```

#### 命令參數說明

- `--author <username>`：指定 problem 作者（預設：admin）
- `--public`：設定為公開可見（預設：已啟用）
- `--languages <lang1> <lang2> ...`：允許的程式語言（限定：RUST）

#### 可用的設定值

**可用的 Authors**：
- `admin` (superuser)
- `ubuntu` (superuser)

**可用的 Languages**：
- `RUST` (Rust)
- `C`, `C11`, `CLANG` (C 系列)
- `CPP03`, `CPP11`, `CPP14`, `CPP17`, `CPP20`, `CLANGX` (C++ 系列)
- `PY2`, `PY3`, `PYPY`, `PYPY3` (Python 系列)
- `JAVA`, `JAVA8` (Java)
- `GO`, `HASK`, `SCALA`, `KOTLIN` 等

### 步驟 4：查看可用的 Problem Types 和 Groups

```bash
cd site
/home/ubuntu/dmojsite/bin/python manage.py shell -c "
from judge.models import ProblemGroup, ProblemType
print('Available ProblemGroups:')
[print(f'  {g.name}') for g in ProblemGroup.objects.all()]
print('Available ProblemTypes:')
[print(f'  {t.name}') for t in ProblemType.objects.all()]
"
```

## 📋 實際範例：Hello World Problem

### 建立檔案

```bash
# 1. 建立目錄和測試案例
mkdir problems/helloworld
echo "" > problems/helloworld/helloworld.1.in
echo "Hello, World!" > problems/helloworld/helloworld.1.out
echo "" > problems/helloworld/helloworld.2.in
echo "Hello, World!" > problems/helloworld/helloworld.2.out
echo "" > problems/helloworld/helloworld.3.in
echo "Hello, World!" > problems/helloworld/helloworld.3.out

# 2. 建立壓縮檔
cd problems/helloworld
zip helloworld.zip *.in *.out
cd ../..
```

### init.yml 內容

```yaml
archive: helloworld.zip
test_cases:
- in: helloworld.1.in
  out: helloworld.1.out
  points: 10
- in: helloworld.2.in
  out: helloworld.2.out
  points: 10
- in: helloworld.3.in
  out: helloworld.3.out
  points: 10
```

### 建立資料庫記錄

#### 基本版本
```bash
cd site
/home/ubuntu/dmojsite/bin/python manage.py create_problem \
    helloworld \
    "Hello World" \
    "A simple Hello World problem. Just output Hello, World! without any input." \
    "Simple Math" \
    "Uncategorized"
```

#### 進階版本（推薦）
```bash
cd site
/home/ubuntu/dmojsite/bin/python manage.py create_problem \
    helloworld \
    "Hello World" \
    "A simple Hello World problem. Just output Hello, World! without any input." \
    "Simple Math" \
    "Uncategorized" \
    --author admin \
    --public \
    --languages RUST C CPP17 PY3
```

**輸出範例**：
```
Successfully created problem "helloworld" - "Hello World"
  Author: admin
  Public: True
  Published: 2025-08-31 15:18:42.071614+00:00
  Languages: RUST, C, CPP17, PY3
```

## 🔧 常見問題和解決方案

### 問題 1：`create_problem` 命令錯誤

**錯誤**：`TypeError: Direct assignment to the forward side of a many-to-many set is prohibited`

**解決方案**：修改 `site/judge/management/commands/create_problem.py`：

```python
def handle(self, *args, **options):
    problem = Problem()
    problem.code = options['code']
    problem.name = options['name']
    problem.description = options['body']
    problem.group = ProblemGroup.objects.get(name=options['group'])
    problem.time_limit = 2.0  # 必填：預設 2 秒
    problem.memory_limit = 65536  # 必填：預設 64MB
    problem.points = 30  # 必填：預設 30 分
    problem.save()
    problem.types.set([ProblemType.objects.get(name=options['type'])])  # 使用 .set()
```

### 問題 2：`Column cannot be null` 錯誤

**必要欄位**：Problem 模型需要以下必填欄位：
- `time_limit`：浮點數，單位為秒
- `memory_limit`：整數，單位為 KB
- `points`：浮點數，problem 總分

### 問題 3：虛擬環境問題

**錯誤**：`python: command not found` 或 `source: not found`

**解決方案**：
```bash
# 直接使用虛擬環境中的 python
/home/ubuntu/dmojsite/bin/python manage.py <command>

# 或使用 bash
bash -c "source dmojsite/bin/activate && python manage.py <command>"
```

## 🔄 Problem 更新和同步

### 自動同步機制

- **Judge 端**：會自動偵測 `init.yml` 檔案變更並更新快取
- **不需要手動 reload**：檔案系統的變更會被自動偵測
- **Supervisor reload**：只有在修改 judge 配置或 site 設定時才需要

### 驗證 Problem 是否建立成功

```bash
cd site
/home/ubuntu/dmojsite/bin/python manage.py shell -c "
from judge.models import Problem
p = Problem.objects.get(code='<problem_code>')
print(f'Problem: {p.code} - {p.name}')
print(f'Author: {p.authors.first().user.username}')
print(f'Public: {p.is_public}')
print(f'Published: {p.date}')
print(f'Languages: {[lang.key for lang in p.allowed_languages.all()]}')
print(f'Points: {p.points}, Time: {p.time_limit}s, Memory: {p.memory_limit}KB')
"
```

## 📝 快速建立命令模板

```bash
#!/bin/bash
# Quick problem creation script

PROBLEM_CODE="your_problem_code"
PROBLEM_NAME="Your Problem Name"
PROBLEM_DESC="Your problem description"

# 1. Create directory and files
mkdir -p "problems/${PROBLEM_CODE}"
cd "problems/${PROBLEM_CODE}"

# 2. Create test cases (customize as needed)
echo "input1" > "${PROBLEM_CODE}.1.in"
echo "output1" > "${PROBLEM_CODE}.1.out"

# 3. Create zip
zip "${PROBLEM_CODE}.zip" *.in *.out

# 4. Create init.yml (customize test cases)
cat > init.yml << EOF
archive: ${PROBLEM_CODE}.zip
test_cases:
- in: ${PROBLEM_CODE}.1.in
  out: ${PROBLEM_CODE}.1.out
  points: 30
EOF

# 5. Create database record (advanced version)
cd ../../site
/home/ubuntu/dmojsite/bin/python manage.py create_problem \
    "${PROBLEM_CODE}" \
    "${PROBLEM_NAME}" \
    "${PROBLEM_DESC}" \
    "Simple Math" \
    "Uncategorized" \
    --author admin \
    --public \
    --languages RUST C CPP17 PY3

echo "Problem ${PROBLEM_CODE} created successfully!"
```

## 🏷️ Problem 設定選項

### init.yml 進階選項

```yaml
archive: problem.zip
generator: generator.py          # 可選：測試案例生成器
test_cases:
- in: problem.1.in
  out: problem.1.out
  points: 10
  checker: custom_checker        # 可選：自定義檢查器
pretest_test_cases:             # 可選：預測試案例
- in: pretest.1.in
  out: pretest.1.out
  points: 0
output_limit_length: 1024       # 可選：輸出長度限制
hints:                          # 可選：提示
- unicode
- nobigmath
```

### 資料庫 Problem 欄位

- `code`：Problem 唯一識別碼
- `name`：Problem 標題
- `description`：Problem 敘述（支援 Markdown）
- `points`：總分
- `time_limit`：時間限制（秒）
- `memory_limit`：記憶體限制（KB）
- `group`：Problem 分組
- `types`：Problem 類型（多對多關係）
- `authors`：Problem 作者（多對多關係）
- `is_public`：是否公開可見（預設：True）
- `date`：發布日期（預設：當前時間）
- `allowed_languages`：允許的程式語言（多對多關係）

## 📖 Problem 描述撰寫最佳實踐

### 必要欄位

根據 DMOJ 的標準格式，一個完整的 problem 描述應包含：

#### 1. **Problem Title**
- 簡潔明確的標題
- 例如：`Add Two Numbers`, `Brute Force Practice 1 — Easy Version`

#### 2. **Problem Statement**
- 清楚描述問題要求
- 包含背景故事（如果有的話）
- 說明問題的目標

#### 3. **Input Specification** ⭐ 必填
- 詳細說明輸入格式
- 包含數據範圍和限制
- 例如：`The first line will contain the integer N (1 ≤ N ≤ 1000)`

#### 4. **Output Specification** ⭐ 必填
- 明確說明輸出格式
- 包含輸出要求和格式

#### 5. **Sample Input/Output** ⭐ 必填
- **多組示例**：提供多組測試案例（推薦 2-3 組）
- **編號格式**：使用 `Sample Input 1`, `Sample Output 1` 等
- **不要透露答案**：避免在解釋中直接給出計算過程
- 使用代碼塊格式：
  ```
  ## Sample Input 1
  \`\`\`
  5 3
  \`\`\`

  ## Sample Output 1
  \`\`\`
  2
  \`\`\`

  ## Sample Input 2
  \`\`\`
  10 7
  \`\`\`

  ## Sample Output 2
  \`\`\`
  3
  \`\`\`
  ```

#### 6. **Sample Explanation**（推薦）
- 解釋示例的邏輯
- 幫助理解問題

### 可選欄位

#### 7. **Constraints**
- 詳細的數據範圍
- 時間和空間限制說明

#### 8. **Language Restrictions**（如適用）
- 如果限制特定語言

#### 9. **Input Reading Hints**（強烈推薦）
- **Rust 初學者指導**：提供如何讀取輸入的說明
- **避免直接答案**：不要在提示中透露解題邏輯
- 範例：
  ```markdown
  ## Input Reading Hints
  
  For Rust beginners, here's how to read input:
  
  1. Read a line from standard input
  2. Split the line by whitespace
  3. Parse each part as an integer
  ```

#### 10. **Solution Template**（推薦）
- 提供代碼框架，但**不包含解題邏輯**
- 只提供輸入讀取和輸出格式
- 讓學生填入核心邏輯

#### 11. **Mathematical Notation**
- 使用 LaTeX 格式：`$-1000 \leq A, B \leq 1000$`
- 或使用 Unicode 符號：`(-1000 ≤ A, B ≤ 1000)`

#### 12. **Constraints Section**（可選）
- 詳細的數據範圍
- 時間和空間限制說明

#### 13. **Hints**（可選）
- 解題提示（不透露答案）
- 演算法建議

### 完整 Problem 描述範例

```markdown
# Subtract Two Numbers

Given two integers A and B, output their difference A - B.

This problem is designed for practicing basic arithmetic operations in Rust.

## Input Specification

The input consists of a single line containing two space-separated integers A and B ($-1000 \leq A, B \leq 1000$).

## Output Specification

Output a single integer representing the difference A - B.

## Sample Input 1
\`\`\`
5 3
\`\`\`

## Sample Output 1
\`\`\`
2
\`\`\`

## Sample Input 2
\`\`\`
10 7
\`\`\`

## Sample Output 2
\`\`\`
3
\`\`\`

## Sample Input 3
\`\`\`
-2 -8
\`\`\`

## Sample Output 3
\`\`\`
6
\`\`\`

## Input Reading Hints

For Rust beginners, here's how to read the input:

1. Read a line from standard input using \`stdin().read_line()\`
2. Split the line by whitespace using \`.split_whitespace()\`
3. Parse each part as an integer using \`.parse()\`
4. Store the results in variables for calculation

## Language Restriction

This problem only accepts solutions written in **Rust**.

## Rust Solution Template

\`\`\`rust
use std::io;

fn main() {
    // Read input from standard input
    let mut input = String::new();
    io::stdin().read_line(&mut input).unwrap();
    
    // Parse the input into two integers
    let nums: Vec<i32> = input
        .trim()
        .split_whitespace()
        .map(|s| s.parse().unwrap())
        .collect();
    
    let a = nums[0];
    let b = nums[1];
    
    // TODO: Calculate the result and print it
    // Your code here
}
\`\`\`

## Constraints

- $-1000 \leq A, B \leq 1000$
- Time limit: 2.0 seconds
- Memory limit: 64 MB
```

### 更新現有 Problem 描述

如果需要更新已建立的 problem 描述：

```bash
cd site
/home/ubuntu/dmojsite/bin/python manage.py shell -c "
from judge.models import Problem
p = Problem.objects.get(code='your_problem_code')
p.description = '''你的新描述內容'''
p.save()
print(f'Updated description for problem: {p.code}')
"
```

### Markdown 格式支援

DMOJ 支援的 Markdown 功能：
- **標題**：`#`, `##`, `###`
- **粗體**：`**text**`
- **斜體**：`*text*`
- **代碼塊**：`` ```language ```
- **行內代碼**：`` `code` ``
- **列表**：`-` 或 `1.`
- **數學公式**：`$latex$` 或 `$$latex$$`

---

**提示**：建議先從簡單的 Hello World 類型 problem 開始熟悉流程，再逐步建立更複雜的 problem。完整的 problem 描述是良好用戶體驗的關鍵！