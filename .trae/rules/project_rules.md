# Project Rules

## 项目类型

### 项目类型
- **项目类型**: 交叉编译
- **交叉编译器**: arm-none-eabi-gcc
- **目标处理器架构**: ARM Cortex-M4
- **目标处理器型号**: GD32C113CBT6

### 项目特性
- 嵌入式系统开发
- 实时性要求高
- 资源受限环境
- 裸机或RTOS环境
- 使用C语言编写
- 使用CMSIS-RTOS V2版本接口

## 编码规范

### 设计原则
- **避免过度设计**: 保持设计简洁，避免不必要的复杂性和抽象层次
- **优先使用早返回(early return)模式**: 减少嵌套层次，提高代码可读性
- **禁止使用动态内存分配**: 避免使用malloc/free等动态内存分配函数，防止内存碎片和泄漏
- **遵循SOLID设计原则**: 
  - 单一职责原则 (Single Responsibility Principle)
  - 开闭原则 (Open/Closed Principle)
  - 里氏替换原则 (Liskov Substitution Principle)
  - 接口隔离原则 (Interface Segregation Principle)
  - 依赖倒置原则 (Dependency Inversion Principle)

### 代码质量要求
- **保持代码简洁高效**: 编写清晰、简洁的代码，避免冗余和不必要的复杂性
- **确保代码可维护性和可读性**: 使用有意义的变量名、函数名，添加必要的注释，保持一致的代码风格

### 嵌入式特定规范
- 优先使用栈分配而非堆分配
- 避免递归调用，防止栈溢出
- 合理使用中断和临界区
- 注意内存对齐和数据结构优化
- 考虑功耗优化和实时性要求

