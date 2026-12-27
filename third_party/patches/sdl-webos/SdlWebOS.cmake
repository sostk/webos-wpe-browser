include("${WNK_KIT_DIR}/cmake/SdlWebOS.cmake")

set(_wren_voice_patch "${CMAKE_CURRENT_LIST_DIR}/voice-input.patch")
ExternalProject_Add_Step(wnk_sdl_webos_ext voice-input
        COMMAND sh -c "git apply --reverse --check '${_wren_voice_patch}' 2>/dev/null || git apply '${_wren_voice_patch}'"
        WORKING_DIRECTORY <SOURCE_DIR>
        DEPENDS "${_wren_voice_patch}"
        DEPENDEES configure
        DEPENDERS build)
