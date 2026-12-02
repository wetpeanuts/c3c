module std::thread::os @feat(FREEBSD);

struct Usem2 @private {
	/*volatile*/ CUInt _count; /* Waiters flag in high bit. */
	CUint              _flags;
}

struct Sem @private {
	CUInt32 _magic;
	Usem2   _kern;
	CUInt32 _padding;
}

typedef Sem_t = Sem;

const Sem_t* SEM_FAILED = (Sem_t*)(uptr)0;
const CUInt SEM_VALUE_MAX = 0x7fffffffu;

