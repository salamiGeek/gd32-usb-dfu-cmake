cmake_minimum_required(VERSION 3.22)
# Enable CMake support for ASM and C languages
enable_language(C ASM)
# GD32C113CBT6 generated symbols (macros)
set(MX_Defines_Syms 
	GD32C113
	GD32C11X_CL
    $<$<CONFIG:Debug>:DEBUG>
)

# GD32C113CBT6 generated include paths
# Core includes
set(CORE_INCLUDES ${CMAKE_CURRENT_SOURCE_DIR}/../../Core/Inc)

# USB Device includes
set(USB_DEVICE_INCLUDES ${CMAKE_CURRENT_SOURCE_DIR}/../../USB_DEVICE/dev_firmware_update/inc)

# GD32 Standard Peripheral Library includes
set(GD32_SPL_INCLUDES ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/GD32C11x_standard_peripheral/Include)

# GD32 USB Library includes
set(GD32_USB_INCLUDES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/driver/Include
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/device/class/dfu/Include
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/device/core/Include
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/ustd/common
)

# CMSIS includes
set(CMSIS_INCLUDES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/CMSIS
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/CMSIS/GD/GD32C11x/Include
)

# Combine all include directories
set(MX_Include_Dirs
    ${CORE_INCLUDES}
    ${USB_DEVICE_INCLUDES}
    ${GD32_SPL_INCLUDES}
    ${GD32_USB_INCLUDES}
    ${CMSIS_INCLUDES}
)

# GD32C113CBT6 generated source files
# Core application sources
file(GLOB CORE_SOURCES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Core/Src/*.c
)

# USB Device sources
file(GLOB USB_DEVICE_SOURCES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../USB_DEVICE/dev_firmware_update/src/*.c
)

# GD32 Standard Peripheral Library sources (exclude gd32c11x_fmc.c to avoid conflicts)
file(GLOB GD32_SPL_SOURCES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/GD32C11x_standard_peripheral/Source/*.c
)
list(REMOVE_ITEM GD32_SPL_SOURCES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/GD32C11x_standard_peripheral/Source/gd32c11x_fmc.c
)

# GD32 USB Library sources
file(GLOB_RECURSE GD32_USB_SOURCES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/device/core/Source/*.c
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/device/class/dfu/Source/*.c
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/driver/Source/drv_usb_core.c
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/driver/Source/drv_usb_dev.c
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Middlewares/GD32C11x_usbfs_library/driver/Source/drv_usbd_int.c
)

# CMSIS system source
file(GLOB CMSIS_SOURCES 
    ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/CMSIS/GD/GD32C11x/Source/system_gd32c11x.c
)

# Startup file
set(STARTUP_FILE ${CMAKE_CURRENT_SOURCE_DIR}/../../Drivers/CMSIS/GD/GD32C11x/Source/GCC/startup_gd32c113xb.s)

# Combine all sources
set(MX_Sources
    ${CORE_SOURCES}
    ${USB_DEVICE_SOURCES}
    ${GD32_SPL_SOURCES}
    ${GD32_USB_SOURCES}
    ${CMSIS_SOURCES}
    ${STARTUP_FILE}
)

# Link directories setup
set(MX_LINK_DIRS
    
)

# Link libraries setup
set(MX_LINK_LIBS
    ${TOOLCHAIN_LINK_LIBRARIES}
)

# Interface library for includes and symbols
add_library(stm32cubemx INTERFACE)
target_include_directories(stm32cubemx INTERFACE ${MX_Include_Dirs})
target_compile_definitions(stm32cubemx INTERFACE ${MX_Defines_Syms})

# Add GD32C113CBT6 generated sources to the project
target_sources(${CMAKE_PROJECT_NAME} PRIVATE ${MX_Sources})

# Link directories setup
target_link_directories(${CMAKE_PROJECT_NAME} PRIVATE ${MX_LINK_DIRS})

# Add libraries to the project
target_link_libraries(${CMAKE_PROJECT_NAME} ${MX_LINK_LIBS})

# Add the map file to the list of files to be removed with 'clean' target
set_target_properties(${CMAKE_PROJECT_NAME} PROPERTIES ADDITIONAL_CLEAN_FILES ${CMAKE_PROJECT_NAME}.map)

# Validate that STM32CubeMX code is compatible with C standard
if((CMAKE_C_STANDARD EQUAL 90) OR (CMAKE_C_STANDARD EQUAL 99))
    message(ERROR "Generated code requires C11 or higher")
endif()
