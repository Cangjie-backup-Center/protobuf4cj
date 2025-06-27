package p0.big

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_bigprotos_example2_proto: DescFile = fileDesc("ChhiaWdwcm90b3MvZXhhbXBsZTIucHJvdG8SBnAwLmJpZyKvAgoIUGVyc29uMjESEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTIxUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDIxUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjIxLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTIxEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyMVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjESEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyMSIPCgZLaW5kMjESBQoBQRAAIikKA0EyMRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyMVIEa2luZCKvAgoIUGVyc29uMjISEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTIyUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDIyUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjIyLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTIyEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyMlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjISEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyMiIPCgZLaW5kMjISBQoBQRAAIikKA0EyMhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyMlIEa2luZCKvAgoIUGVyc29uMjMSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTIzUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDIzUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjIzLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTIzEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyM1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjMSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyMyIPCgZLaW5kMjMSBQoBQRAAIikKA0EyMxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyM1IEa2luZCKvAgoIUGVyc29uMjQSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTI0UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDI0Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjI0LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTI0EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyNFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjQSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyNCIPCgZLaW5kMjQSBQoBQRAAIikKA0EyNBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyNFIEa2luZCKvAgoIUGVyc29uMjUSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTI1UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDI1Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjI1LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTI1EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyNVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjUSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyNSIPCgZLaW5kMjUSBQoBQRAAIikKA0EyNRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyNVIEa2luZCKvAgoIUGVyc29uMjYSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTI2UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDI2Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjI2LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTI2EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyNlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjYSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyNiIPCgZLaW5kMjYSBQoBQRAAIikKA0EyNhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyNlIEa2luZCKvAgoIUGVyc29uMjcSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTI3UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDI3Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjI3LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTI3EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyN1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjcSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyNyIPCgZLaW5kMjcSBQoBQRAAIikKA0EyNxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyN1IEa2luZCKvAgoIUGVyc29uMjgSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTI4UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDI4Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjI4LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTI4EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyOFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjgSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyOCIPCgZLaW5kMjgSBQoBQRAAIikKA0EyOBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyOFIEa2luZCKvAgoIUGVyc29uMjkSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTI5UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDI5Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjI5LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTI5EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUyOVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MjkSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUyOSIPCgZLaW5kMjkSBQoBQRAAIikKA0EyORIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQyOVIEa2luZCKzAgoJUGVyc29uMjEwEhIKBG5hbWUYASABKAlSBG5hbWUSDgoCaWQYAiABKAVSAmlkEhQKBWVtYWlsGAMgASgJUgVlbWFpbBIoCgZwaG9uZXMYBCADKAsyEC5wMC5iaWcuUGhvbmUyMTBSBnBob25lcxJACg5zb2NpYWxBY2NvdW50cxgFIAMoCzIYLnAwLmJpZy5Tb2NpYWxBY2NvdW50MjEwUg5zb2NpYWxBY2NvdW50cxJBCgphc3NvY2lhdGVzGAYgAygLMiEucDAuYmlnLlBlcnNvbjIxMC5Bc3NvY2lhdGVzRW50cnlSCmFzc29jaWF0ZXMaPQoPQXNzb2NpYXRlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAEiYAoIUGhvbmUyMTASMgoJcGhvbmVUeXBlGAEgASgOMhQucDAuYmlnLlBob25lVHlwZTIxMFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJJChBTb2NpYWxBY2NvdW50MjEwEhAKAnFxGAEgASgJSABSAnFxEhgKBndlY2hhdBgCIAEoCUgAUgZ3ZWNoYXRCCQoHYWNjb3VudCIeCgpFeGFtcGxlMjEwIhAKB0tpbmQyMTASBQoBQRAAIisKBEEyMTASIwoEa2luZBgBIAMoDjIPLnAwLmJpZy5LaW5kMjEwUgRraW5kKjYKC1Bob25lVHlwZTIxEg0KCU1PQklMRTIxMBAAEgsKB0hPTUUxMjEQARILCgdXT1JLMjIxEAIqEgoGS2luZDIxEggKBEtBMjEQACo2CgtQaG9uZVR5cGUyMhINCglNT0JJTEUyMjAQABILCgdIT01FMTIyEAESCwoHV09SSzIyMhACKhIKBktpbmQyMhIICgRLQTIyEAAqNgoLUGhvbmVUeXBlMjMSDQoJTU9CSUxFMjMwEAASCwoHSE9NRTEyMxABEgsKB1dPUksyMjMQAioSCgZLaW5kMjMSCAoES0EyMxAAKjYKC1Bob25lVHlwZTI0Eg0KCU1PQklMRTI0MBAAEgsKB0hPTUUxMjQQARILCgdXT1JLMjI0EAIqEgoGS2luZDI0EggKBEtBMjQQACo2CgtQaG9uZVR5cGUyNRINCglNT0JJTEUyNTAQABILCgdIT01FMTI1EAESCwoHV09SSzIyNRACKhIKBktpbmQyNRIICgRLQTI1EAAqNgoLUGhvbmVUeXBlMjYSDQoJTU9CSUxFMjYwEAASCwoHSE9NRTEyNhABEgsKB1dPUksyMjYQAioSCgZLaW5kMjYSCAoES0EyNhAAKjYKC1Bob25lVHlwZTI3Eg0KCU1PQklMRTI3MBAAEgsKB0hPTUUxMjcQARILCgdXT1JLMjI3EAIqEgoGS2luZDI3EggKBEtBMjcQACo2CgtQaG9uZVR5cGUyOBINCglNT0JJTEUyODAQABILCgdIT01FMTI4EAESCwoHV09SSzIyOBACKhIKBktpbmQyOBIICgRLQTI4EAAqNgoLUGhvbmVUeXBlMjkSDQoJTU9CSUxFMjkwEAASCwoHSE9NRTEyORABEgsKB1dPUksyMjkQAioSCgZLaW5kMjkSCAoES0EyORAAKjoKDFBob25lVHlwZTIxMBIOCgpNT0JJTEUyMTAwEAASDAoISE9NRTEyMTAQARIMCghXT1JLMjIxMBACKhQKB0tpbmQyMTASCQoFS0EyMTAQAEq9WQoHEgUAAJIDAQoICgEMEgMAABIKCAoBAhIDAQAPCgoKAgQAEgQDAAoBCgoKAwQAARIDAwgQCgsKBAQAAgASAwQEFAoMCgUEAAIABRIDBAQKCgwKBQQAAgABEgMECw8KDAoFBAACAAMSAwQSEwoLCgQEAAIBEgMFBBEKDAoFBAACAQUSAwUECQoMCgUEAAIBARIDBQoMCgwKBQQAAgEDEgMFDxAKCwoEBAACAhIDBgQVCgwKBQQAAgIFEgMGBAoKDAoFBAACAgESAwYLEAoMCgUEAAICAxIDBhMUCgsKBAQAAgMSAwcEIAoMCgUEAAIDBBIDBwQMCgwKBQQAAgMGEgMHDRQKDAoFBAACAwESAwcVGwoMCgUEAAIDAxIDBx4fCgsKBAQAAgQSAwgEMAoMCgUEAAIEBBIDCAQMCgwKBQQAAgQGEgMIDRwKDAoFBAACBAESAwgdKwoMCgUEAAIEAxIDCC4vCgsKBAQAAgUSAwkEJwoMCgUEAAIFBhIDCQQXCgwKBQQAAgUBEgMJGCIKDAoFBAACBQMSAwklJgoKCgIEARIEDAAPAQoKCgMEAQESAwwIDwoLCgQEAQIAEgMNBB4KDAoFBAECAAYSAw0EDwoMCgUEAQIAARIDDRAZCgwKBQQBAgADEgMNHB0KCwoEBAECARIDDgQbCgwKBQQBAgEFEgMOBAoKDAoFBAECAQESAw4LFgoMCgUEAQIBAxIDDhkaCgoKAgUAEgQRABUBCgoKAwUAARIDEQUQCgsKBAUAAgASAxIEEgoMCgUFAAIAARIDEgQNCgwKBQUAAgACEgMSEBEKCwoEBQACARIDEwQQCgwKBQUAAgEBEgMTBAsKDAoFBQACAQISAxMODwoLCgQFAAICEgMUBBAKDAoFBQACAgESAxQECwoMCgUFAAICAhIDFA4PCgoKAgQCEgQXABwBCgoKAwQCARIDFwgXCgwKBAQCCAASBBgEGwUKDAoFBAIIAAESAxgKEQoLCgQEAgIAEgMZCBYKDAoFBAICAAUSAxkIDgoMCgUEAgIAARIDGQ8RCgwKBQQCAgADEgMZFBUKCwoEBAICARIDGggaCgwKBQQCAgEFEgMaCA4KDAoFBAICAQESAxoPFQoMCgUEAgIBAxIDGhgZCgoKAgQDEgQfACMBCgoKAwQDARIDHwgRCgwKBAQDBAASBCACIgMKDAoFBAMEAAESAyAHDQoNCgYEAwQAAgASAyEECgoOCgcEAwQAAgABEgMhBAUKDgoHBAMEAAIAAhIDIQgJCgoKAgQEEgQlACcBCgoKAwQEARIDJQgLCgsKBAQEAgASAyYEHQoMCgUEBAIABBIDJgQMCgwKBQQEAgAGEgMmDRMKDAoFBAQCAAESAyYUGAoMCgUEBAIAAxIDJhscCgoKAgUBEgQoACoBCgoKAwUBARIDKAULCgsKBAUBAgASAykEDQoMCgUFAQIAARIDKQQICgwKBQUBAgACEgMpCwwKCgoCBAUSBCsAMgEKCgoDBAUBEgMrCBAKCwoEBAUCABIDLAQUCgwKBQQFAgAFEgMsBAoKDAoFBAUCAAESAywLDwoMCgUEBQIAAxIDLBITCgsKBAQFAgESAy0EEQoMCgUEBQIBBRIDLQQJCgwKBQQFAgEBEgMtCgwKDAoFBAUCAQMSAy0PEAoLCgQEBQICEgMuBBUKDAoFBAUCAgUSAy4ECgoMCgUEBQICARIDLgsQCgwKBQQFAgIDEgMuExQKCwoEBAUCAxIDLwQgCgwKBQQFAgMEEgMvBAwKDAoFBAUCAwYSAy8NFAoMCgUEBQIDARIDLxUbCgwKBQQFAgMDEgMvHh8KCwoEBAUCBBIDMAQwCgwKBQQFAgQEEgMwBAwKDAoFBAUCBAYSAzANHAoMCgUEBQIEARIDMB0rCgwKBQQFAgQDEgMwLi8KCwoEBAUCBRIDMQQnCgwKBQQFAgUGEgMxBBcKDAoFBAUCBQESAzEYIgoMCgUEBQIFAxIDMSUmCgoKAgQGEgQ0ADcBCgoKAwQGARIDNAgPCgsKBAQGAgASAzUEHgoMCgUEBgIABhIDNQQPCgwKBQQGAgABEgM1EBkKDAoFBAYCAAMSAzUcHQoLCgQEBgIBEgM2BBsKDAoFBAYCAQUSAzYECgoMCgUEBgIBARIDNgsWCgwKBQQGAgEDEgM2GRoKCgoCBQISBDkAPQEKCgoDBQIBEgM5BRAKCwoEBQICABIDOgQSCgwKBQUCAgABEgM6BA0KDAoFBQICAAISAzoQEQoLCgQFAgIBEgM7BBAKDAoFBQICAQESAzsECwoMCgUFAgIBAhIDOw4PCgsKBAUCAgISAzwEEAoMCgUFAgICARIDPAQLCgwKBQUCAgICEgM8Dg8KCgoCBAcSBD8ARAEKCgoDBAcBEgM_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-CxAKDAoFBA8CAgMSA34TFAoLCgQEDwIDEgN_BCAKDAoFBA8CAwQSA38EDAoMCgUEDwIDBhIDfw0UCgwKBQQPAgMBEgN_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_AQDDAQEKCwoDBBcBEgS_AQgRCg4KBAQXBAASBsABAsIBAwoNCgUEFwQAARIEwAEHDQoOCgYEFwQAAgASBMEBBAoKDwoHBBcEAAIAARIEwQEEBQoPCgcEFwQAAgACEgTBAQgJCgwKAgQYEgbFAQDHAQEKCwoDBBgBEgTFAQgLCgwKBAQYAgASBMYBBB0KDQoFBBgCAAQSBMYBBAwKDQoFBBgCAAYSBMYBDRMKDQoFBBgCAAESBMYBFBgKDQoFBBgCAAMSBMYBGxwKDAoCBQkSBsgBAMoBAQoLCgMFCQESBMgBBQsKDAoEBQkCABIEyQEEDQoNCgUFCQIAARIEyQEECAoNCgUFCQIAAhIEyQELDAoMCgIEGRIGywEA0gEBCgsKAwQZARIEywEIEAoMCgQEGQIAEgTMAQQUCg0KBQQZAgAFEgTMAQQKCg0KBQQZAgABEgTMAQsPCg0KBQQZAgADEgTMARITCgwKBAQZAgESBM0BBBEKDQoFBBkCAQUSBM0BBAkKDQoFBBkCAQESBM0BCgwKDQoFBBkCAQMSBM0BDxAKDAoEBBkCAhIEzgEEFQoNCgUEGQICBRIEzgEECgoNCgUEGQICARIEzgELEAoNCgUEGQICAxIEzgETFAoMCgQEGQIDEgTPAQQgCg0KBQQZAgMEEgTPAQQMCg0KBQQZAgMGEgTPAQ0UCg0KBQQZAgMBEgTPARUbCg0KBQQZAgMDEgTPAR4fCgwKBAQZAgQSBNABBDAKDQoFBBkCBAQSBNABBAwKDQoFBBkCBAYSBNABDRwKDQoFBBkCBAESBNABHSsKDQoFBBkCBAMSBNABLi8KDAoEBBkCBRIE0QEEJwoNCgUEGQIFBhIE0QEEFwoNCgUEGQIFARIE0QEYIgoNCgUEGQIFAxIE0QElJgoMCgIEGhIG1AEA1wEBCgsKAwQaARIE1AEIDwoMCgQEGgIAEgTVAQQeCg0KBQQaAgAGEgTVAQQPCg0KBQQaAgABEgTVARAZCg0KBQQaAgADEgTVARwdCgwKBAQaAgESBNYBBBsKDQoFBBoCAQUSBNYBBAoKDQoFBBoCAQESBNYBCxYKDQoFBBoCAQMSBNYBGRoKDAoCBQoSBtkBAN0BAQoLCgMFCgESBNkBBRAKDAoEBQoCABIE2gEEEgoNCgUFCgIAARIE2gEEDQoNCgUFCgIAAhIE2gEQEQoMCgQFCgIBEgTbAQQQCg0KBQUKAgEBEgTbAQQLCg0KBQUKAgECEgTbAQ4PCgwKBAUKAgISBNwBBBAKDQoFBQoCAgESBNwBBAsKDQoFBQoCAgISBNwBDg8KDAoCBBsSBt8BAOQBAQoLCgMEGwESBN8BCBcKDgoEBBsIABIG4AEE4wEFCg0KBQQbCAABEgTgAQoRCgwKBAQbAgASBOEBCBYKDQoFBBsCAAUSBOEBCA4KDQoFBBsCAAESBOEBDxEKDQoFBBsCAAMSBOEBFBUKDAoEBBsCARIE4gEIGgoNCgUEGwIBBRIE4gEIDgoNCgUEGwIBARIE4gEPFQoNCgUEGwIBAxIE4gEYGQoMCgIEHBIG5wEA6wEBCgsKAwQcARIE5wEIEQoOCgQEHAQAEgboAQLqAQMKDQoFBBwEAAESBOgBBw0KDgoGBBwEAAIAEgTpAQQKCg8KBwQcBAACAAESBOkBBAUKDwoHBBwEAAIAAhIE6QEICQoMCgIEHRIG7QEA7wEBCgsKAwQdARIE7QEICwoMCgQEHQIAEgTuAQQdCg0KBQQdAgAEEgTuAQQMCg0KBQQdAgAGEgTuAQ0TCg0KBQQdAgABEgTuARQYCg0KBQQdAgADEgTuARscCgwKAgULEgbwAQDyAQEKCwoDBQsBEgTwAQULCgwKBAULAgASBPEBBA0KDQoFBQsCAAESBPEBBAgKDQoFBQsCAAISBPEBCwwKDAoCBB4SBvMBAPoBAQoLCgMEHgESBPMBCBAKDAoEBB4CABIE9AEEFAoNCgUEHgIABRIE9AEECgoNCgUEHgIAARIE9AELDwoNCgUEHgIAAxIE9AESEwoMCgQEHgIBEgT1AQQRCg0KBQQeAgEFEgT1AQQJCg0KBQQeAgEBEgT1AQoMCg0KBQQeAgEDEgT1AQ8QCgwKBAQeAgISBPYBBBUKDQoFBB4CAgUSBPYBBAoKDQoFBB4CAgESBPYBCxAKDQoFBB4CAgMSBPYBExQKDAoEBB4CAxIE9wEEIAoNCgUEHgIDBBIE9wEEDAoNCgUEHgIDBhIE9wENFAoNCgUEHgIDARIE9wEVGwoNCgUEHgIDAxIE9wEeHwoMCgQEHgIEEgT4AQQwCg0KBQQeAgQEEgT4AQQMCg0KBQQeAgQGEgT4AQ0cCg0KBQQeAgQBEgT4AR0rCg0KBQQeAgQDEgT4AS4vCgwKBAQeAgUSBPkBBCcKDQoFBB4CBQYSBPkBBBcKDQoFBB4CBQESBPkBGCIKDQoFBB4CBQMSBPkBJSYKDAoCBB8SBvwBAP8BAQoLCgMEHwESBPwBCA8KDAoEBB8CABIE_QEEHgoNCgUEHwIABhIE_QEEDwoNCgUEHwIAARIE_QEQGQoNCgUEHwIAAxIE_QEcHQoMCgQEHwIBEgT-AQQbCg0KBQQfAgEFEgT-AQQKCg0KBQQfAgEBEgT-AQsWCg0KBQQfAgEDEgT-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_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-wIEEQoNCgUFEgIBARIE-wIEDAoNCgUFEgIBAhIE-wIPEAoMCgQFEgICEgT8AgQRCg0KBQUSAgIBEgT8AgQMCg0KBQUSAgICEgT8Ag8QCgwKAgQvEgb_AgCEAwEKCwoDBC8BEgT_AggYCg4KBAQvCAASBoADBIMDBQoNCgUELwgAARIEgAMKEQoMCgQELwIAEgSBAwgWCg0KBQQvAgAFEgSBAwgOCg0KBQQvAgABEgSBAw8RCg0KBQQvAgADEgSBAxQVCgwKBAQvAgESBIIDCBoKDQoFBC8CAQUSBIIDCA4KDQoFBC8CAQESBIIDDxUKDQoFBC8CAQMSBIIDGBkKDAoCBDASBocDAIsDAQoLCgMEMAESBIcDCBIKDgoEBDAEABIGiAMCigMDCg0KBQQwBAABEgSIAwcOCg4KBgQwBAACABIEiQMECgoPCgcEMAQAAgABEgSJAwQFCg8KBwQwBAACAAISBIkDCAkKDAoCBDESBo0DAI8DAQoLCgMEMQESBI0DCAwKDAoEBDECABIEjgMEHgoNCgUEMQIABBIEjgMEDAoNCgUEMQIABhIEjgMNFAoNCgUEMQIAARIEjgMVGQoNCgUEMQIAAxIEjgMcHQoMCgIFExIGkAMAkgMBCgsKAwUTARIEkAMFDAoMCgQFEwIAEgSRAwQOCg0KBQUTAgABEgSRAwQJCg0KBQUTAgACEgSRAwwNYgZwcm90bzM", [])

public let Person21Schema: DescMessage = messageDesc<Person21>(file_bigprotos_example2_proto, 0, [])

//@InteropV2[ArkTS]
public class Person21 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone21>
    public let socialAccounts: RepeatedField<SocialAccount21>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone21> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount21> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person21>(Person21Schema, this)
    }

    public static func empty(): Person21 { Person21() }
}
//@InteropV2[ArkTS]
public func Person21Unpack(bytes: Array<Byte>): Person21 {
    fromBinary<Person21>(Person21Schema, bytes /*tomsg*/)
}

public let Phone21Schema: DescMessage = messageDesc<Phone21>(file_bigprotos_example2_proto, 1, [])

//@InteropV2[ArkTS]
public class Phone21 <: Message {
    public var phoneType: Int32/*PhoneType21*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType21*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone21>(Phone21Schema, this)
    }

    public static func empty(): Phone21 { Phone21() }
}
//@InteropV2[ArkTS]
public func Phone21Unpack(bytes: Array<Byte>): Phone21 {
    fromBinary<Phone21>(Phone21Schema, bytes /*tomsg*/)
}

public let SocialAccount21Schema: DescMessage = messageDesc<SocialAccount21>(file_bigprotos_example2_proto, 2, [])

//@InteropV2[ArkTS]
public class SocialAccount21 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount21>(SocialAccount21Schema, this)
    }

    public static func empty(): SocialAccount21 { SocialAccount21() }
}
//@InteropV2[ArkTS]
public func SocialAccount21Unpack(bytes: Array<Byte>): SocialAccount21 {
    fromBinary<SocialAccount21>(SocialAccount21Schema, bytes /*tomsg*/)
}

public type Example21_Kind21 = Int32
//@InteropV2[ArkTS] //enum value
public const Example21_Kind21__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example21 <: Message {
    public init(){}
}

public let A21Schema: DescMessage = messageDesc<A21>(file_bigprotos_example2_proto, 4, [])

//@InteropV2[ArkTS]
public class A21 <: Message {
    public let kind: RepeatedField<Int32/*Kind21*/>

    public init(
        kind!: RepeatedField<Int32/*Kind21*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A21>(A21Schema, this)
    }

    public static func empty(): A21 { A21() }
}
//@InteropV2[ArkTS]
public func A21Unpack(bytes: Array<Byte>): A21 {
    fromBinary<A21>(A21Schema, bytes /*tomsg*/)
}

public let Person22Schema: DescMessage = messageDesc<Person22>(file_bigprotos_example2_proto, 5, [])

//@InteropV2[ArkTS]
public class Person22 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone22>
    public let socialAccounts: RepeatedField<SocialAccount22>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone22> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount22> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person22>(Person22Schema, this)
    }

    public static func empty(): Person22 { Person22() }
}
//@InteropV2[ArkTS]
public func Person22Unpack(bytes: Array<Byte>): Person22 {
    fromBinary<Person22>(Person22Schema, bytes /*tomsg*/)
}

public let Phone22Schema: DescMessage = messageDesc<Phone22>(file_bigprotos_example2_proto, 6, [])

//@InteropV2[ArkTS]
public class Phone22 <: Message {
    public var phoneType: Int32/*PhoneType22*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType22*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone22>(Phone22Schema, this)
    }

    public static func empty(): Phone22 { Phone22() }
}
//@InteropV2[ArkTS]
public func Phone22Unpack(bytes: Array<Byte>): Phone22 {
    fromBinary<Phone22>(Phone22Schema, bytes /*tomsg*/)
}

public let SocialAccount22Schema: DescMessage = messageDesc<SocialAccount22>(file_bigprotos_example2_proto, 7, [])

//@InteropV2[ArkTS]
public class SocialAccount22 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount22>(SocialAccount22Schema, this)
    }

    public static func empty(): SocialAccount22 { SocialAccount22() }
}
//@InteropV2[ArkTS]
public func SocialAccount22Unpack(bytes: Array<Byte>): SocialAccount22 {
    fromBinary<SocialAccount22>(SocialAccount22Schema, bytes /*tomsg*/)
}

public type Example22_Kind22 = Int32
//@InteropV2[ArkTS] //enum value
public const Example22_Kind22__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example22 <: Message {
    public init(){}
}

public let A22Schema: DescMessage = messageDesc<A22>(file_bigprotos_example2_proto, 9, [])

//@InteropV2[ArkTS]
public class A22 <: Message {
    public let kind: RepeatedField<Int32/*Kind22*/>

    public init(
        kind!: RepeatedField<Int32/*Kind22*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A22>(A22Schema, this)
    }

    public static func empty(): A22 { A22() }
}
//@InteropV2[ArkTS]
public func A22Unpack(bytes: Array<Byte>): A22 {
    fromBinary<A22>(A22Schema, bytes /*tomsg*/)
}

public let Person23Schema: DescMessage = messageDesc<Person23>(file_bigprotos_example2_proto, 10, [])

//@InteropV2[ArkTS]
public class Person23 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone23>
    public let socialAccounts: RepeatedField<SocialAccount23>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone23> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount23> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person23>(Person23Schema, this)
    }

    public static func empty(): Person23 { Person23() }
}
//@InteropV2[ArkTS]
public func Person23Unpack(bytes: Array<Byte>): Person23 {
    fromBinary<Person23>(Person23Schema, bytes /*tomsg*/)
}

public let Phone23Schema: DescMessage = messageDesc<Phone23>(file_bigprotos_example2_proto, 11, [])

//@InteropV2[ArkTS]
public class Phone23 <: Message {
    public var phoneType: Int32/*PhoneType23*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType23*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone23>(Phone23Schema, this)
    }

    public static func empty(): Phone23 { Phone23() }
}
//@InteropV2[ArkTS]
public func Phone23Unpack(bytes: Array<Byte>): Phone23 {
    fromBinary<Phone23>(Phone23Schema, bytes /*tomsg*/)
}

public let SocialAccount23Schema: DescMessage = messageDesc<SocialAccount23>(file_bigprotos_example2_proto, 12, [])

//@InteropV2[ArkTS]
public class SocialAccount23 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount23>(SocialAccount23Schema, this)
    }

    public static func empty(): SocialAccount23 { SocialAccount23() }
}
//@InteropV2[ArkTS]
public func SocialAccount23Unpack(bytes: Array<Byte>): SocialAccount23 {
    fromBinary<SocialAccount23>(SocialAccount23Schema, bytes /*tomsg*/)
}

public type Example23_Kind23 = Int32
//@InteropV2[ArkTS] //enum value
public const Example23_Kind23__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example23 <: Message {
    public init(){}
}

public let A23Schema: DescMessage = messageDesc<A23>(file_bigprotos_example2_proto, 14, [])

//@InteropV2[ArkTS]
public class A23 <: Message {
    public let kind: RepeatedField<Int32/*Kind23*/>

    public init(
        kind!: RepeatedField<Int32/*Kind23*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A23>(A23Schema, this)
    }

    public static func empty(): A23 { A23() }
}
//@InteropV2[ArkTS]
public func A23Unpack(bytes: Array<Byte>): A23 {
    fromBinary<A23>(A23Schema, bytes /*tomsg*/)
}

public let Person24Schema: DescMessage = messageDesc<Person24>(file_bigprotos_example2_proto, 15, [])

//@InteropV2[ArkTS]
public class Person24 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone24>
    public let socialAccounts: RepeatedField<SocialAccount24>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone24> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount24> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person24>(Person24Schema, this)
    }

    public static func empty(): Person24 { Person24() }
}
//@InteropV2[ArkTS]
public func Person24Unpack(bytes: Array<Byte>): Person24 {
    fromBinary<Person24>(Person24Schema, bytes /*tomsg*/)
}

public let Phone24Schema: DescMessage = messageDesc<Phone24>(file_bigprotos_example2_proto, 16, [])

//@InteropV2[ArkTS]
public class Phone24 <: Message {
    public var phoneType: Int32/*PhoneType24*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType24*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone24>(Phone24Schema, this)
    }

    public static func empty(): Phone24 { Phone24() }
}
//@InteropV2[ArkTS]
public func Phone24Unpack(bytes: Array<Byte>): Phone24 {
    fromBinary<Phone24>(Phone24Schema, bytes /*tomsg*/)
}

public let SocialAccount24Schema: DescMessage = messageDesc<SocialAccount24>(file_bigprotos_example2_proto, 17, [])

//@InteropV2[ArkTS]
public class SocialAccount24 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount24>(SocialAccount24Schema, this)
    }

    public static func empty(): SocialAccount24 { SocialAccount24() }
}
//@InteropV2[ArkTS]
public func SocialAccount24Unpack(bytes: Array<Byte>): SocialAccount24 {
    fromBinary<SocialAccount24>(SocialAccount24Schema, bytes /*tomsg*/)
}

public type Example24_Kind24 = Int32
//@InteropV2[ArkTS] //enum value
public const Example24_Kind24__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example24 <: Message {
    public init(){}
}

public let A24Schema: DescMessage = messageDesc<A24>(file_bigprotos_example2_proto, 19, [])

//@InteropV2[ArkTS]
public class A24 <: Message {
    public let kind: RepeatedField<Int32/*Kind24*/>

    public init(
        kind!: RepeatedField<Int32/*Kind24*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A24>(A24Schema, this)
    }

    public static func empty(): A24 { A24() }
}
//@InteropV2[ArkTS]
public func A24Unpack(bytes: Array<Byte>): A24 {
    fromBinary<A24>(A24Schema, bytes /*tomsg*/)
}

public let Person25Schema: DescMessage = messageDesc<Person25>(file_bigprotos_example2_proto, 20, [])

//@InteropV2[ArkTS]
public class Person25 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone25>
    public let socialAccounts: RepeatedField<SocialAccount25>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone25> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount25> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person25>(Person25Schema, this)
    }

    public static func empty(): Person25 { Person25() }
}
//@InteropV2[ArkTS]
public func Person25Unpack(bytes: Array<Byte>): Person25 {
    fromBinary<Person25>(Person25Schema, bytes /*tomsg*/)
}

public let Phone25Schema: DescMessage = messageDesc<Phone25>(file_bigprotos_example2_proto, 21, [])

//@InteropV2[ArkTS]
public class Phone25 <: Message {
    public var phoneType: Int32/*PhoneType25*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType25*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone25>(Phone25Schema, this)
    }

    public static func empty(): Phone25 { Phone25() }
}
//@InteropV2[ArkTS]
public func Phone25Unpack(bytes: Array<Byte>): Phone25 {
    fromBinary<Phone25>(Phone25Schema, bytes /*tomsg*/)
}

public let SocialAccount25Schema: DescMessage = messageDesc<SocialAccount25>(file_bigprotos_example2_proto, 22, [])

//@InteropV2[ArkTS]
public class SocialAccount25 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount25>(SocialAccount25Schema, this)
    }

    public static func empty(): SocialAccount25 { SocialAccount25() }
}
//@InteropV2[ArkTS]
public func SocialAccount25Unpack(bytes: Array<Byte>): SocialAccount25 {
    fromBinary<SocialAccount25>(SocialAccount25Schema, bytes /*tomsg*/)
}

public type Example25_Kind25 = Int32
//@InteropV2[ArkTS] //enum value
public const Example25_Kind25__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example25 <: Message {
    public init(){}
}

public let A25Schema: DescMessage = messageDesc<A25>(file_bigprotos_example2_proto, 24, [])

//@InteropV2[ArkTS]
public class A25 <: Message {
    public let kind: RepeatedField<Int32/*Kind25*/>

    public init(
        kind!: RepeatedField<Int32/*Kind25*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A25>(A25Schema, this)
    }

    public static func empty(): A25 { A25() }
}
//@InteropV2[ArkTS]
public func A25Unpack(bytes: Array<Byte>): A25 {
    fromBinary<A25>(A25Schema, bytes /*tomsg*/)
}

public let Person26Schema: DescMessage = messageDesc<Person26>(file_bigprotos_example2_proto, 25, [])

//@InteropV2[ArkTS]
public class Person26 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone26>
    public let socialAccounts: RepeatedField<SocialAccount26>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone26> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount26> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person26>(Person26Schema, this)
    }

    public static func empty(): Person26 { Person26() }
}
//@InteropV2[ArkTS]
public func Person26Unpack(bytes: Array<Byte>): Person26 {
    fromBinary<Person26>(Person26Schema, bytes /*tomsg*/)
}

public let Phone26Schema: DescMessage = messageDesc<Phone26>(file_bigprotos_example2_proto, 26, [])

//@InteropV2[ArkTS]
public class Phone26 <: Message {
    public var phoneType: Int32/*PhoneType26*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType26*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone26>(Phone26Schema, this)
    }

    public static func empty(): Phone26 { Phone26() }
}
//@InteropV2[ArkTS]
public func Phone26Unpack(bytes: Array<Byte>): Phone26 {
    fromBinary<Phone26>(Phone26Schema, bytes /*tomsg*/)
}

public let SocialAccount26Schema: DescMessage = messageDesc<SocialAccount26>(file_bigprotos_example2_proto, 27, [])

//@InteropV2[ArkTS]
public class SocialAccount26 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount26>(SocialAccount26Schema, this)
    }

    public static func empty(): SocialAccount26 { SocialAccount26() }
}
//@InteropV2[ArkTS]
public func SocialAccount26Unpack(bytes: Array<Byte>): SocialAccount26 {
    fromBinary<SocialAccount26>(SocialAccount26Schema, bytes /*tomsg*/)
}

public type Example26_Kind26 = Int32
//@InteropV2[ArkTS] //enum value
public const Example26_Kind26__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example26 <: Message {
    public init(){}
}

public let A26Schema: DescMessage = messageDesc<A26>(file_bigprotos_example2_proto, 29, [])

//@InteropV2[ArkTS]
public class A26 <: Message {
    public let kind: RepeatedField<Int32/*Kind26*/>

    public init(
        kind!: RepeatedField<Int32/*Kind26*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A26>(A26Schema, this)
    }

    public static func empty(): A26 { A26() }
}
//@InteropV2[ArkTS]
public func A26Unpack(bytes: Array<Byte>): A26 {
    fromBinary<A26>(A26Schema, bytes /*tomsg*/)
}

public let Person27Schema: DescMessage = messageDesc<Person27>(file_bigprotos_example2_proto, 30, [])

//@InteropV2[ArkTS]
public class Person27 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone27>
    public let socialAccounts: RepeatedField<SocialAccount27>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone27> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount27> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person27>(Person27Schema, this)
    }

    public static func empty(): Person27 { Person27() }
}
//@InteropV2[ArkTS]
public func Person27Unpack(bytes: Array<Byte>): Person27 {
    fromBinary<Person27>(Person27Schema, bytes /*tomsg*/)
}

public let Phone27Schema: DescMessage = messageDesc<Phone27>(file_bigprotos_example2_proto, 31, [])

//@InteropV2[ArkTS]
public class Phone27 <: Message {
    public var phoneType: Int32/*PhoneType27*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType27*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone27>(Phone27Schema, this)
    }

    public static func empty(): Phone27 { Phone27() }
}
//@InteropV2[ArkTS]
public func Phone27Unpack(bytes: Array<Byte>): Phone27 {
    fromBinary<Phone27>(Phone27Schema, bytes /*tomsg*/)
}

public let SocialAccount27Schema: DescMessage = messageDesc<SocialAccount27>(file_bigprotos_example2_proto, 32, [])

//@InteropV2[ArkTS]
public class SocialAccount27 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount27>(SocialAccount27Schema, this)
    }

    public static func empty(): SocialAccount27 { SocialAccount27() }
}
//@InteropV2[ArkTS]
public func SocialAccount27Unpack(bytes: Array<Byte>): SocialAccount27 {
    fromBinary<SocialAccount27>(SocialAccount27Schema, bytes /*tomsg*/)
}

public type Example27_Kind27 = Int32
//@InteropV2[ArkTS] //enum value
public const Example27_Kind27__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example27 <: Message {
    public init(){}
}

public let A27Schema: DescMessage = messageDesc<A27>(file_bigprotos_example2_proto, 34, [])

//@InteropV2[ArkTS]
public class A27 <: Message {
    public let kind: RepeatedField<Int32/*Kind27*/>

    public init(
        kind!: RepeatedField<Int32/*Kind27*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A27>(A27Schema, this)
    }

    public static func empty(): A27 { A27() }
}
//@InteropV2[ArkTS]
public func A27Unpack(bytes: Array<Byte>): A27 {
    fromBinary<A27>(A27Schema, bytes /*tomsg*/)
}

public let Person28Schema: DescMessage = messageDesc<Person28>(file_bigprotos_example2_proto, 35, [])

//@InteropV2[ArkTS]
public class Person28 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone28>
    public let socialAccounts: RepeatedField<SocialAccount28>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone28> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount28> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person28>(Person28Schema, this)
    }

    public static func empty(): Person28 { Person28() }
}
//@InteropV2[ArkTS]
public func Person28Unpack(bytes: Array<Byte>): Person28 {
    fromBinary<Person28>(Person28Schema, bytes /*tomsg*/)
}

public let Phone28Schema: DescMessage = messageDesc<Phone28>(file_bigprotos_example2_proto, 36, [])

//@InteropV2[ArkTS]
public class Phone28 <: Message {
    public var phoneType: Int32/*PhoneType28*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType28*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone28>(Phone28Schema, this)
    }

    public static func empty(): Phone28 { Phone28() }
}
//@InteropV2[ArkTS]
public func Phone28Unpack(bytes: Array<Byte>): Phone28 {
    fromBinary<Phone28>(Phone28Schema, bytes /*tomsg*/)
}

public let SocialAccount28Schema: DescMessage = messageDesc<SocialAccount28>(file_bigprotos_example2_proto, 37, [])

//@InteropV2[ArkTS]
public class SocialAccount28 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount28>(SocialAccount28Schema, this)
    }

    public static func empty(): SocialAccount28 { SocialAccount28() }
}
//@InteropV2[ArkTS]
public func SocialAccount28Unpack(bytes: Array<Byte>): SocialAccount28 {
    fromBinary<SocialAccount28>(SocialAccount28Schema, bytes /*tomsg*/)
}

public type Example28_Kind28 = Int32
//@InteropV2[ArkTS] //enum value
public const Example28_Kind28__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example28 <: Message {
    public init(){}
}

public let A28Schema: DescMessage = messageDesc<A28>(file_bigprotos_example2_proto, 39, [])

//@InteropV2[ArkTS]
public class A28 <: Message {
    public let kind: RepeatedField<Int32/*Kind28*/>

    public init(
        kind!: RepeatedField<Int32/*Kind28*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A28>(A28Schema, this)
    }

    public static func empty(): A28 { A28() }
}
//@InteropV2[ArkTS]
public func A28Unpack(bytes: Array<Byte>): A28 {
    fromBinary<A28>(A28Schema, bytes /*tomsg*/)
}

public let Person29Schema: DescMessage = messageDesc<Person29>(file_bigprotos_example2_proto, 40, [])

//@InteropV2[ArkTS]
public class Person29 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone29>
    public let socialAccounts: RepeatedField<SocialAccount29>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone29> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount29> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person29>(Person29Schema, this)
    }

    public static func empty(): Person29 { Person29() }
}
//@InteropV2[ArkTS]
public func Person29Unpack(bytes: Array<Byte>): Person29 {
    fromBinary<Person29>(Person29Schema, bytes /*tomsg*/)
}

public let Phone29Schema: DescMessage = messageDesc<Phone29>(file_bigprotos_example2_proto, 41, [])

//@InteropV2[ArkTS]
public class Phone29 <: Message {
    public var phoneType: Int32/*PhoneType29*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType29*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone29>(Phone29Schema, this)
    }

    public static func empty(): Phone29 { Phone29() }
}
//@InteropV2[ArkTS]
public func Phone29Unpack(bytes: Array<Byte>): Phone29 {
    fromBinary<Phone29>(Phone29Schema, bytes /*tomsg*/)
}

public let SocialAccount29Schema: DescMessage = messageDesc<SocialAccount29>(file_bigprotos_example2_proto, 42, [])

//@InteropV2[ArkTS]
public class SocialAccount29 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount29>(SocialAccount29Schema, this)
    }

    public static func empty(): SocialAccount29 { SocialAccount29() }
}
//@InteropV2[ArkTS]
public func SocialAccount29Unpack(bytes: Array<Byte>): SocialAccount29 {
    fromBinary<SocialAccount29>(SocialAccount29Schema, bytes /*tomsg*/)
}

public type Example29_Kind29 = Int32
//@InteropV2[ArkTS] //enum value
public const Example29_Kind29__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example29 <: Message {
    public init(){}
}

public let A29Schema: DescMessage = messageDesc<A29>(file_bigprotos_example2_proto, 44, [])

//@InteropV2[ArkTS]
public class A29 <: Message {
    public let kind: RepeatedField<Int32/*Kind29*/>

    public init(
        kind!: RepeatedField<Int32/*Kind29*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A29>(A29Schema, this)
    }

    public static func empty(): A29 { A29() }
}
//@InteropV2[ArkTS]
public func A29Unpack(bytes: Array<Byte>): A29 {
    fromBinary<A29>(A29Schema, bytes /*tomsg*/)
}

public let Person210Schema: DescMessage = messageDesc<Person210>(file_bigprotos_example2_proto, 45, [])

//@InteropV2[ArkTS]
public class Person210 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone210>
    public let socialAccounts: RepeatedField<SocialAccount210>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone210> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount210> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person210>(Person210Schema, this)
    }

    public static func empty(): Person210 { Person210() }
}
//@InteropV2[ArkTS]
public func Person210Unpack(bytes: Array<Byte>): Person210 {
    fromBinary<Person210>(Person210Schema, bytes /*tomsg*/)
}

public let Phone210Schema: DescMessage = messageDesc<Phone210>(file_bigprotos_example2_proto, 46, [])

//@InteropV2[ArkTS]
public class Phone210 <: Message {
    public var phoneType: Int32/*PhoneType210*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType210*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone210>(Phone210Schema, this)
    }

    public static func empty(): Phone210 { Phone210() }
}
//@InteropV2[ArkTS]
public func Phone210Unpack(bytes: Array<Byte>): Phone210 {
    fromBinary<Phone210>(Phone210Schema, bytes /*tomsg*/)
}

public let SocialAccount210Schema: DescMessage = messageDesc<SocialAccount210>(file_bigprotos_example2_proto, 47, [])

//@InteropV2[ArkTS]
public class SocialAccount210 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }
    public func pack(): Array<Byte>{
        toBinary<SocialAccount210>(SocialAccount210Schema, this)
    }

    public static func empty(): SocialAccount210 { SocialAccount210() }
}
//@InteropV2[ArkTS]
public func SocialAccount210Unpack(bytes: Array<Byte>): SocialAccount210 {
    fromBinary<SocialAccount210>(SocialAccount210Schema, bytes /*tomsg*/)
}

public type Example210_Kind210 = Int32
//@InteropV2[ArkTS] //enum value
public const Example210_Kind210__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example210 <: Message {
    public init(){}
}

public let A210Schema: DescMessage = messageDesc<A210>(file_bigprotos_example2_proto, 49, [])

//@InteropV2[ArkTS]
public class A210 <: Message {
    public let kind: RepeatedField<Int32/*Kind210*/>

    public init(
        kind!: RepeatedField<Int32/*Kind210*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A210>(A210Schema, this)
    }

    public static func empty(): A210 { A210() }
}
//@InteropV2[ArkTS]
public func A210Unpack(bytes: Array<Byte>): A210 {
    fromBinary<A210>(A210Schema, bytes /*tomsg*/)
}

public type PhoneType21 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType21__MOBILE210: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType21__HOME121: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType21__WORK221: Int32 = 2

public type Kind21 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind21__KA21: Int32 = 0

public type PhoneType22 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType22__MOBILE220: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType22__HOME122: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType22__WORK222: Int32 = 2

public type Kind22 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind22__KA22: Int32 = 0

public type PhoneType23 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType23__MOBILE230: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType23__HOME123: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType23__WORK223: Int32 = 2

public type Kind23 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind23__KA23: Int32 = 0

public type PhoneType24 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType24__MOBILE240: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType24__HOME124: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType24__WORK224: Int32 = 2

public type Kind24 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind24__KA24: Int32 = 0

public type PhoneType25 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType25__MOBILE250: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType25__HOME125: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType25__WORK225: Int32 = 2

public type Kind25 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind25__KA25: Int32 = 0

public type PhoneType26 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType26__MOBILE260: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType26__HOME126: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType26__WORK226: Int32 = 2

public type Kind26 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind26__KA26: Int32 = 0

public type PhoneType27 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType27__MOBILE270: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType27__HOME127: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType27__WORK227: Int32 = 2

public type Kind27 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind27__KA27: Int32 = 0

public type PhoneType28 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType28__MOBILE280: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType28__HOME128: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType28__WORK228: Int32 = 2

public type Kind28 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind28__KA28: Int32 = 0

public type PhoneType29 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType29__MOBILE290: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType29__HOME129: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType29__WORK229: Int32 = 2

public type Kind29 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind29__KA29: Int32 = 0

public type PhoneType210 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType210__MOBILE2100: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType210__HOME1210: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType210__WORK2210: Int32 = 2

public type Kind210 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind210__KA210: Int32 = 0
