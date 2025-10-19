set(CMAKE_SYSTEM_NAME               Generic)
set(CMAKE_SYSTEM_PROCESSOR          arm)

# Target MCU: GD32C113CBT6 (ARM Cortex-M4)
set(CMAKE_C_COMPILER_ID GNU)
set(CMAKE_CXX_COMPILER_ID GNU)

# ARM GCC toolchain configuration
# Automatically detect ARM GCC toolchain path
find_program(ARM_GCC_COMPILER arm-none-eabi-gcc)
if(NOT ARM_GCC_COMPILER)
    message(FATAL_ERROR "arm-none-eabi-gcc not found! Please install ARM GCC toolchain and add it to PATH.")
endif()

# Extract toolchain prefix from the found compiler path
get_filename_component(ARM_TOOLCHAIN_BIN_DIR ${ARM_GCC_COMPILER} DIRECTORY)
get_filename_component(ARM_TOOLCHAIN_ROOT_DIR ${ARM_TOOLCHAIN_BIN_DIR} DIRECTORY)
set(TOOLCHAIN_PREFIX                arm-none-eabi-)

# Automatically detect system include paths
execute_process(
    COMMAND ${ARM_GCC_COMPILER} -mcpu=cortex-m4 -mthumb -E -v -x c /dev/null
    OUTPUT_VARIABLE GCC_OUTPUT
    ERROR_VARIABLE GCC_ERROR
    OUTPUT_STRIP_TRAILING_WHITESPACE
    ERROR_STRIP_TRAILING_WHITESPACE
)

# Parse include paths from GCC output
string(REGEX MATCH "#include <...> search starts here:(.*)End of search list\\." INCLUDE_PATHS_MATCH "${GCC_ERROR}")
if(INCLUDE_PATHS_MATCH)
    string(REGEX REPLACE "#include <...> search starts here:" "" INCLUDE_PATHS "${CMAKE_MATCH_1}")
    string(REGEX REPLACE "End of search list\\." "" INCLUDE_PATHS "${INCLUDE_PATHS}")
    string(REGEX REPLACE "\n" ";" INCLUDE_PATHS "${INCLUDE_PATHS}")
    
    # Clean up paths and add to system include directories
    foreach(INCLUDE_PATH ${INCLUDE_PATHS})
        string(STRIP "${INCLUDE_PATH}" INCLUDE_PATH)
        if(INCLUDE_PATH AND EXISTS "${INCLUDE_PATH}")
            list(APPEND CMAKE_C_STANDARD_INCLUDE_DIRECTORIES "${INCLUDE_PATH}")
            list(APPEND CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES "${INCLUDE_PATH}")
        endif()
    endforeach()
endif()

set(CMAKE_C_COMPILER                ${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_ASM_COMPILER              ${CMAKE_C_COMPILER})
set(CMAKE_CXX_COMPILER              ${TOOLCHAIN_PREFIX}g++)
set(CMAKE_LINKER                    ${TOOLCHAIN_PREFIX}g++)
set(CMAKE_OBJCOPY                   ${TOOLCHAIN_PREFIX}objcopy)
set(CMAKE_SIZE                      ${TOOLCHAIN_PREFIX}size)

set(CMAKE_EXECUTABLE_SUFFIX_ASM     ".elf")
set(CMAKE_EXECUTABLE_SUFFIX_C       ".elf")
set(CMAKE_EXECUTABLE_SUFFIX_CXX     ".elf")

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# MCU specific flags for GD32C113CBT6 (ARM Cortex-M4)
set(TARGET_FLAGS "-mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard ")

set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} ${TARGET_FLAGS}")
set(CMAKE_ASM_FLAGS "${CMAKE_C_FLAGS} -x assembler-with-cpp -MMD -MP")
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wall -fdata-sections -ffunction-sections")

set(CMAKE_C_FLAGS_DEBUG "-O0 -g3")
set(CMAKE_C_FLAGS_RELEASE "-Os -g0")
set(CMAKE_CXX_FLAGS_DEBUG "-O0 -g3")
set(CMAKE_CXX_FLAGS_RELEASE "-Os -g0")

set(CMAKE_CXX_FLAGS "${CMAKE_C_FLAGS} -fno-rtti -fno-exceptions -fno-threadsafe-statics")

set(CMAKE_EXE_LINKER_FLAGS "${TARGET_FLAGS}")
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -T \"${CMAKE_SOURCE_DIR}/GD32C113XX_FLASH.ld\"")
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} --specs=nano.specs")
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,-Map=${CMAKE_PROJECT_NAME}.map -Wl,--gc-sections")
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,--print-memory-usage")
set(TOOLCHAIN_LINK_LIBRARIES "m")
