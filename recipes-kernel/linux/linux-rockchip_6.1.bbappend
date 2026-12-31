
SRCREV = "9981b2b9d83a782eebaa848bb4e859f46d9293db"


SRC_URI:remove = " \
	git://github.com/JeffyCN/mirrors.git;protocol=https;nobranch=1;branch=kernel-6.1-2024_04_14; \
"
SRC_URI:append = " \
	git://git.local/rockchip-linux/kernel.git;protocol=git;nobranch=1;branch=develop-6.1; \
"
