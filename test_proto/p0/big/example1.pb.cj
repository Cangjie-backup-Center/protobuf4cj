package p0.big

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_bigprotos_example1_proto: DescFile = fileDesc("ChhiaWdwcm90b3MvZXhhbXBsZTEucHJvdG8SBnAwLmJpZyKvAgoIUGVyc29uMTESEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTExUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDExUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjExLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTExEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxMVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTESEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxMSIPCgZLaW5kMTESBQoBQRAAIikKA0ExMRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxMVIEa2luZCKvAgoIUGVyc29uMTISEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTEyUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDEyUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjEyLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTEyEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxMlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTISEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxMiIPCgZLaW5kMTISBQoBQRAAIikKA0ExMhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxMlIEa2luZCKvAgoIUGVyc29uMTMSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTEzUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDEzUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjEzLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTEzEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxM1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTMSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxMyIPCgZLaW5kMTMSBQoBQRAAIikKA0ExMxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxM1IEa2luZCKvAgoIUGVyc29uMTQSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTE0UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDE0Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjE0LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTE0EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxNFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTQSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxNCIPCgZLaW5kMTQSBQoBQRAAIikKA0ExNBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxNFIEa2luZCKvAgoIUGVyc29uMTUSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTE1UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDE1Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjE1LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTE1EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxNVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTUSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxNSIPCgZLaW5kMTUSBQoBQRAAIikKA0ExNRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxNVIEa2luZCKvAgoIUGVyc29uMTYSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTE2UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDE2Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjE2LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTE2EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxNlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTYSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxNiIPCgZLaW5kMTYSBQoBQRAAIikKA0ExNhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxNlIEa2luZCKvAgoIUGVyc29uMTcSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTE3UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDE3Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjE3LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTE3EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxN1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTcSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxNyIPCgZLaW5kMTcSBQoBQRAAIikKA0ExNxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxN1IEa2luZCKvAgoIUGVyc29uMTgSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTE4UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDE4Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjE4LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTE4EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxOFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTgSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxOCIPCgZLaW5kMTgSBQoBQRAAIikKA0ExOBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxOFIEa2luZCKvAgoIUGVyc29uMTkSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTE5UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDE5Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjE5LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTE5EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGUxOVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50MTkSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGUxOSIPCgZLaW5kMTkSBQoBQRAAIikKA0ExORIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQxOVIEa2luZCKzAgoJUGVyc29uMTEwEhIKBG5hbWUYASABKAlSBG5hbWUSDgoCaWQYAiABKAVSAmlkEhQKBWVtYWlsGAMgASgJUgVlbWFpbBIoCgZwaG9uZXMYBCADKAsyEC5wMC5iaWcuUGhvbmUxMTBSBnBob25lcxJACg5zb2NpYWxBY2NvdW50cxgFIAMoCzIYLnAwLmJpZy5Tb2NpYWxBY2NvdW50MTEwUg5zb2NpYWxBY2NvdW50cxJBCgphc3NvY2lhdGVzGAYgAygLMiEucDAuYmlnLlBlcnNvbjExMC5Bc3NvY2lhdGVzRW50cnlSCmFzc29jaWF0ZXMaPQoPQXNzb2NpYXRlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAEiYAoIUGhvbmUxMTASMgoJcGhvbmVUeXBlGAEgASgOMhQucDAuYmlnLlBob25lVHlwZTExMFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJJChBTb2NpYWxBY2NvdW50MTEwEhAKAnFxGAEgASgJSABSAnFxEhgKBndlY2hhdBgCIAEoCUgAUgZ3ZWNoYXRCCQoHYWNjb3VudCIeCgpFeGFtcGxlMTEwIhAKB0tpbmQxMTASBQoBQRAAIisKBEExMTASIwoEa2luZBgBIAMoDjIPLnAwLmJpZy5LaW5kMTEwUgRraW5kKjYKC1Bob25lVHlwZTExEg0KCU1PQklMRTExMBAAEgsKB0hPTUUxMTEQARILCgdXT1JLMjExEAIqEgoGS2luZDExEggKBEtBMTEQACo2CgtQaG9uZVR5cGUxMhINCglNT0JJTEUxMjAQABILCgdIT01FMTEyEAESCwoHV09SSzIxMhACKhIKBktpbmQxMhIICgRLQTEyEAAqNgoLUGhvbmVUeXBlMTMSDQoJTU9CSUxFMTMwEAASCwoHSE9NRTExMxABEgsKB1dPUksyMTMQAioSCgZLaW5kMTMSCAoES0ExMxAAKjYKC1Bob25lVHlwZTE0Eg0KCU1PQklMRTE0MBAAEgsKB0hPTUUxMTQQARILCgdXT1JLMjE0EAIqEgoGS2luZDE0EggKBEtBMTQQACo2CgtQaG9uZVR5cGUxNRINCglNT0JJTEUxNTAQABILCgdIT01FMTE1EAESCwoHV09SSzIxNRACKhIKBktpbmQxNRIICgRLQTE1EAAqNgoLUGhvbmVUeXBlMTYSDQoJTU9CSUxFMTYwEAASCwoHSE9NRTExNhABEgsKB1dPUksyMTYQAioSCgZLaW5kMTYSCAoES0ExNhAAKjYKC1Bob25lVHlwZTE3Eg0KCU1PQklMRTE3MBAAEgsKB0hPTUUxMTcQARILCgdXT1JLMjE3EAIqEgoGS2luZDE3EggKBEtBMTcQACo2CgtQaG9uZVR5cGUxOBINCglNT0JJTEUxODAQABILCgdIT01FMTE4EAESCwoHV09SSzIxOBACKhIKBktpbmQxOBIICgRLQTE4EAAqNgoLUGhvbmVUeXBlMTkSDQoJTU9CSUxFMTkwEAASCwoHSE9NRTExORABEgsKB1dPUksyMTkQAioSCgZLaW5kMTkSCAoES0ExORAAKjoKDFBob25lVHlwZTExMBIOCgpNT0JJTEUxMTAwEAASDAoISE9NRTExMTAQARIMCghXT1JLMjExMBACKhQKB0tpbmQxMTASCQoFS0ExMTAQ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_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-CxAKDAoFBA8CAgMSA34TFAoLCgQEDwIDEgN_BCAKDAoFBA8CAwQSA38EDAoMCgUEDwIDBhIDfw0UCgwKBQQPAgMBEgN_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_AQDDAQEKCwoDBBcBEgS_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_QEEHgoNCgUEHwIABhIE_QEEDwoNCgUEHwIAARIE_QEQGQoNCgUEHwIAAxIE_QEcHQoMCgQEHwIBEgT-AQQbCg0KBQQfAgEFEgT-AQQKCg0KBQQfAgEBEgT-AQsWCg0KBQQfAgEDEgT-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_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-wIEEQoNCgUFEgIBARIE-wIEDAoNCgUFEgIBAhIE-wIPEAoMCgQFEgICEgT8AgQRCg0KBQUSAgIBEgT8AgQMCg0KBQUSAgICEgT8Ag8QCgwKAgQvEgb_AgCEAwEKCwoDBC8BEgT_AggYCg4KBAQvCAASBoADBIMDBQoNCgUELwgAARIEgAMKEQoMCgQELwIAEgSBAwgWCg0KBQQvAgAFEgSBAwgOCg0KBQQvAgABEgSBAw8RCg0KBQQvAgADEgSBAxQVCgwKBAQvAgESBIIDCBoKDQoFBC8CAQUSBIIDCA4KDQoFBC8CAQESBIIDDxUKDQoFBC8CAQMSBIIDGBkKDAoCBDASBocDAIsDAQoLCgMEMAESBIcDCBIKDgoEBDAEABIGiAMCigMDCg0KBQQwBAABEgSIAwcOCg4KBgQwBAACABIEiQMECgoPCgcEMAQAAgABEgSJAwQFCg8KBwQwBAACAAISBIkDCAkKDAoCBDESBo0DAI8DAQoLCgMEMQESBI0DCAwKDAoEBDECABIEjgMEHgoNCgUEMQIABBIEjgMEDAoNCgUEMQIABhIEjgMNFAoNCgUEMQIAARIEjgMVGQoNCgUEMQIAAxIEjgMcHQoMCgIFExIGkAMAkgMBCgsKAwUTARIEkAMFDAoMCgQFEwIAEgSRAwQOCg0KBQUTAgABEgSRAwQJCg0KBQUTAgACEgSRAwwNYgZwcm90bzM", [])

public let Person11Schema: DescMessage = messageDesc<Person11>(file_bigprotos_example1_proto, 0, [])

//@InteropV2[ArkTS]
public class Person11 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone11>
    public let socialAccounts: RepeatedField<SocialAccount11>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone11> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount11> = RepeatedField(),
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
        toBinary<Person11>(Person11Schema, this)
    }

    public static func empty(): Person11 { Person11() }
}
//@InteropV2[ArkTS]
public func Person11Unpack(bytes: Array<Byte>): Person11 {
    fromBinary<Person11>(Person11Schema, bytes /*tomsg*/)
}

public let Phone11Schema: DescMessage = messageDesc<Phone11>(file_bigprotos_example1_proto, 1, [])

//@InteropV2[ArkTS]
public class Phone11 <: Message {
    public var phoneType: Int32/*PhoneType11*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType11*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone11>(Phone11Schema, this)
    }

    public static func empty(): Phone11 { Phone11() }
}
//@InteropV2[ArkTS]
public func Phone11Unpack(bytes: Array<Byte>): Phone11 {
    fromBinary<Phone11>(Phone11Schema, bytes /*tomsg*/)
}

public let SocialAccount11Schema: DescMessage = messageDesc<SocialAccount11>(file_bigprotos_example1_proto, 2, [])

//@InteropV2[ArkTS]
public class SocialAccount11 <: Message {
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
        toBinary<SocialAccount11>(SocialAccount11Schema, this)
    }

    public static func empty(): SocialAccount11 { SocialAccount11() }
}
//@InteropV2[ArkTS]
public func SocialAccount11Unpack(bytes: Array<Byte>): SocialAccount11 {
    fromBinary<SocialAccount11>(SocialAccount11Schema, bytes /*tomsg*/)
}

public type Example11_Kind11 = Int32
//@InteropV2[ArkTS] //enum value
public const Example11_Kind11__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example11 <: Message {
    public init(){}
}

public let A11Schema: DescMessage = messageDesc<A11>(file_bigprotos_example1_proto, 4, [])

//@InteropV2[ArkTS]
public class A11 <: Message {
    public let kind: RepeatedField<Int32/*Kind11*/>

    public init(
        kind!: RepeatedField<Int32/*Kind11*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A11>(A11Schema, this)
    }

    public static func empty(): A11 { A11() }
}
//@InteropV2[ArkTS]
public func A11Unpack(bytes: Array<Byte>): A11 {
    fromBinary<A11>(A11Schema, bytes /*tomsg*/)
}

public let Person12Schema: DescMessage = messageDesc<Person12>(file_bigprotos_example1_proto, 5, [])

//@InteropV2[ArkTS]
public class Person12 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone12>
    public let socialAccounts: RepeatedField<SocialAccount12>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone12> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount12> = RepeatedField(),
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
        toBinary<Person12>(Person12Schema, this)
    }

    public static func empty(): Person12 { Person12() }
}
//@InteropV2[ArkTS]
public func Person12Unpack(bytes: Array<Byte>): Person12 {
    fromBinary<Person12>(Person12Schema, bytes /*tomsg*/)
}

public let Phone12Schema: DescMessage = messageDesc<Phone12>(file_bigprotos_example1_proto, 6, [])

//@InteropV2[ArkTS]
public class Phone12 <: Message {
    public var phoneType: Int32/*PhoneType12*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType12*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone12>(Phone12Schema, this)
    }

    public static func empty(): Phone12 { Phone12() }
}
//@InteropV2[ArkTS]
public func Phone12Unpack(bytes: Array<Byte>): Phone12 {
    fromBinary<Phone12>(Phone12Schema, bytes /*tomsg*/)
}

public let SocialAccount12Schema: DescMessage = messageDesc<SocialAccount12>(file_bigprotos_example1_proto, 7, [])

//@InteropV2[ArkTS]
public class SocialAccount12 <: Message {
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
        toBinary<SocialAccount12>(SocialAccount12Schema, this)
    }

    public static func empty(): SocialAccount12 { SocialAccount12() }
}
//@InteropV2[ArkTS]
public func SocialAccount12Unpack(bytes: Array<Byte>): SocialAccount12 {
    fromBinary<SocialAccount12>(SocialAccount12Schema, bytes /*tomsg*/)
}

public type Example12_Kind12 = Int32
//@InteropV2[ArkTS] //enum value
public const Example12_Kind12__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example12 <: Message {
    public init(){}
}

public let A12Schema: DescMessage = messageDesc<A12>(file_bigprotos_example1_proto, 9, [])

//@InteropV2[ArkTS]
public class A12 <: Message {
    public let kind: RepeatedField<Int32/*Kind12*/>

    public init(
        kind!: RepeatedField<Int32/*Kind12*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A12>(A12Schema, this)
    }

    public static func empty(): A12 { A12() }
}
//@InteropV2[ArkTS]
public func A12Unpack(bytes: Array<Byte>): A12 {
    fromBinary<A12>(A12Schema, bytes /*tomsg*/)
}

public let Person13Schema: DescMessage = messageDesc<Person13>(file_bigprotos_example1_proto, 10, [])

//@InteropV2[ArkTS]
public class Person13 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone13>
    public let socialAccounts: RepeatedField<SocialAccount13>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone13> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount13> = RepeatedField(),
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
        toBinary<Person13>(Person13Schema, this)
    }

    public static func empty(): Person13 { Person13() }
}
//@InteropV2[ArkTS]
public func Person13Unpack(bytes: Array<Byte>): Person13 {
    fromBinary<Person13>(Person13Schema, bytes /*tomsg*/)
}

public let Phone13Schema: DescMessage = messageDesc<Phone13>(file_bigprotos_example1_proto, 11, [])

//@InteropV2[ArkTS]
public class Phone13 <: Message {
    public var phoneType: Int32/*PhoneType13*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType13*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone13>(Phone13Schema, this)
    }

    public static func empty(): Phone13 { Phone13() }
}
//@InteropV2[ArkTS]
public func Phone13Unpack(bytes: Array<Byte>): Phone13 {
    fromBinary<Phone13>(Phone13Schema, bytes /*tomsg*/)
}

public let SocialAccount13Schema: DescMessage = messageDesc<SocialAccount13>(file_bigprotos_example1_proto, 12, [])

//@InteropV2[ArkTS]
public class SocialAccount13 <: Message {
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
        toBinary<SocialAccount13>(SocialAccount13Schema, this)
    }

    public static func empty(): SocialAccount13 { SocialAccount13() }
}
//@InteropV2[ArkTS]
public func SocialAccount13Unpack(bytes: Array<Byte>): SocialAccount13 {
    fromBinary<SocialAccount13>(SocialAccount13Schema, bytes /*tomsg*/)
}

public type Example13_Kind13 = Int32
//@InteropV2[ArkTS] //enum value
public const Example13_Kind13__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example13 <: Message {
    public init(){}
}

public let A13Schema: DescMessage = messageDesc<A13>(file_bigprotos_example1_proto, 14, [])

//@InteropV2[ArkTS]
public class A13 <: Message {
    public let kind: RepeatedField<Int32/*Kind13*/>

    public init(
        kind!: RepeatedField<Int32/*Kind13*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A13>(A13Schema, this)
    }

    public static func empty(): A13 { A13() }
}
//@InteropV2[ArkTS]
public func A13Unpack(bytes: Array<Byte>): A13 {
    fromBinary<A13>(A13Schema, bytes /*tomsg*/)
}

public let Person14Schema: DescMessage = messageDesc<Person14>(file_bigprotos_example1_proto, 15, [])

//@InteropV2[ArkTS]
public class Person14 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone14>
    public let socialAccounts: RepeatedField<SocialAccount14>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone14> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount14> = RepeatedField(),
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
        toBinary<Person14>(Person14Schema, this)
    }

    public static func empty(): Person14 { Person14() }
}
//@InteropV2[ArkTS]
public func Person14Unpack(bytes: Array<Byte>): Person14 {
    fromBinary<Person14>(Person14Schema, bytes /*tomsg*/)
}

public let Phone14Schema: DescMessage = messageDesc<Phone14>(file_bigprotos_example1_proto, 16, [])

//@InteropV2[ArkTS]
public class Phone14 <: Message {
    public var phoneType: Int32/*PhoneType14*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType14*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone14>(Phone14Schema, this)
    }

    public static func empty(): Phone14 { Phone14() }
}
//@InteropV2[ArkTS]
public func Phone14Unpack(bytes: Array<Byte>): Phone14 {
    fromBinary<Phone14>(Phone14Schema, bytes /*tomsg*/)
}

public let SocialAccount14Schema: DescMessage = messageDesc<SocialAccount14>(file_bigprotos_example1_proto, 17, [])

//@InteropV2[ArkTS]
public class SocialAccount14 <: Message {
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
        toBinary<SocialAccount14>(SocialAccount14Schema, this)
    }

    public static func empty(): SocialAccount14 { SocialAccount14() }
}
//@InteropV2[ArkTS]
public func SocialAccount14Unpack(bytes: Array<Byte>): SocialAccount14 {
    fromBinary<SocialAccount14>(SocialAccount14Schema, bytes /*tomsg*/)
}

public type Example14_Kind14 = Int32
//@InteropV2[ArkTS] //enum value
public const Example14_Kind14__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example14 <: Message {
    public init(){}
}

public let A14Schema: DescMessage = messageDesc<A14>(file_bigprotos_example1_proto, 19, [])

//@InteropV2[ArkTS]
public class A14 <: Message {
    public let kind: RepeatedField<Int32/*Kind14*/>

    public init(
        kind!: RepeatedField<Int32/*Kind14*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A14>(A14Schema, this)
    }

    public static func empty(): A14 { A14() }
}
//@InteropV2[ArkTS]
public func A14Unpack(bytes: Array<Byte>): A14 {
    fromBinary<A14>(A14Schema, bytes /*tomsg*/)
}

public let Person15Schema: DescMessage = messageDesc<Person15>(file_bigprotos_example1_proto, 20, [])

//@InteropV2[ArkTS]
public class Person15 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone15>
    public let socialAccounts: RepeatedField<SocialAccount15>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone15> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount15> = RepeatedField(),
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
        toBinary<Person15>(Person15Schema, this)
    }

    public static func empty(): Person15 { Person15() }
}
//@InteropV2[ArkTS]
public func Person15Unpack(bytes: Array<Byte>): Person15 {
    fromBinary<Person15>(Person15Schema, bytes /*tomsg*/)
}

public let Phone15Schema: DescMessage = messageDesc<Phone15>(file_bigprotos_example1_proto, 21, [])

//@InteropV2[ArkTS]
public class Phone15 <: Message {
    public var phoneType: Int32/*PhoneType15*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType15*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone15>(Phone15Schema, this)
    }

    public static func empty(): Phone15 { Phone15() }
}
//@InteropV2[ArkTS]
public func Phone15Unpack(bytes: Array<Byte>): Phone15 {
    fromBinary<Phone15>(Phone15Schema, bytes /*tomsg*/)
}

public let SocialAccount15Schema: DescMessage = messageDesc<SocialAccount15>(file_bigprotos_example1_proto, 22, [])

//@InteropV2[ArkTS]
public class SocialAccount15 <: Message {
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
        toBinary<SocialAccount15>(SocialAccount15Schema, this)
    }

    public static func empty(): SocialAccount15 { SocialAccount15() }
}
//@InteropV2[ArkTS]
public func SocialAccount15Unpack(bytes: Array<Byte>): SocialAccount15 {
    fromBinary<SocialAccount15>(SocialAccount15Schema, bytes /*tomsg*/)
}

public type Example15_Kind15 = Int32
//@InteropV2[ArkTS] //enum value
public const Example15_Kind15__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example15 <: Message {
    public init(){}
}

public let A15Schema: DescMessage = messageDesc<A15>(file_bigprotos_example1_proto, 24, [])

//@InteropV2[ArkTS]
public class A15 <: Message {
    public let kind: RepeatedField<Int32/*Kind15*/>

    public init(
        kind!: RepeatedField<Int32/*Kind15*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A15>(A15Schema, this)
    }

    public static func empty(): A15 { A15() }
}
//@InteropV2[ArkTS]
public func A15Unpack(bytes: Array<Byte>): A15 {
    fromBinary<A15>(A15Schema, bytes /*tomsg*/)
}

public let Person16Schema: DescMessage = messageDesc<Person16>(file_bigprotos_example1_proto, 25, [])

//@InteropV2[ArkTS]
public class Person16 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone16>
    public let socialAccounts: RepeatedField<SocialAccount16>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone16> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount16> = RepeatedField(),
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
        toBinary<Person16>(Person16Schema, this)
    }

    public static func empty(): Person16 { Person16() }
}
//@InteropV2[ArkTS]
public func Person16Unpack(bytes: Array<Byte>): Person16 {
    fromBinary<Person16>(Person16Schema, bytes /*tomsg*/)
}

public let Phone16Schema: DescMessage = messageDesc<Phone16>(file_bigprotos_example1_proto, 26, [])

//@InteropV2[ArkTS]
public class Phone16 <: Message {
    public var phoneType: Int32/*PhoneType16*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType16*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone16>(Phone16Schema, this)
    }

    public static func empty(): Phone16 { Phone16() }
}
//@InteropV2[ArkTS]
public func Phone16Unpack(bytes: Array<Byte>): Phone16 {
    fromBinary<Phone16>(Phone16Schema, bytes /*tomsg*/)
}

public let SocialAccount16Schema: DescMessage = messageDesc<SocialAccount16>(file_bigprotos_example1_proto, 27, [])

//@InteropV2[ArkTS]
public class SocialAccount16 <: Message {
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
        toBinary<SocialAccount16>(SocialAccount16Schema, this)
    }

    public static func empty(): SocialAccount16 { SocialAccount16() }
}
//@InteropV2[ArkTS]
public func SocialAccount16Unpack(bytes: Array<Byte>): SocialAccount16 {
    fromBinary<SocialAccount16>(SocialAccount16Schema, bytes /*tomsg*/)
}

public type Example16_Kind16 = Int32
//@InteropV2[ArkTS] //enum value
public const Example16_Kind16__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example16 <: Message {
    public init(){}
}

public let A16Schema: DescMessage = messageDesc<A16>(file_bigprotos_example1_proto, 29, [])

//@InteropV2[ArkTS]
public class A16 <: Message {
    public let kind: RepeatedField<Int32/*Kind16*/>

    public init(
        kind!: RepeatedField<Int32/*Kind16*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A16>(A16Schema, this)
    }

    public static func empty(): A16 { A16() }
}
//@InteropV2[ArkTS]
public func A16Unpack(bytes: Array<Byte>): A16 {
    fromBinary<A16>(A16Schema, bytes /*tomsg*/)
}

public let Person17Schema: DescMessage = messageDesc<Person17>(file_bigprotos_example1_proto, 30, [])

//@InteropV2[ArkTS]
public class Person17 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone17>
    public let socialAccounts: RepeatedField<SocialAccount17>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone17> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount17> = RepeatedField(),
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
        toBinary<Person17>(Person17Schema, this)
    }

    public static func empty(): Person17 { Person17() }
}
//@InteropV2[ArkTS]
public func Person17Unpack(bytes: Array<Byte>): Person17 {
    fromBinary<Person17>(Person17Schema, bytes /*tomsg*/)
}

public let Phone17Schema: DescMessage = messageDesc<Phone17>(file_bigprotos_example1_proto, 31, [])

//@InteropV2[ArkTS]
public class Phone17 <: Message {
    public var phoneType: Int32/*PhoneType17*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType17*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone17>(Phone17Schema, this)
    }

    public static func empty(): Phone17 { Phone17() }
}
//@InteropV2[ArkTS]
public func Phone17Unpack(bytes: Array<Byte>): Phone17 {
    fromBinary<Phone17>(Phone17Schema, bytes /*tomsg*/)
}

public let SocialAccount17Schema: DescMessage = messageDesc<SocialAccount17>(file_bigprotos_example1_proto, 32, [])

//@InteropV2[ArkTS]
public class SocialAccount17 <: Message {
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
        toBinary<SocialAccount17>(SocialAccount17Schema, this)
    }

    public static func empty(): SocialAccount17 { SocialAccount17() }
}
//@InteropV2[ArkTS]
public func SocialAccount17Unpack(bytes: Array<Byte>): SocialAccount17 {
    fromBinary<SocialAccount17>(SocialAccount17Schema, bytes /*tomsg*/)
}

public type Example17_Kind17 = Int32
//@InteropV2[ArkTS] //enum value
public const Example17_Kind17__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example17 <: Message {
    public init(){}
}

public let A17Schema: DescMessage = messageDesc<A17>(file_bigprotos_example1_proto, 34, [])

//@InteropV2[ArkTS]
public class A17 <: Message {
    public let kind: RepeatedField<Int32/*Kind17*/>

    public init(
        kind!: RepeatedField<Int32/*Kind17*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A17>(A17Schema, this)
    }

    public static func empty(): A17 { A17() }
}
//@InteropV2[ArkTS]
public func A17Unpack(bytes: Array<Byte>): A17 {
    fromBinary<A17>(A17Schema, bytes /*tomsg*/)
}

public let Person18Schema: DescMessage = messageDesc<Person18>(file_bigprotos_example1_proto, 35, [])

//@InteropV2[ArkTS]
public class Person18 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone18>
    public let socialAccounts: RepeatedField<SocialAccount18>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone18> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount18> = RepeatedField(),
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
        toBinary<Person18>(Person18Schema, this)
    }

    public static func empty(): Person18 { Person18() }
}
//@InteropV2[ArkTS]
public func Person18Unpack(bytes: Array<Byte>): Person18 {
    fromBinary<Person18>(Person18Schema, bytes /*tomsg*/)
}

public let Phone18Schema: DescMessage = messageDesc<Phone18>(file_bigprotos_example1_proto, 36, [])

//@InteropV2[ArkTS]
public class Phone18 <: Message {
    public var phoneType: Int32/*PhoneType18*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType18*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone18>(Phone18Schema, this)
    }

    public static func empty(): Phone18 { Phone18() }
}
//@InteropV2[ArkTS]
public func Phone18Unpack(bytes: Array<Byte>): Phone18 {
    fromBinary<Phone18>(Phone18Schema, bytes /*tomsg*/)
}

public let SocialAccount18Schema: DescMessage = messageDesc<SocialAccount18>(file_bigprotos_example1_proto, 37, [])

//@InteropV2[ArkTS]
public class SocialAccount18 <: Message {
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
        toBinary<SocialAccount18>(SocialAccount18Schema, this)
    }

    public static func empty(): SocialAccount18 { SocialAccount18() }
}
//@InteropV2[ArkTS]
public func SocialAccount18Unpack(bytes: Array<Byte>): SocialAccount18 {
    fromBinary<SocialAccount18>(SocialAccount18Schema, bytes /*tomsg*/)
}

public type Example18_Kind18 = Int32
//@InteropV2[ArkTS] //enum value
public const Example18_Kind18__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example18 <: Message {
    public init(){}
}

public let A18Schema: DescMessage = messageDesc<A18>(file_bigprotos_example1_proto, 39, [])

//@InteropV2[ArkTS]
public class A18 <: Message {
    public let kind: RepeatedField<Int32/*Kind18*/>

    public init(
        kind!: RepeatedField<Int32/*Kind18*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A18>(A18Schema, this)
    }

    public static func empty(): A18 { A18() }
}
//@InteropV2[ArkTS]
public func A18Unpack(bytes: Array<Byte>): A18 {
    fromBinary<A18>(A18Schema, bytes /*tomsg*/)
}

public let Person19Schema: DescMessage = messageDesc<Person19>(file_bigprotos_example1_proto, 40, [])

//@InteropV2[ArkTS]
public class Person19 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone19>
    public let socialAccounts: RepeatedField<SocialAccount19>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone19> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount19> = RepeatedField(),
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
        toBinary<Person19>(Person19Schema, this)
    }

    public static func empty(): Person19 { Person19() }
}
//@InteropV2[ArkTS]
public func Person19Unpack(bytes: Array<Byte>): Person19 {
    fromBinary<Person19>(Person19Schema, bytes /*tomsg*/)
}

public let Phone19Schema: DescMessage = messageDesc<Phone19>(file_bigprotos_example1_proto, 41, [])

//@InteropV2[ArkTS]
public class Phone19 <: Message {
    public var phoneType: Int32/*PhoneType19*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType19*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone19>(Phone19Schema, this)
    }

    public static func empty(): Phone19 { Phone19() }
}
//@InteropV2[ArkTS]
public func Phone19Unpack(bytes: Array<Byte>): Phone19 {
    fromBinary<Phone19>(Phone19Schema, bytes /*tomsg*/)
}

public let SocialAccount19Schema: DescMessage = messageDesc<SocialAccount19>(file_bigprotos_example1_proto, 42, [])

//@InteropV2[ArkTS]
public class SocialAccount19 <: Message {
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
        toBinary<SocialAccount19>(SocialAccount19Schema, this)
    }

    public static func empty(): SocialAccount19 { SocialAccount19() }
}
//@InteropV2[ArkTS]
public func SocialAccount19Unpack(bytes: Array<Byte>): SocialAccount19 {
    fromBinary<SocialAccount19>(SocialAccount19Schema, bytes /*tomsg*/)
}

public type Example19_Kind19 = Int32
//@InteropV2[ArkTS] //enum value
public const Example19_Kind19__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example19 <: Message {
    public init(){}
}

public let A19Schema: DescMessage = messageDesc<A19>(file_bigprotos_example1_proto, 44, [])

//@InteropV2[ArkTS]
public class A19 <: Message {
    public let kind: RepeatedField<Int32/*Kind19*/>

    public init(
        kind!: RepeatedField<Int32/*Kind19*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A19>(A19Schema, this)
    }

    public static func empty(): A19 { A19() }
}
//@InteropV2[ArkTS]
public func A19Unpack(bytes: Array<Byte>): A19 {
    fromBinary<A19>(A19Schema, bytes /*tomsg*/)
}

public let Person110Schema: DescMessage = messageDesc<Person110>(file_bigprotos_example1_proto, 45, [])

//@InteropV2[ArkTS]
public class Person110 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone110>
    public let socialAccounts: RepeatedField<SocialAccount110>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone110> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount110> = RepeatedField(),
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
        toBinary<Person110>(Person110Schema, this)
    }

    public static func empty(): Person110 { Person110() }
}
//@InteropV2[ArkTS]
public func Person110Unpack(bytes: Array<Byte>): Person110 {
    fromBinary<Person110>(Person110Schema, bytes /*tomsg*/)
}

public let Phone110Schema: DescMessage = messageDesc<Phone110>(file_bigprotos_example1_proto, 46, [])

//@InteropV2[ArkTS]
public class Phone110 <: Message {
    public var phoneType: Int32/*PhoneType110*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType110*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone110>(Phone110Schema, this)
    }

    public static func empty(): Phone110 { Phone110() }
}
//@InteropV2[ArkTS]
public func Phone110Unpack(bytes: Array<Byte>): Phone110 {
    fromBinary<Phone110>(Phone110Schema, bytes /*tomsg*/)
}

public let SocialAccount110Schema: DescMessage = messageDesc<SocialAccount110>(file_bigprotos_example1_proto, 47, [])

//@InteropV2[ArkTS]
public class SocialAccount110 <: Message {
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
        toBinary<SocialAccount110>(SocialAccount110Schema, this)
    }

    public static func empty(): SocialAccount110 { SocialAccount110() }
}
//@InteropV2[ArkTS]
public func SocialAccount110Unpack(bytes: Array<Byte>): SocialAccount110 {
    fromBinary<SocialAccount110>(SocialAccount110Schema, bytes /*tomsg*/)
}

public type Example110_Kind110 = Int32
//@InteropV2[ArkTS] //enum value
public const Example110_Kind110__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example110 <: Message {
    public init(){}
}

public let A110Schema: DescMessage = messageDesc<A110>(file_bigprotos_example1_proto, 49, [])

//@InteropV2[ArkTS]
public class A110 <: Message {
    public let kind: RepeatedField<Int32/*Kind110*/>

    public init(
        kind!: RepeatedField<Int32/*Kind110*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A110>(A110Schema, this)
    }

    public static func empty(): A110 { A110() }
}
//@InteropV2[ArkTS]
public func A110Unpack(bytes: Array<Byte>): A110 {
    fromBinary<A110>(A110Schema, bytes /*tomsg*/)
}

public type PhoneType11 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType11__MOBILE110: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType11__HOME111: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType11__WORK211: Int32 = 2

public type Kind11 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind11__KA11: Int32 = 0

public type PhoneType12 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType12__MOBILE120: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType12__HOME112: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType12__WORK212: Int32 = 2

public type Kind12 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind12__KA12: Int32 = 0

public type PhoneType13 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType13__MOBILE130: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType13__HOME113: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType13__WORK213: Int32 = 2

public type Kind13 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind13__KA13: Int32 = 0

public type PhoneType14 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType14__MOBILE140: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType14__HOME114: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType14__WORK214: Int32 = 2

public type Kind14 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind14__KA14: Int32 = 0

public type PhoneType15 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType15__MOBILE150: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType15__HOME115: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType15__WORK215: Int32 = 2

public type Kind15 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind15__KA15: Int32 = 0

public type PhoneType16 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType16__MOBILE160: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType16__HOME116: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType16__WORK216: Int32 = 2

public type Kind16 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind16__KA16: Int32 = 0

public type PhoneType17 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType17__MOBILE170: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType17__HOME117: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType17__WORK217: Int32 = 2

public type Kind17 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind17__KA17: Int32 = 0

public type PhoneType18 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType18__MOBILE180: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType18__HOME118: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType18__WORK218: Int32 = 2

public type Kind18 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind18__KA18: Int32 = 0

public type PhoneType19 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType19__MOBILE190: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType19__HOME119: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType19__WORK219: Int32 = 2

public type Kind19 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind19__KA19: Int32 = 0

public type PhoneType110 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType110__MOBILE1100: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType110__HOME1110: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType110__WORK2110: Int32 = 2

public type Kind110 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind110__KA110: Int32 = 0
