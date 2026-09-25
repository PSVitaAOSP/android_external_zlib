LOCAL_PATH := $(call my-dir)

$(TARGET_OUT_COMMON_GEN)/zlib_fingerprint : $(wildcard $(LOCAL_PATH)/*.[ch] $(LOCAL_PATH)/contrib/optimizations/*.[ch])
	printf '%s\n' $^ | LC_ALL=C sort | xargs cat | shasum -a 256 | \
		awk '{printf $$1}' > $@
