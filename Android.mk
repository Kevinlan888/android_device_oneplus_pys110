LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),pys110)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
