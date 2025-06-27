package p0.big

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_bigprotos_example5_proto: DescFile = fileDesc("ChhiaWdwcm90b3MvZXhhbXBsZTUucHJvdG8SBnAwLmJpZyKvAgoIUGVyc29uNTESEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTUxUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDUxUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjUxLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTUxEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1MVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTESEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1MSIPCgZLaW5kNTESBQoBQRAAIikKA0E1MRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1MVIEa2luZCKvAgoIUGVyc29uNTISEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTUyUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDUyUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjUyLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTUyEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1MlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTISEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1MiIPCgZLaW5kNTISBQoBQRAAIikKA0E1MhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1MlIEa2luZCKvAgoIUGVyc29uNTMSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTUzUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDUzUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjUzLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTUzEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1M1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTMSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1MyIPCgZLaW5kNTMSBQoBQRAAIikKA0E1MxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1M1IEa2luZCKvAgoIUGVyc29uNTQSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTU0UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDU0Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjU0LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTU0EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1NFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTQSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1NCIPCgZLaW5kNTQSBQoBQRAAIikKA0E1NBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1NFIEa2luZCKvAgoIUGVyc29uNTUSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTU1UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDU1Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjU1LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTU1EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1NVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTUSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1NSIPCgZLaW5kNTUSBQoBQRAAIikKA0E1NRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1NVIEa2luZCKvAgoIUGVyc29uNTYSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTU2UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDU2Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjU2LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTU2EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1NlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTYSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1NiIPCgZLaW5kNTYSBQoBQRAAIikKA0E1NhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1NlIEa2luZCKvAgoIUGVyc29uNTcSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTU3UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDU3Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjU3LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTU3EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1N1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTcSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1NyIPCgZLaW5kNTcSBQoBQRAAIikKA0E1NxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1N1IEa2luZCKvAgoIUGVyc29uNTgSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTU4UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDU4Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjU4LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTU4EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1OFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTgSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1OCIPCgZLaW5kNTgSBQoBQRAAIikKA0E1OBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1OFIEa2luZCKvAgoIUGVyc29uNTkSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTU5UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDU5Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjU5LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTU5EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU1OVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NTkSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU1OSIPCgZLaW5kNTkSBQoBQRAAIikKA0E1ORIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ1OVIEa2luZCKzAgoJUGVyc29uNTEwEhIKBG5hbWUYASABKAlSBG5hbWUSDgoCaWQYAiABKAVSAmlkEhQKBWVtYWlsGAMgASgJUgVlbWFpbBIoCgZwaG9uZXMYBCADKAsyEC5wMC5iaWcuUGhvbmU1MTBSBnBob25lcxJACg5zb2NpYWxBY2NvdW50cxgFIAMoCzIYLnAwLmJpZy5Tb2NpYWxBY2NvdW50NTEwUg5zb2NpYWxBY2NvdW50cxJBCgphc3NvY2lhdGVzGAYgAygLMiEucDAuYmlnLlBlcnNvbjUxMC5Bc3NvY2lhdGVzRW50cnlSCmFzc29jaWF0ZXMaPQoPQXNzb2NpYXRlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAEiYAoIUGhvbmU1MTASMgoJcGhvbmVUeXBlGAEgASgOMhQucDAuYmlnLlBob25lVHlwZTUxMFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJJChBTb2NpYWxBY2NvdW50NTEwEhAKAnFxGAEgASgJSABSAnFxEhgKBndlY2hhdBgCIAEoCUgAUgZ3ZWNoYXRCCQoHYWNjb3VudCIeCgpFeGFtcGxlNTEwIhAKB0tpbmQ1MTASBQoBQRAAIisKBEE1MTASIwoEa2luZBgBIAMoDjIPLnAwLmJpZy5LaW5kNTEwUgRraW5kKjYKC1Bob25lVHlwZTUxEg0KCU1PQklMRTUxMBAAEgsKB0hPTUUxNTEQARILCgdXT1JLMjUxEAIqEgoGS2luZDUxEggKBEtBNTEQACo2CgtQaG9uZVR5cGU1MhINCglNT0JJTEU1MjAQABILCgdIT01FMTUyEAESCwoHV09SSzI1MhACKhIKBktpbmQ1MhIICgRLQTUyEAAqNgoLUGhvbmVUeXBlNTMSDQoJTU9CSUxFNTMwEAASCwoHSE9NRTE1MxABEgsKB1dPUksyNTMQAioSCgZLaW5kNTMSCAoES0E1MxAAKjYKC1Bob25lVHlwZTU0Eg0KCU1PQklMRTU0MBAAEgsKB0hPTUUxNTQQARILCgdXT1JLMjU0EAIqEgoGS2luZDU0EggKBEtBNTQQACo2CgtQaG9uZVR5cGU1NRINCglNT0JJTEU1NTAQABILCgdIT01FMTU1EAESCwoHV09SSzI1NRACKhIKBktpbmQ1NRIICgRLQTU1EAAqNgoLUGhvbmVUeXBlNTYSDQoJTU9CSUxFNTYwEAASCwoHSE9NRTE1NhABEgsKB1dPUksyNTYQAioSCgZLaW5kNTYSCAoES0E1NhAAKjYKC1Bob25lVHlwZTU3Eg0KCU1PQklMRTU3MBAAEgsKB0hPTUUxNTcQARILCgdXT1JLMjU3EAIqEgoGS2luZDU3EggKBEtBNTcQACo2CgtQaG9uZVR5cGU1OBINCglNT0JJTEU1ODAQABILCgdIT01FMTU4EAESCwoHV09SSzI1OBACKhIKBktpbmQ1OBIICgRLQTU4EAAqNgoLUGhvbmVUeXBlNTkSDQoJTU9CSUxFNTkwEAASCwoHSE9NRTE1ORABEgsKB1dPUksyNTkQAioSCgZLaW5kNTkSCAoES0E1ORAAKjoKDFBob25lVHlwZTUxMBIOCgpNT0JJTEU1MTAwEAASDAoISE9NRTE1MTAQARIMCghXT1JLMjUxMBACKhQKB0tpbmQ1MTASCQoFS0E1MTAQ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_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-CxAKDAoFBA8CAgMSA34TFAoLCgQEDwIDEgN_BCAKDAoFBA8CAwQSA38EDAoMCgUEDwIDBhIDfw0UCgwKBQQPAgMBEgN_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_AQDDAQEKCwoDBBcBEgS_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_QEEHgoNCgUEHwIABhIE_QEEDwoNCgUEHwIAARIE_QEQGQoNCgUEHwIAAxIE_QEcHQoMCgQEHwIBEgT-AQQbCg0KBQQfAgEFEgT-AQQKCg0KBQQfAgEBEgT-AQsWCg0KBQQfAgEDEgT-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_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-wIEEQoNCgUFEgIBARIE-wIEDAoNCgUFEgIBAhIE-wIPEAoMCgQFEgICEgT8AgQRCg0KBQUSAgIBEgT8AgQMCg0KBQUSAgICEgT8Ag8QCgwKAgQvEgb_AgCEAwEKCwoDBC8BEgT_AggYCg4KBAQvCAASBoADBIMDBQoNCgUELwgAARIEgAMKEQoMCgQELwIAEgSBAwgWCg0KBQQvAgAFEgSBAwgOCg0KBQQvAgABEgSBAw8RCg0KBQQvAgADEgSBAxQVCgwKBAQvAgESBIIDCBoKDQoFBC8CAQUSBIIDCA4KDQoFBC8CAQESBIIDDxUKDQoFBC8CAQMSBIIDGBkKDAoCBDASBocDAIsDAQoLCgMEMAESBIcDCBIKDgoEBDAEABIGiAMCigMDCg0KBQQwBAABEgSIAwcOCg4KBgQwBAACABIEiQMECgoPCgcEMAQAAgABEgSJAwQFCg8KBwQwBAACAAISBIkDCAkKDAoCBDESBo0DAI8DAQoLCgMEMQESBI0DCAwKDAoEBDECABIEjgMEHgoNCgUEMQIABBIEjgMEDAoNCgUEMQIABhIEjgMNFAoNCgUEMQIAARIEjgMVGQoNCgUEMQIAAxIEjgMcHQoMCgIFExIGkAMAkgMBCgsKAwUTARIEkAMFDAoMCgQFEwIAEgSRAwQOCg0KBQUTAgABEgSRAwQJCg0KBQUTAgACEgSRAwwNYgZwcm90bzM", [])

public let Person51Schema: DescMessage = messageDesc<Person51>(file_bigprotos_example5_proto, 0, [])

//@InteropV2[ArkTS]
public class Person51 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone51>
    public let socialAccounts: RepeatedField<SocialAccount51>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone51> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount51> = RepeatedField(),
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
        toBinary<Person51>(Person51Schema, this)
    }

    public static func empty(): Person51 { Person51() }
}
//@InteropV2[ArkTS]
public func Person51Unpack(bytes: Array<Byte>): Person51 {
    fromBinary<Person51>(Person51Schema, bytes /*tomsg*/)
}

public let Phone51Schema: DescMessage = messageDesc<Phone51>(file_bigprotos_example5_proto, 1, [])

//@InteropV2[ArkTS]
public class Phone51 <: Message {
    public var phoneType: Int32/*PhoneType51*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType51*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone51>(Phone51Schema, this)
    }

    public static func empty(): Phone51 { Phone51() }
}
//@InteropV2[ArkTS]
public func Phone51Unpack(bytes: Array<Byte>): Phone51 {
    fromBinary<Phone51>(Phone51Schema, bytes /*tomsg*/)
}

public let SocialAccount51Schema: DescMessage = messageDesc<SocialAccount51>(file_bigprotos_example5_proto, 2, [])

//@InteropV2[ArkTS]
public class SocialAccount51 <: Message {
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
        toBinary<SocialAccount51>(SocialAccount51Schema, this)
    }

    public static func empty(): SocialAccount51 { SocialAccount51() }
}
//@InteropV2[ArkTS]
public func SocialAccount51Unpack(bytes: Array<Byte>): SocialAccount51 {
    fromBinary<SocialAccount51>(SocialAccount51Schema, bytes /*tomsg*/)
}

public type Example51_Kind51 = Int32
//@InteropV2[ArkTS] //enum value
public const Example51_Kind51__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example51 <: Message {
    public init(){}
}

public let A51Schema: DescMessage = messageDesc<A51>(file_bigprotos_example5_proto, 4, [])

//@InteropV2[ArkTS]
public class A51 <: Message {
    public let kind: RepeatedField<Int32/*Kind51*/>

    public init(
        kind!: RepeatedField<Int32/*Kind51*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A51>(A51Schema, this)
    }

    public static func empty(): A51 { A51() }
}
//@InteropV2[ArkTS]
public func A51Unpack(bytes: Array<Byte>): A51 {
    fromBinary<A51>(A51Schema, bytes /*tomsg*/)
}

public let Person52Schema: DescMessage = messageDesc<Person52>(file_bigprotos_example5_proto, 5, [])

//@InteropV2[ArkTS]
public class Person52 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone52>
    public let socialAccounts: RepeatedField<SocialAccount52>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone52> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount52> = RepeatedField(),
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
        toBinary<Person52>(Person52Schema, this)
    }

    public static func empty(): Person52 { Person52() }
}
//@InteropV2[ArkTS]
public func Person52Unpack(bytes: Array<Byte>): Person52 {
    fromBinary<Person52>(Person52Schema, bytes /*tomsg*/)
}

public let Phone52Schema: DescMessage = messageDesc<Phone52>(file_bigprotos_example5_proto, 6, [])

//@InteropV2[ArkTS]
public class Phone52 <: Message {
    public var phoneType: Int32/*PhoneType52*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType52*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone52>(Phone52Schema, this)
    }

    public static func empty(): Phone52 { Phone52() }
}
//@InteropV2[ArkTS]
public func Phone52Unpack(bytes: Array<Byte>): Phone52 {
    fromBinary<Phone52>(Phone52Schema, bytes /*tomsg*/)
}

public let SocialAccount52Schema: DescMessage = messageDesc<SocialAccount52>(file_bigprotos_example5_proto, 7, [])

//@InteropV2[ArkTS]
public class SocialAccount52 <: Message {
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
        toBinary<SocialAccount52>(SocialAccount52Schema, this)
    }

    public static func empty(): SocialAccount52 { SocialAccount52() }
}
//@InteropV2[ArkTS]
public func SocialAccount52Unpack(bytes: Array<Byte>): SocialAccount52 {
    fromBinary<SocialAccount52>(SocialAccount52Schema, bytes /*tomsg*/)
}

public type Example52_Kind52 = Int32
//@InteropV2[ArkTS] //enum value
public const Example52_Kind52__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example52 <: Message {
    public init(){}
}

public let A52Schema: DescMessage = messageDesc<A52>(file_bigprotos_example5_proto, 9, [])

//@InteropV2[ArkTS]
public class A52 <: Message {
    public let kind: RepeatedField<Int32/*Kind52*/>

    public init(
        kind!: RepeatedField<Int32/*Kind52*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A52>(A52Schema, this)
    }

    public static func empty(): A52 { A52() }
}
//@InteropV2[ArkTS]
public func A52Unpack(bytes: Array<Byte>): A52 {
    fromBinary<A52>(A52Schema, bytes /*tomsg*/)
}

public let Person53Schema: DescMessage = messageDesc<Person53>(file_bigprotos_example5_proto, 10, [])

//@InteropV2[ArkTS]
public class Person53 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone53>
    public let socialAccounts: RepeatedField<SocialAccount53>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone53> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount53> = RepeatedField(),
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
        toBinary<Person53>(Person53Schema, this)
    }

    public static func empty(): Person53 { Person53() }
}
//@InteropV2[ArkTS]
public func Person53Unpack(bytes: Array<Byte>): Person53 {
    fromBinary<Person53>(Person53Schema, bytes /*tomsg*/)
}

public let Phone53Schema: DescMessage = messageDesc<Phone53>(file_bigprotos_example5_proto, 11, [])

//@InteropV2[ArkTS]
public class Phone53 <: Message {
    public var phoneType: Int32/*PhoneType53*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType53*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone53>(Phone53Schema, this)
    }

    public static func empty(): Phone53 { Phone53() }
}
//@InteropV2[ArkTS]
public func Phone53Unpack(bytes: Array<Byte>): Phone53 {
    fromBinary<Phone53>(Phone53Schema, bytes /*tomsg*/)
}

public let SocialAccount53Schema: DescMessage = messageDesc<SocialAccount53>(file_bigprotos_example5_proto, 12, [])

//@InteropV2[ArkTS]
public class SocialAccount53 <: Message {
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
        toBinary<SocialAccount53>(SocialAccount53Schema, this)
    }

    public static func empty(): SocialAccount53 { SocialAccount53() }
}
//@InteropV2[ArkTS]
public func SocialAccount53Unpack(bytes: Array<Byte>): SocialAccount53 {
    fromBinary<SocialAccount53>(SocialAccount53Schema, bytes /*tomsg*/)
}

public type Example53_Kind53 = Int32
//@InteropV2[ArkTS] //enum value
public const Example53_Kind53__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example53 <: Message {
    public init(){}
}

public let A53Schema: DescMessage = messageDesc<A53>(file_bigprotos_example5_proto, 14, [])

//@InteropV2[ArkTS]
public class A53 <: Message {
    public let kind: RepeatedField<Int32/*Kind53*/>

    public init(
        kind!: RepeatedField<Int32/*Kind53*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A53>(A53Schema, this)
    }

    public static func empty(): A53 { A53() }
}
//@InteropV2[ArkTS]
public func A53Unpack(bytes: Array<Byte>): A53 {
    fromBinary<A53>(A53Schema, bytes /*tomsg*/)
}

public let Person54Schema: DescMessage = messageDesc<Person54>(file_bigprotos_example5_proto, 15, [])

//@InteropV2[ArkTS]
public class Person54 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone54>
    public let socialAccounts: RepeatedField<SocialAccount54>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone54> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount54> = RepeatedField(),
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
        toBinary<Person54>(Person54Schema, this)
    }

    public static func empty(): Person54 { Person54() }
}
//@InteropV2[ArkTS]
public func Person54Unpack(bytes: Array<Byte>): Person54 {
    fromBinary<Person54>(Person54Schema, bytes /*tomsg*/)
}

public let Phone54Schema: DescMessage = messageDesc<Phone54>(file_bigprotos_example5_proto, 16, [])

//@InteropV2[ArkTS]
public class Phone54 <: Message {
    public var phoneType: Int32/*PhoneType54*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType54*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone54>(Phone54Schema, this)
    }

    public static func empty(): Phone54 { Phone54() }
}
//@InteropV2[ArkTS]
public func Phone54Unpack(bytes: Array<Byte>): Phone54 {
    fromBinary<Phone54>(Phone54Schema, bytes /*tomsg*/)
}

public let SocialAccount54Schema: DescMessage = messageDesc<SocialAccount54>(file_bigprotos_example5_proto, 17, [])

//@InteropV2[ArkTS]
public class SocialAccount54 <: Message {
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
        toBinary<SocialAccount54>(SocialAccount54Schema, this)
    }

    public static func empty(): SocialAccount54 { SocialAccount54() }
}
//@InteropV2[ArkTS]
public func SocialAccount54Unpack(bytes: Array<Byte>): SocialAccount54 {
    fromBinary<SocialAccount54>(SocialAccount54Schema, bytes /*tomsg*/)
}

public type Example54_Kind54 = Int32
//@InteropV2[ArkTS] //enum value
public const Example54_Kind54__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example54 <: Message {
    public init(){}
}

public let A54Schema: DescMessage = messageDesc<A54>(file_bigprotos_example5_proto, 19, [])

//@InteropV2[ArkTS]
public class A54 <: Message {
    public let kind: RepeatedField<Int32/*Kind54*/>

    public init(
        kind!: RepeatedField<Int32/*Kind54*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A54>(A54Schema, this)
    }

    public static func empty(): A54 { A54() }
}
//@InteropV2[ArkTS]
public func A54Unpack(bytes: Array<Byte>): A54 {
    fromBinary<A54>(A54Schema, bytes /*tomsg*/)
}

public let Person55Schema: DescMessage = messageDesc<Person55>(file_bigprotos_example5_proto, 20, [])

//@InteropV2[ArkTS]
public class Person55 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone55>
    public let socialAccounts: RepeatedField<SocialAccount55>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone55> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount55> = RepeatedField(),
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
        toBinary<Person55>(Person55Schema, this)
    }

    public static func empty(): Person55 { Person55() }
}
//@InteropV2[ArkTS]
public func Person55Unpack(bytes: Array<Byte>): Person55 {
    fromBinary<Person55>(Person55Schema, bytes /*tomsg*/)
}

public let Phone55Schema: DescMessage = messageDesc<Phone55>(file_bigprotos_example5_proto, 21, [])

//@InteropV2[ArkTS]
public class Phone55 <: Message {
    public var phoneType: Int32/*PhoneType55*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType55*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone55>(Phone55Schema, this)
    }

    public static func empty(): Phone55 { Phone55() }
}
//@InteropV2[ArkTS]
public func Phone55Unpack(bytes: Array<Byte>): Phone55 {
    fromBinary<Phone55>(Phone55Schema, bytes /*tomsg*/)
}

public let SocialAccount55Schema: DescMessage = messageDesc<SocialAccount55>(file_bigprotos_example5_proto, 22, [])

//@InteropV2[ArkTS]
public class SocialAccount55 <: Message {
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
        toBinary<SocialAccount55>(SocialAccount55Schema, this)
    }

    public static func empty(): SocialAccount55 { SocialAccount55() }
}
//@InteropV2[ArkTS]
public func SocialAccount55Unpack(bytes: Array<Byte>): SocialAccount55 {
    fromBinary<SocialAccount55>(SocialAccount55Schema, bytes /*tomsg*/)
}

public type Example55_Kind55 = Int32
//@InteropV2[ArkTS] //enum value
public const Example55_Kind55__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example55 <: Message {
    public init(){}
}

public let A55Schema: DescMessage = messageDesc<A55>(file_bigprotos_example5_proto, 24, [])

//@InteropV2[ArkTS]
public class A55 <: Message {
    public let kind: RepeatedField<Int32/*Kind55*/>

    public init(
        kind!: RepeatedField<Int32/*Kind55*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A55>(A55Schema, this)
    }

    public static func empty(): A55 { A55() }
}
//@InteropV2[ArkTS]
public func A55Unpack(bytes: Array<Byte>): A55 {
    fromBinary<A55>(A55Schema, bytes /*tomsg*/)
}

public let Person56Schema: DescMessage = messageDesc<Person56>(file_bigprotos_example5_proto, 25, [])

//@InteropV2[ArkTS]
public class Person56 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone56>
    public let socialAccounts: RepeatedField<SocialAccount56>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone56> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount56> = RepeatedField(),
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
        toBinary<Person56>(Person56Schema, this)
    }

    public static func empty(): Person56 { Person56() }
}
//@InteropV2[ArkTS]
public func Person56Unpack(bytes: Array<Byte>): Person56 {
    fromBinary<Person56>(Person56Schema, bytes /*tomsg*/)
}

public let Phone56Schema: DescMessage = messageDesc<Phone56>(file_bigprotos_example5_proto, 26, [])

//@InteropV2[ArkTS]
public class Phone56 <: Message {
    public var phoneType: Int32/*PhoneType56*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType56*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone56>(Phone56Schema, this)
    }

    public static func empty(): Phone56 { Phone56() }
}
//@InteropV2[ArkTS]
public func Phone56Unpack(bytes: Array<Byte>): Phone56 {
    fromBinary<Phone56>(Phone56Schema, bytes /*tomsg*/)
}

public let SocialAccount56Schema: DescMessage = messageDesc<SocialAccount56>(file_bigprotos_example5_proto, 27, [])

//@InteropV2[ArkTS]
public class SocialAccount56 <: Message {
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
        toBinary<SocialAccount56>(SocialAccount56Schema, this)
    }

    public static func empty(): SocialAccount56 { SocialAccount56() }
}
//@InteropV2[ArkTS]
public func SocialAccount56Unpack(bytes: Array<Byte>): SocialAccount56 {
    fromBinary<SocialAccount56>(SocialAccount56Schema, bytes /*tomsg*/)
}

public type Example56_Kind56 = Int32
//@InteropV2[ArkTS] //enum value
public const Example56_Kind56__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example56 <: Message {
    public init(){}
}

public let A56Schema: DescMessage = messageDesc<A56>(file_bigprotos_example5_proto, 29, [])

//@InteropV2[ArkTS]
public class A56 <: Message {
    public let kind: RepeatedField<Int32/*Kind56*/>

    public init(
        kind!: RepeatedField<Int32/*Kind56*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A56>(A56Schema, this)
    }

    public static func empty(): A56 { A56() }
}
//@InteropV2[ArkTS]
public func A56Unpack(bytes: Array<Byte>): A56 {
    fromBinary<A56>(A56Schema, bytes /*tomsg*/)
}

public let Person57Schema: DescMessage = messageDesc<Person57>(file_bigprotos_example5_proto, 30, [])

//@InteropV2[ArkTS]
public class Person57 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone57>
    public let socialAccounts: RepeatedField<SocialAccount57>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone57> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount57> = RepeatedField(),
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
        toBinary<Person57>(Person57Schema, this)
    }

    public static func empty(): Person57 { Person57() }
}
//@InteropV2[ArkTS]
public func Person57Unpack(bytes: Array<Byte>): Person57 {
    fromBinary<Person57>(Person57Schema, bytes /*tomsg*/)
}

public let Phone57Schema: DescMessage = messageDesc<Phone57>(file_bigprotos_example5_proto, 31, [])

//@InteropV2[ArkTS]
public class Phone57 <: Message {
    public var phoneType: Int32/*PhoneType57*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType57*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone57>(Phone57Schema, this)
    }

    public static func empty(): Phone57 { Phone57() }
}
//@InteropV2[ArkTS]
public func Phone57Unpack(bytes: Array<Byte>): Phone57 {
    fromBinary<Phone57>(Phone57Schema, bytes /*tomsg*/)
}

public let SocialAccount57Schema: DescMessage = messageDesc<SocialAccount57>(file_bigprotos_example5_proto, 32, [])

//@InteropV2[ArkTS]
public class SocialAccount57 <: Message {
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
        toBinary<SocialAccount57>(SocialAccount57Schema, this)
    }

    public static func empty(): SocialAccount57 { SocialAccount57() }
}
//@InteropV2[ArkTS]
public func SocialAccount57Unpack(bytes: Array<Byte>): SocialAccount57 {
    fromBinary<SocialAccount57>(SocialAccount57Schema, bytes /*tomsg*/)
}

public type Example57_Kind57 = Int32
//@InteropV2[ArkTS] //enum value
public const Example57_Kind57__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example57 <: Message {
    public init(){}
}

public let A57Schema: DescMessage = messageDesc<A57>(file_bigprotos_example5_proto, 34, [])

//@InteropV2[ArkTS]
public class A57 <: Message {
    public let kind: RepeatedField<Int32/*Kind57*/>

    public init(
        kind!: RepeatedField<Int32/*Kind57*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A57>(A57Schema, this)
    }

    public static func empty(): A57 { A57() }
}
//@InteropV2[ArkTS]
public func A57Unpack(bytes: Array<Byte>): A57 {
    fromBinary<A57>(A57Schema, bytes /*tomsg*/)
}

public let Person58Schema: DescMessage = messageDesc<Person58>(file_bigprotos_example5_proto, 35, [])

//@InteropV2[ArkTS]
public class Person58 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone58>
    public let socialAccounts: RepeatedField<SocialAccount58>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone58> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount58> = RepeatedField(),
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
        toBinary<Person58>(Person58Schema, this)
    }

    public static func empty(): Person58 { Person58() }
}
//@InteropV2[ArkTS]
public func Person58Unpack(bytes: Array<Byte>): Person58 {
    fromBinary<Person58>(Person58Schema, bytes /*tomsg*/)
}

public let Phone58Schema: DescMessage = messageDesc<Phone58>(file_bigprotos_example5_proto, 36, [])

//@InteropV2[ArkTS]
public class Phone58 <: Message {
    public var phoneType: Int32/*PhoneType58*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType58*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone58>(Phone58Schema, this)
    }

    public static func empty(): Phone58 { Phone58() }
}
//@InteropV2[ArkTS]
public func Phone58Unpack(bytes: Array<Byte>): Phone58 {
    fromBinary<Phone58>(Phone58Schema, bytes /*tomsg*/)
}

public let SocialAccount58Schema: DescMessage = messageDesc<SocialAccount58>(file_bigprotos_example5_proto, 37, [])

//@InteropV2[ArkTS]
public class SocialAccount58 <: Message {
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
        toBinary<SocialAccount58>(SocialAccount58Schema, this)
    }

    public static func empty(): SocialAccount58 { SocialAccount58() }
}
//@InteropV2[ArkTS]
public func SocialAccount58Unpack(bytes: Array<Byte>): SocialAccount58 {
    fromBinary<SocialAccount58>(SocialAccount58Schema, bytes /*tomsg*/)
}

public type Example58_Kind58 = Int32
//@InteropV2[ArkTS] //enum value
public const Example58_Kind58__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example58 <: Message {
    public init(){}
}

public let A58Schema: DescMessage = messageDesc<A58>(file_bigprotos_example5_proto, 39, [])

//@InteropV2[ArkTS]
public class A58 <: Message {
    public let kind: RepeatedField<Int32/*Kind58*/>

    public init(
        kind!: RepeatedField<Int32/*Kind58*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A58>(A58Schema, this)
    }

    public static func empty(): A58 { A58() }
}
//@InteropV2[ArkTS]
public func A58Unpack(bytes: Array<Byte>): A58 {
    fromBinary<A58>(A58Schema, bytes /*tomsg*/)
}

public let Person59Schema: DescMessage = messageDesc<Person59>(file_bigprotos_example5_proto, 40, [])

//@InteropV2[ArkTS]
public class Person59 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone59>
    public let socialAccounts: RepeatedField<SocialAccount59>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone59> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount59> = RepeatedField(),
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
        toBinary<Person59>(Person59Schema, this)
    }

    public static func empty(): Person59 { Person59() }
}
//@InteropV2[ArkTS]
public func Person59Unpack(bytes: Array<Byte>): Person59 {
    fromBinary<Person59>(Person59Schema, bytes /*tomsg*/)
}

public let Phone59Schema: DescMessage = messageDesc<Phone59>(file_bigprotos_example5_proto, 41, [])

//@InteropV2[ArkTS]
public class Phone59 <: Message {
    public var phoneType: Int32/*PhoneType59*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType59*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone59>(Phone59Schema, this)
    }

    public static func empty(): Phone59 { Phone59() }
}
//@InteropV2[ArkTS]
public func Phone59Unpack(bytes: Array<Byte>): Phone59 {
    fromBinary<Phone59>(Phone59Schema, bytes /*tomsg*/)
}

public let SocialAccount59Schema: DescMessage = messageDesc<SocialAccount59>(file_bigprotos_example5_proto, 42, [])

//@InteropV2[ArkTS]
public class SocialAccount59 <: Message {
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
        toBinary<SocialAccount59>(SocialAccount59Schema, this)
    }

    public static func empty(): SocialAccount59 { SocialAccount59() }
}
//@InteropV2[ArkTS]
public func SocialAccount59Unpack(bytes: Array<Byte>): SocialAccount59 {
    fromBinary<SocialAccount59>(SocialAccount59Schema, bytes /*tomsg*/)
}

public type Example59_Kind59 = Int32
//@InteropV2[ArkTS] //enum value
public const Example59_Kind59__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example59 <: Message {
    public init(){}
}

public let A59Schema: DescMessage = messageDesc<A59>(file_bigprotos_example5_proto, 44, [])

//@InteropV2[ArkTS]
public class A59 <: Message {
    public let kind: RepeatedField<Int32/*Kind59*/>

    public init(
        kind!: RepeatedField<Int32/*Kind59*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A59>(A59Schema, this)
    }

    public static func empty(): A59 { A59() }
}
//@InteropV2[ArkTS]
public func A59Unpack(bytes: Array<Byte>): A59 {
    fromBinary<A59>(A59Schema, bytes /*tomsg*/)
}

public let Person510Schema: DescMessage = messageDesc<Person510>(file_bigprotos_example5_proto, 45, [])

//@InteropV2[ArkTS]
public class Person510 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone510>
    public let socialAccounts: RepeatedField<SocialAccount510>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone510> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount510> = RepeatedField(),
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
        toBinary<Person510>(Person510Schema, this)
    }

    public static func empty(): Person510 { Person510() }
}
//@InteropV2[ArkTS]
public func Person510Unpack(bytes: Array<Byte>): Person510 {
    fromBinary<Person510>(Person510Schema, bytes /*tomsg*/)
}

public let Phone510Schema: DescMessage = messageDesc<Phone510>(file_bigprotos_example5_proto, 46, [])

//@InteropV2[ArkTS]
public class Phone510 <: Message {
    public var phoneType: Int32/*PhoneType510*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType510*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone510>(Phone510Schema, this)
    }

    public static func empty(): Phone510 { Phone510() }
}
//@InteropV2[ArkTS]
public func Phone510Unpack(bytes: Array<Byte>): Phone510 {
    fromBinary<Phone510>(Phone510Schema, bytes /*tomsg*/)
}

public let SocialAccount510Schema: DescMessage = messageDesc<SocialAccount510>(file_bigprotos_example5_proto, 47, [])

//@InteropV2[ArkTS]
public class SocialAccount510 <: Message {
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
        toBinary<SocialAccount510>(SocialAccount510Schema, this)
    }

    public static func empty(): SocialAccount510 { SocialAccount510() }
}
//@InteropV2[ArkTS]
public func SocialAccount510Unpack(bytes: Array<Byte>): SocialAccount510 {
    fromBinary<SocialAccount510>(SocialAccount510Schema, bytes /*tomsg*/)
}

public type Example510_Kind510 = Int32
//@InteropV2[ArkTS] //enum value
public const Example510_Kind510__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example510 <: Message {
    public init(){}
}

public let A510Schema: DescMessage = messageDesc<A510>(file_bigprotos_example5_proto, 49, [])

//@InteropV2[ArkTS]
public class A510 <: Message {
    public let kind: RepeatedField<Int32/*Kind510*/>

    public init(
        kind!: RepeatedField<Int32/*Kind510*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A510>(A510Schema, this)
    }

    public static func empty(): A510 { A510() }
}
//@InteropV2[ArkTS]
public func A510Unpack(bytes: Array<Byte>): A510 {
    fromBinary<A510>(A510Schema, bytes /*tomsg*/)
}

public type PhoneType51 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType51__MOBILE510: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType51__HOME151: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType51__WORK251: Int32 = 2

public type Kind51 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind51__KA51: Int32 = 0

public type PhoneType52 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType52__MOBILE520: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType52__HOME152: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType52__WORK252: Int32 = 2

public type Kind52 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind52__KA52: Int32 = 0

public type PhoneType53 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType53__MOBILE530: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType53__HOME153: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType53__WORK253: Int32 = 2

public type Kind53 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind53__KA53: Int32 = 0

public type PhoneType54 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType54__MOBILE540: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType54__HOME154: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType54__WORK254: Int32 = 2

public type Kind54 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind54__KA54: Int32 = 0

public type PhoneType55 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType55__MOBILE550: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType55__HOME155: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType55__WORK255: Int32 = 2

public type Kind55 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind55__KA55: Int32 = 0

public type PhoneType56 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType56__MOBILE560: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType56__HOME156: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType56__WORK256: Int32 = 2

public type Kind56 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind56__KA56: Int32 = 0

public type PhoneType57 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType57__MOBILE570: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType57__HOME157: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType57__WORK257: Int32 = 2

public type Kind57 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind57__KA57: Int32 = 0

public type PhoneType58 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType58__MOBILE580: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType58__HOME158: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType58__WORK258: Int32 = 2

public type Kind58 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind58__KA58: Int32 = 0

public type PhoneType59 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType59__MOBILE590: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType59__HOME159: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType59__WORK259: Int32 = 2

public type Kind59 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind59__KA59: Int32 = 0

public type PhoneType510 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType510__MOBILE5100: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType510__HOME1510: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType510__WORK2510: Int32 = 2

public type Kind510 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind510__KA510: Int32 = 0
