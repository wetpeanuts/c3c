module libc @feat(FREEBSD);

// Checked for x86_64, aarch64

alias Blksize_t = int;
alias Nlink_t = ulong;
alias Dev_t = ulong;
alias Ino_t = ulong;
alias Mode_t = ushort;
alias Blkcnt_t = long;
alias Fflags_t = uint;

struct Stat
{
	Dev_t st_dev;
	Ino_t st_ino;
	Nlink_t st_nlink;
	Mode_t st_mode;
	short st_bsdflags;
	Uid_t st_uid;
	Gid_t st_gid;
	int st_padding1;
	Dev_t st_rdev;
	int st_atim_ext @feat(!ARCH_64_BIT);
	TimeSpec st_atime;
	int st_mtim_ext @feat(!ARCH_64_BIT);
	TimeSpec st_mtime;
	int st_ctim_ext @feat(!ARCH_64_BIT);
	TimeSpec st_ctime;
	int st_btim_ext @feat(!ARCH_64_BIT);
	TimeSpec st_birthtime;
	Off_t st_size;
	Blkcnt_t st_blocks;
	Blksize_t st_blksize;
	Fflags_t st_flags;
	ulong st_gen;
	ulong st_filerev;
	ulong[9] st_spare;
}

extern fn CInt stat(ZString path, Stat* stat);
extern fn CInt lstat(ZString path, Stat* stat);

extern fn CInt get_nprocs();
extern fn CInt get_nprocs_conf();

extern fn CInt sysctl(CInt *name, CUInt namelen, void *oldp, usz *oldlenp, void *newp, usz newlen);

const SCHED_OTHER = 2;
const SCHED_FIFO  = 1;
const SCHED_RR    = 3;
