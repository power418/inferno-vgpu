if has_config("tools") then
	add_requires("cli11", {external = true})
	target("inferno-fs-patcher")
		set_kind("binary")
		if is_plat("mingw") and is_config("toolchain", "clang") then
			local mingw_dir = get_config("mingw")
			if mingw_dir and os.isdir(path.join(mingw_dir, "include", "c++", "v1")) then
				add_sysincludedirs(path.join(mingw_dir, "include", "c++", "v1"))
			end
		end
		add_deps("genh", "authz", "block", "crypto", "fs", "io", "qom", "qemuutil")
		add_packages("cli11")
		add_files("main.cpp", "disk.c")
		add_cxxflags("-Wpedantic", "-Wconversion", "-Wsign-conversion", "-Wold-style-cast", "-Werror")
		if is_plat("macosx") then
			add_frameworks("CoreFoundation", "IOKit")
		end
	target_end()
end
