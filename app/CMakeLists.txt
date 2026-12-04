# Application target, declared through Clayground's clay_app() helper (entry point: Main.qml).
include(clayapp)

# Small resources stay in the QML module qrc. The balsam runtime tree is large and makes
# single-pass `rcc` segfault when embedded as C++; it goes through qt_add_big_resources instead.
file(GLOB_RECURSE BITE_RUNTIME_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/runtime/*")
# Buildings only appear in the menus, as baked turntable frames (scripts/bake-turntables.py): their
# models (~300 MB) stay in the source tree for re-baking but are not shipped.
list(FILTER BITE_RUNTIME_ASSETS EXCLUDE REGEX "/assets/runtime/[a-z_]+_building/")
file(GLOB_RECURSE BITE_TURNTABLE_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/turntables/*.png")
list(APPEND BITE_RUNTIME_ASSETS ${BITE_TURNTABLE_ASSETS})
file(GLOB BITE_AUDIO_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/audio/*.wav")
file(GLOB BITE_UI_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/ui/*.png")
file(GLOB BITE_FONT_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/fonts/*.ttf")

set(BITE_RES_FILES ${BITE_AUDIO_ASSETS} ${BITE_UI_ASSETS} ${BITE_FONT_ASSETS})
list(FILTER BITE_RES_FILES EXCLUDE REGEX "\\.DS_Store$")
foreach(_f IN LISTS BITE_RES_FILES)
    file(RELATIVE_PATH _rel "${CMAKE_SOURCE_DIR}" "${_f}")
    set_source_files_properties("${_f}" PROPERTIES QT_RESOURCE_ALIAS "${_rel}")
endforeach()

# Build a .qrc for runtime meshes/textures and turntable frames (desktop only; wasm ships files via deploy/).
set(BITE_RUNTIME_QRC "${CMAKE_CURRENT_BINARY_DIR}/bite_runtime.qrc")
if(NOT EMSCRIPTEN)
    set(_qrc_body "<!DOCTYPE RCC>\n<RCC version=\"1.0\">\n<qresource prefix=\"/\">\n")
    list(FILTER BITE_RUNTIME_ASSETS EXCLUDE REGEX "\\.DS_Store$")
    foreach(_f IN LISTS BITE_RUNTIME_ASSETS)
        file(RELATIVE_PATH _rel "${CMAKE_SOURCE_DIR}" "${_f}")
        string(APPEND _qrc_body "  <file alias=\"${_rel}\">${_f}</file>\n")
    endforeach()
    string(APPEND _qrc_body "</qresource>\n</RCC>\n")
    file(WRITE "${BITE_RUNTIME_QRC}" "${_qrc_body}")
endif()

file(GLOB BITE_QML_FILES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/*.qml")
file(GLOB BITE_JS_FILES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/scripts/*.js" "${CMAKE_CURRENT_SOURCE_DIR}/config/*.js" "${CMAKE_CURRENT_SOURCE_DIR}/i18n/*.js")
foreach(_q IN LISTS BITE_QML_FILES)
    get_filename_component(_n "${_q}" NAME)
    list(APPEND BITE_QML_NAMES "${_n}")
endforeach()
foreach(_j IN LISTS BITE_JS_FILES)
    file(RELATIVE_PATH _rel "${CMAKE_CURRENT_SOURCE_DIR}" "${_j}")
    list(APPEND BITE_QML_NAMES "${_rel}")
endforeach()

set_source_files_properties(Theme.qml Lang.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

# physical gamepads: Apple's GameController framework on macOS, the browser Gamepad API on WebAssembly
if(APPLE AND NOT IOS)
    set(BITE_GAMEPAD_SOURCE src/gamepadbridge.mm)
else()
    set(BITE_GAMEPAD_SOURCE src/gamepadbridge.cpp)
endif()

clay_app(bite_by_bite
    VERSION 0.1.0

    SOURCES
        src/gamepadbridge.h ${BITE_GAMEPAD_SOURCE}
        src/savestore.h src/savestore.cpp
        src/webaudio.h src/webaudio.cpp
        src/launcherenv.h src/launcherenv.cpp
        src/framecapture.h src/framecapture.cpp

    LINK_LIBS
        Qt::Core
        Qt::Qml
        Qt::Quick
        Qt::Quick3D
        Qt::Quick3DHelpers
        Qt::Quick3DAssetUtils
        Qt::QuickTimeline
        Qt::Multimedia

    QML_FILES
        ${BITE_QML_NAMES}

    RES_FILES
        ${BITE_RES_FILES}
)

# the generated QML type registration includes <gamepadbridge.h> etc. by bare name
target_include_directories(bite_by_bite PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src")

if(NOT EMSCRIPTEN)
    qt_add_big_resources(BITE_RUNTIME_RCC "${BITE_RUNTIME_QRC}")
    target_sources(bite_by_bite PRIVATE ${BITE_RUNTIME_RCC})
endif()

if(APPLE AND NOT IOS)
    target_link_libraries(bite_by_bite PRIVATE "-framework GameController" "-framework Foundation")
endif()
if(EMSCRIPTEN)
    # Qt Quick 3D plus the preloaded assets need more than Clayground's 64 MB default heap;
    # it still grows on demand (ALLOW_MEMORY_GROWTH).
    set_target_properties(bite_by_bite PROPERTIES QT_WASM_INITIAL_MEMORY "256MB")
endif()
