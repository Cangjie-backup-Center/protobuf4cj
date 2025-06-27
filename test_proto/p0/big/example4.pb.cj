package p0.big

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_bigprotos_example4_proto: DescFile = fileDesc("ChhiaWdwcm90b3MvZXhhbXBsZTQucHJvdG8SBnAwLmJpZyKvAgoIUGVyc29uNDESEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQxUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQxUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQxLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQxEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0MVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDESEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0MSIPCgZLaW5kNDESBQoBQRAAIikKA0E0MRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0MVIEa2luZCKvAgoIUGVyc29uNDISEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQyUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQyUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQyLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQyEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0MlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDISEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0MiIPCgZLaW5kNDISBQoBQRAAIikKA0E0MhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0MlIEa2luZCKvAgoIUGVyc29uNDMSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQzUgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQzUg5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQzLkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQzEjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0M1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDMSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0MyIPCgZLaW5kNDMSBQoBQRAAIikKA0E0MxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0M1IEa2luZCKvAgoIUGVyc29uNDQSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQ0UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQ0Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQ0LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQ0EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0NFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDQSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0NCIPCgZLaW5kNDQSBQoBQRAAIikKA0E0NBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0NFIEa2luZCKvAgoIUGVyc29uNDUSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQ1UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQ1Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQ1LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQ1EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0NVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDUSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0NSIPCgZLaW5kNDUSBQoBQRAAIikKA0E0NRIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0NVIEa2luZCKvAgoIUGVyc29uNDYSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQ2UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQ2Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQ2LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQ2EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0NlIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDYSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0NiIPCgZLaW5kNDYSBQoBQRAAIikKA0E0NhIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0NlIEa2luZCKvAgoIUGVyc29uNDcSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQ3UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQ3Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQ3LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQ3EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0N1IJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDcSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0NyIPCgZLaW5kNDcSBQoBQRAAIikKA0E0NxIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0N1IEa2luZCKvAgoIUGVyc29uNDgSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQ4UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQ4Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQ4LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQ4EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0OFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDgSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0OCIPCgZLaW5kNDgSBQoBQRAAIikKA0E0OBIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0OFIEa2luZCKvAgoIUGVyc29uNDkSEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEicKBnBob25lcxgEIAMoCzIPLnAwLmJpZy5QaG9uZTQ5UgZwaG9uZXMSPwoOc29jaWFsQWNjb3VudHMYBSADKAsyFy5wMC5iaWcuU29jaWFsQWNjb3VudDQ5Ug5zb2NpYWxBY2NvdW50cxJACgphc3NvY2lhdGVzGAYgAygLMiAucDAuYmlnLlBlcnNvbjQ5LkFzc29jaWF0ZXNFbnRyeVIKYXNzb2NpYXRlcxo9Cg9Bc3NvY2lhdGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4ASJeCgdQaG9uZTQ5EjEKCXBob25lVHlwZRgBIAEoDjITLnAwLmJpZy5QaG9uZVR5cGU0OVIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJICg9Tb2NpYWxBY2NvdW50NDkSEAoCcXEYASABKAlIAFICcXESGAoGd2VjaGF0GAIgASgJSABSBndlY2hhdEIJCgdhY2NvdW50IhwKCUV4YW1wbGU0OSIPCgZLaW5kNDkSBQoBQRAAIikKA0E0ORIiCgRraW5kGAEgAygOMg4ucDAuYmlnLktpbmQ0OVIEa2luZCKzAgoJUGVyc29uNDEwEhIKBG5hbWUYASABKAlSBG5hbWUSDgoCaWQYAiABKAVSAmlkEhQKBWVtYWlsGAMgASgJUgVlbWFpbBIoCgZwaG9uZXMYBCADKAsyEC5wMC5iaWcuUGhvbmU0MTBSBnBob25lcxJACg5zb2NpYWxBY2NvdW50cxgFIAMoCzIYLnAwLmJpZy5Tb2NpYWxBY2NvdW50NDEwUg5zb2NpYWxBY2NvdW50cxJBCgphc3NvY2lhdGVzGAYgAygLMiEucDAuYmlnLlBlcnNvbjQxMC5Bc3NvY2lhdGVzRW50cnlSCmFzc29jaWF0ZXMaPQoPQXNzb2NpYXRlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAEiYAoIUGhvbmU0MTASMgoJcGhvbmVUeXBlGAEgASgOMhQucDAuYmlnLlBob25lVHlwZTQxMFIJcGhvbmVUeXBlEiAKC3Bob25lTnVtYmVyGAIgASgJUgtwaG9uZU51bWJlciJJChBTb2NpYWxBY2NvdW50NDEwEhAKAnFxGAEgASgJSABSAnFxEhgKBndlY2hhdBgCIAEoCUgAUgZ3ZWNoYXRCCQoHYWNjb3VudCIeCgpFeGFtcGxlNDEwIhAKB0tpbmQ0MTASBQoBQRAAIisKBEE0MTASIwoEa2luZBgBIAMoDjIPLnAwLmJpZy5LaW5kNDEwUgRraW5kKjYKC1Bob25lVHlwZTQxEg0KCU1PQklMRTQxMBAAEgsKB0hPTUUxNDEQARILCgdXT1JLMjQxEAIqEgoGS2luZDQxEggKBEtBNDEQACo2CgtQaG9uZVR5cGU0MhINCglNT0JJTEU0MjAQABILCgdIT01FMTQyEAESCwoHV09SSzI0MhACKhIKBktpbmQ0MhIICgRLQTQyEAAqNgoLUGhvbmVUeXBlNDMSDQoJTU9CSUxFNDMwEAASCwoHSE9NRTE0MxABEgsKB1dPUksyNDMQAioSCgZLaW5kNDMSCAoES0E0MxAAKjYKC1Bob25lVHlwZTQ0Eg0KCU1PQklMRTQ0MBAAEgsKB0hPTUUxNDQQARILCgdXT1JLMjQ0EAIqEgoGS2luZDQ0EggKBEtBNDQQACo2CgtQaG9uZVR5cGU0NRINCglNT0JJTEU0NTAQABILCgdIT01FMTQ1EAESCwoHV09SSzI0NRACKhIKBktpbmQ0NRIICgRLQTQ1EAAqNgoLUGhvbmVUeXBlNDYSDQoJTU9CSUxFNDYwEAASCwoHSE9NRTE0NhABEgsKB1dPUksyNDYQAioSCgZLaW5kNDYSCAoES0E0NhAAKjYKC1Bob25lVHlwZTQ3Eg0KCU1PQklMRTQ3MBAAEgsKB0hPTUUxNDcQARILCgdXT1JLMjQ3EAIqEgoGS2luZDQ3EggKBEtBNDcQACo2CgtQaG9uZVR5cGU0OBINCglNT0JJTEU0ODAQABILCgdIT01FMTQ4EAESCwoHV09SSzI0OBACKhIKBktpbmQ0OBIICgRLQTQ4EAAqNgoLUGhvbmVUeXBlNDkSDQoJTU9CSUxFNDkwEAASCwoHSE9NRTE0ORABEgsKB1dPUksyNDkQAioSCgZLaW5kNDkSCAoES0E0ORAAKjoKDFBob25lVHlwZTQxMBIOCgpNT0JJTEU0MTAwEAASDAoISE9NRTE0MTAQARIMCghXT1JLMjQxMBACKhQKB0tpbmQ0MTASCQoFS0E0MTAQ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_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-CxAKDAoFBA8CAgMSA34TFAoLCgQEDwIDEgN_BCAKDAoFBA8CAwQSA38EDAoMCgUEDwIDBhIDfw0UCgwKBQQPAgMBEgN_FRsKDAoFBA8CAwMSA38eHwoMCgQEDwIEEgSAAQQwCg0KBQQPAgQEEgSAAQQMCg0KBQQPAgQGEgSAAQ0cCg0KBQQPAgQBEgSAAR0rCg0KBQQPAgQDEgSAAS4vCgwKBAQPAgUSBIEBBCcKDQoFBA8CBQYSBIEBBBcKDQoFBA8CBQESBIEBGCIKDQoFBA8CBQMSBIEBJSYKDAoCBBASBoQBAIcBAQoLCgMEEAESBIQBCA8KDAoEBBACABIEhQEEHgoNCgUEEAIABhIEhQEEDwoNCgUEEAIAARIEhQEQGQoNCgUEEAIAAxIEhQEcHQoMCgQEEAIBEgSGAQQbCg0KBQQQAgEFEgSGAQQKCg0KBQQQAgEBEgSGAQsWCg0KBQQQAgEDEgSGARkaCgwKAgUGEgaJAQCNAQEKCwoDBQYBEgSJAQUQCgwKBAUGAgASBIoBBBIKDQoFBQYCAAESBIoBBA0KDQoFBQYCAAISBIoBEBEKDAoEBQYCARIEiwEEEAoNCgUFBgIBARIEiwEECwoNCgUFBgIBAhIEiwEODwoMCgQFBgICEgSMAQQQCg0KBQUGAgIBEgSMAQQLCg0KBQUGAgICEgSMAQ4PCgwKAgQREgaPAQCUAQEKCwoDBBEBEgSPAQgXCg4KBAQRCAASBpABBJMBBQoNCgUEEQgAARIEkAEKEQoMCgQEEQIAEgSRAQgWCg0KBQQRAgAFEgSRAQgOCg0KBQQRAgABEgSRAQ8RCg0KBQQRAgADEgSRARQVCgwKBAQRAgESBJIBCBoKDQoFBBECAQUSBJIBCA4KDQoFBBECAQESBJIBDxUKDQoFBBECAQMSBJIBGBkKDAoCBBISBpcBAJsBAQoLCgMEEgESBJcBCBEKDgoEBBIEABIGmAECmgEDCg0KBQQSBAABEgSYAQcNCg4KBgQSBAACABIEmQEECgoPCgcEEgQAAgABEgSZAQQFCg8KBwQSBAACAAISBJkBCAkKDAoCBBMSBp0BAJ8BAQoLCgMEEwESBJ0BCAsKDAoEBBMCABIEngEEHQoNCgUEEwIABBIEngEEDAoNCgUEEwIABhIEngENEwoNCgUEEwIAARIEngEUGAoNCgUEEwIAAxIEngEbHAoMCgIFBxIGoAEAogEBCgsKAwUHARIEoAEFCwoMCgQFBwIAEgShAQQNCg0KBQUHAgABEgShAQQICg0KBQUHAgACEgShAQsMCgwKAgQUEgajAQCqAQEKCwoDBBQBEgSjAQgQCgwKBAQUAgASBKQBBBQKDQoFBBQCAAUSBKQBBAoKDQoFBBQCAAESBKQBCw8KDQoFBBQCAAMSBKQBEhMKDAoEBBQCARIEpQEEEQoNCgUEFAIBBRIEpQEECQoNCgUEFAIBARIEpQEKDAoNCgUEFAIBAxIEpQEPEAoMCgQEFAICEgSmAQQVCg0KBQQUAgIFEgSmAQQKCg0KBQQUAgIBEgSmAQsQCg0KBQQUAgIDEgSmARMUCgwKBAQUAgMSBKcBBCAKDQoFBBQCAwQSBKcBBAwKDQoFBBQCAwYSBKcBDRQKDQoFBBQCAwESBKcBFRsKDQoFBBQCAwMSBKcBHh8KDAoEBBQCBBIEqAEEMAoNCgUEFAIEBBIEqAEEDAoNCgUEFAIEBhIEqAENHAoNCgUEFAIEARIEqAEdKwoNCgUEFAIEAxIEqAEuLwoMCgQEFAIFEgSpAQQnCg0KBQQUAgUGEgSpAQQXCg0KBQQUAgUBEgSpARgiCg0KBQQUAgUDEgSpASUmCgwKAgQVEgasAQCvAQEKCwoDBBUBEgSsAQgPCgwKBAQVAgASBK0BBB4KDQoFBBUCAAYSBK0BBA8KDQoFBBUCAAESBK0BEBkKDQoFBBUCAAMSBK0BHB0KDAoEBBUCARIErgEEGwoNCgUEFQIBBRIErgEECgoNCgUEFQIBARIErgELFgoNCgUEFQIBAxIErgEZGgoMCgIFCBIGsQEAtQEBCgsKAwUIARIEsQEFEAoMCgQFCAIAEgSyAQQSCg0KBQUIAgABEgSyAQQNCg0KBQUIAgACEgSyARARCgwKBAUIAgESBLMBBBAKDQoFBQgCAQESBLMBBAsKDQoFBQgCAQISBLMBDg8KDAoEBQgCAhIEtAEEEAoNCgUFCAICARIEtAEECwoNCgUFCAICAhIEtAEODwoMCgIEFhIGtwEAvAEBCgsKAwQWARIEtwEIFwoOCgQEFggAEga4AQS7AQUKDQoFBBYIAAESBLgBChEKDAoEBBYCABIEuQEIFgoNCgUEFgIABRIEuQEIDgoNCgUEFgIAARIEuQEPEQoNCgUEFgIAAxIEuQEUFQoMCgQEFgIBEgS6AQgaCg0KBQQWAgEFEgS6AQgOCg0KBQQWAgEBEgS6AQ8VCg0KBQQWAgEDEgS6ARgZCgwKAgQXEga_AQDDAQEKCwoDBBcBEgS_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_QEEHgoNCgUEHwIABhIE_QEEDwoNCgUEHwIAARIE_QEQGQoNCgUEHwIAAxIE_QEcHQoMCgQEHwIBEgT-AQQbCg0KBQQfAgEFEgT-AQQKCg0KBQQfAgEBEgT-AQsWCg0KBQQfAgEDEgT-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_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-wIEEQoNCgUFEgIBARIE-wIEDAoNCgUFEgIBAhIE-wIPEAoMCgQFEgICEgT8AgQRCg0KBQUSAgIBEgT8AgQMCg0KBQUSAgICEgT8Ag8QCgwKAgQvEgb_AgCEAwEKCwoDBC8BEgT_AggYCg4KBAQvCAASBoADBIMDBQoNCgUELwgAARIEgAMKEQoMCgQELwIAEgSBAwgWCg0KBQQvAgAFEgSBAwgOCg0KBQQvAgABEgSBAw8RCg0KBQQvAgADEgSBAxQVCgwKBAQvAgESBIIDCBoKDQoFBC8CAQUSBIIDCA4KDQoFBC8CAQESBIIDDxUKDQoFBC8CAQMSBIIDGBkKDAoCBDASBocDAIsDAQoLCgMEMAESBIcDCBIKDgoEBDAEABIGiAMCigMDCg0KBQQwBAABEgSIAwcOCg4KBgQwBAACABIEiQMECgoPCgcEMAQAAgABEgSJAwQFCg8KBwQwBAACAAISBIkDCAkKDAoCBDESBo0DAI8DAQoLCgMEMQESBI0DCAwKDAoEBDECABIEjgMEHgoNCgUEMQIABBIEjgMEDAoNCgUEMQIABhIEjgMNFAoNCgUEMQIAARIEjgMVGQoNCgUEMQIAAxIEjgMcHQoMCgIFExIGkAMAkgMBCgsKAwUTARIEkAMFDAoMCgQFEwIAEgSRAwQOCg0KBQUTAgABEgSRAwQJCg0KBQUTAgACEgSRAwwNYgZwcm90bzM", [])

public let Person41Schema: DescMessage = messageDesc<Person41>(file_bigprotos_example4_proto, 0, [])

//@InteropV2[ArkTS]
public class Person41 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone41>
    public let socialAccounts: RepeatedField<SocialAccount41>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone41> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount41> = RepeatedField(),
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
        toBinary<Person41>(Person41Schema, this)
    }

    public static func empty(): Person41 { Person41() }
}
//@InteropV2[ArkTS]
public func Person41Unpack(bytes: Array<Byte>): Person41 {
    fromBinary<Person41>(Person41Schema, bytes /*tomsg*/)
}

public let Phone41Schema: DescMessage = messageDesc<Phone41>(file_bigprotos_example4_proto, 1, [])

//@InteropV2[ArkTS]
public class Phone41 <: Message {
    public var phoneType: Int32/*PhoneType41*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType41*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone41>(Phone41Schema, this)
    }

    public static func empty(): Phone41 { Phone41() }
}
//@InteropV2[ArkTS]
public func Phone41Unpack(bytes: Array<Byte>): Phone41 {
    fromBinary<Phone41>(Phone41Schema, bytes /*tomsg*/)
}

public let SocialAccount41Schema: DescMessage = messageDesc<SocialAccount41>(file_bigprotos_example4_proto, 2, [])

//@InteropV2[ArkTS]
public class SocialAccount41 <: Message {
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
        toBinary<SocialAccount41>(SocialAccount41Schema, this)
    }

    public static func empty(): SocialAccount41 { SocialAccount41() }
}
//@InteropV2[ArkTS]
public func SocialAccount41Unpack(bytes: Array<Byte>): SocialAccount41 {
    fromBinary<SocialAccount41>(SocialAccount41Schema, bytes /*tomsg*/)
}

public type Example41_Kind41 = Int32
//@InteropV2[ArkTS] //enum value
public const Example41_Kind41__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example41 <: Message {
    public init(){}
}

public let A41Schema: DescMessage = messageDesc<A41>(file_bigprotos_example4_proto, 4, [])

//@InteropV2[ArkTS]
public class A41 <: Message {
    public let kind: RepeatedField<Int32/*Kind41*/>

    public init(
        kind!: RepeatedField<Int32/*Kind41*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A41>(A41Schema, this)
    }

    public static func empty(): A41 { A41() }
}
//@InteropV2[ArkTS]
public func A41Unpack(bytes: Array<Byte>): A41 {
    fromBinary<A41>(A41Schema, bytes /*tomsg*/)
}

public let Person42Schema: DescMessage = messageDesc<Person42>(file_bigprotos_example4_proto, 5, [])

//@InteropV2[ArkTS]
public class Person42 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone42>
    public let socialAccounts: RepeatedField<SocialAccount42>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone42> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount42> = RepeatedField(),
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
        toBinary<Person42>(Person42Schema, this)
    }

    public static func empty(): Person42 { Person42() }
}
//@InteropV2[ArkTS]
public func Person42Unpack(bytes: Array<Byte>): Person42 {
    fromBinary<Person42>(Person42Schema, bytes /*tomsg*/)
}

public let Phone42Schema: DescMessage = messageDesc<Phone42>(file_bigprotos_example4_proto, 6, [])

//@InteropV2[ArkTS]
public class Phone42 <: Message {
    public var phoneType: Int32/*PhoneType42*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType42*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone42>(Phone42Schema, this)
    }

    public static func empty(): Phone42 { Phone42() }
}
//@InteropV2[ArkTS]
public func Phone42Unpack(bytes: Array<Byte>): Phone42 {
    fromBinary<Phone42>(Phone42Schema, bytes /*tomsg*/)
}

public let SocialAccount42Schema: DescMessage = messageDesc<SocialAccount42>(file_bigprotos_example4_proto, 7, [])

//@InteropV2[ArkTS]
public class SocialAccount42 <: Message {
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
        toBinary<SocialAccount42>(SocialAccount42Schema, this)
    }

    public static func empty(): SocialAccount42 { SocialAccount42() }
}
//@InteropV2[ArkTS]
public func SocialAccount42Unpack(bytes: Array<Byte>): SocialAccount42 {
    fromBinary<SocialAccount42>(SocialAccount42Schema, bytes /*tomsg*/)
}

public type Example42_Kind42 = Int32
//@InteropV2[ArkTS] //enum value
public const Example42_Kind42__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example42 <: Message {
    public init(){}
}

public let A42Schema: DescMessage = messageDesc<A42>(file_bigprotos_example4_proto, 9, [])

//@InteropV2[ArkTS]
public class A42 <: Message {
    public let kind: RepeatedField<Int32/*Kind42*/>

    public init(
        kind!: RepeatedField<Int32/*Kind42*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A42>(A42Schema, this)
    }

    public static func empty(): A42 { A42() }
}
//@InteropV2[ArkTS]
public func A42Unpack(bytes: Array<Byte>): A42 {
    fromBinary<A42>(A42Schema, bytes /*tomsg*/)
}

public let Person43Schema: DescMessage = messageDesc<Person43>(file_bigprotos_example4_proto, 10, [])

//@InteropV2[ArkTS]
public class Person43 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone43>
    public let socialAccounts: RepeatedField<SocialAccount43>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone43> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount43> = RepeatedField(),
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
        toBinary<Person43>(Person43Schema, this)
    }

    public static func empty(): Person43 { Person43() }
}
//@InteropV2[ArkTS]
public func Person43Unpack(bytes: Array<Byte>): Person43 {
    fromBinary<Person43>(Person43Schema, bytes /*tomsg*/)
}

public let Phone43Schema: DescMessage = messageDesc<Phone43>(file_bigprotos_example4_proto, 11, [])

//@InteropV2[ArkTS]
public class Phone43 <: Message {
    public var phoneType: Int32/*PhoneType43*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType43*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone43>(Phone43Schema, this)
    }

    public static func empty(): Phone43 { Phone43() }
}
//@InteropV2[ArkTS]
public func Phone43Unpack(bytes: Array<Byte>): Phone43 {
    fromBinary<Phone43>(Phone43Schema, bytes /*tomsg*/)
}

public let SocialAccount43Schema: DescMessage = messageDesc<SocialAccount43>(file_bigprotos_example4_proto, 12, [])

//@InteropV2[ArkTS]
public class SocialAccount43 <: Message {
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
        toBinary<SocialAccount43>(SocialAccount43Schema, this)
    }

    public static func empty(): SocialAccount43 { SocialAccount43() }
}
//@InteropV2[ArkTS]
public func SocialAccount43Unpack(bytes: Array<Byte>): SocialAccount43 {
    fromBinary<SocialAccount43>(SocialAccount43Schema, bytes /*tomsg*/)
}

public type Example43_Kind43 = Int32
//@InteropV2[ArkTS] //enum value
public const Example43_Kind43__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example43 <: Message {
    public init(){}
}

public let A43Schema: DescMessage = messageDesc<A43>(file_bigprotos_example4_proto, 14, [])

//@InteropV2[ArkTS]
public class A43 <: Message {
    public let kind: RepeatedField<Int32/*Kind43*/>

    public init(
        kind!: RepeatedField<Int32/*Kind43*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A43>(A43Schema, this)
    }

    public static func empty(): A43 { A43() }
}
//@InteropV2[ArkTS]
public func A43Unpack(bytes: Array<Byte>): A43 {
    fromBinary<A43>(A43Schema, bytes /*tomsg*/)
}

public let Person44Schema: DescMessage = messageDesc<Person44>(file_bigprotos_example4_proto, 15, [])

//@InteropV2[ArkTS]
public class Person44 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone44>
    public let socialAccounts: RepeatedField<SocialAccount44>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone44> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount44> = RepeatedField(),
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
        toBinary<Person44>(Person44Schema, this)
    }

    public static func empty(): Person44 { Person44() }
}
//@InteropV2[ArkTS]
public func Person44Unpack(bytes: Array<Byte>): Person44 {
    fromBinary<Person44>(Person44Schema, bytes /*tomsg*/)
}

public let Phone44Schema: DescMessage = messageDesc<Phone44>(file_bigprotos_example4_proto, 16, [])

//@InteropV2[ArkTS]
public class Phone44 <: Message {
    public var phoneType: Int32/*PhoneType44*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType44*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone44>(Phone44Schema, this)
    }

    public static func empty(): Phone44 { Phone44() }
}
//@InteropV2[ArkTS]
public func Phone44Unpack(bytes: Array<Byte>): Phone44 {
    fromBinary<Phone44>(Phone44Schema, bytes /*tomsg*/)
}

public let SocialAccount44Schema: DescMessage = messageDesc<SocialAccount44>(file_bigprotos_example4_proto, 17, [])

//@InteropV2[ArkTS]
public class SocialAccount44 <: Message {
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
        toBinary<SocialAccount44>(SocialAccount44Schema, this)
    }

    public static func empty(): SocialAccount44 { SocialAccount44() }
}
//@InteropV2[ArkTS]
public func SocialAccount44Unpack(bytes: Array<Byte>): SocialAccount44 {
    fromBinary<SocialAccount44>(SocialAccount44Schema, bytes /*tomsg*/)
}

public type Example44_Kind44 = Int32
//@InteropV2[ArkTS] //enum value
public const Example44_Kind44__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example44 <: Message {
    public init(){}
}

public let A44Schema: DescMessage = messageDesc<A44>(file_bigprotos_example4_proto, 19, [])

//@InteropV2[ArkTS]
public class A44 <: Message {
    public let kind: RepeatedField<Int32/*Kind44*/>

    public init(
        kind!: RepeatedField<Int32/*Kind44*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A44>(A44Schema, this)
    }

    public static func empty(): A44 { A44() }
}
//@InteropV2[ArkTS]
public func A44Unpack(bytes: Array<Byte>): A44 {
    fromBinary<A44>(A44Schema, bytes /*tomsg*/)
}

public let Person45Schema: DescMessage = messageDesc<Person45>(file_bigprotos_example4_proto, 20, [])

//@InteropV2[ArkTS]
public class Person45 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone45>
    public let socialAccounts: RepeatedField<SocialAccount45>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone45> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount45> = RepeatedField(),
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
        toBinary<Person45>(Person45Schema, this)
    }

    public static func empty(): Person45 { Person45() }
}
//@InteropV2[ArkTS]
public func Person45Unpack(bytes: Array<Byte>): Person45 {
    fromBinary<Person45>(Person45Schema, bytes /*tomsg*/)
}

public let Phone45Schema: DescMessage = messageDesc<Phone45>(file_bigprotos_example4_proto, 21, [])

//@InteropV2[ArkTS]
public class Phone45 <: Message {
    public var phoneType: Int32/*PhoneType45*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType45*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone45>(Phone45Schema, this)
    }

    public static func empty(): Phone45 { Phone45() }
}
//@InteropV2[ArkTS]
public func Phone45Unpack(bytes: Array<Byte>): Phone45 {
    fromBinary<Phone45>(Phone45Schema, bytes /*tomsg*/)
}

public let SocialAccount45Schema: DescMessage = messageDesc<SocialAccount45>(file_bigprotos_example4_proto, 22, [])

//@InteropV2[ArkTS]
public class SocialAccount45 <: Message {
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
        toBinary<SocialAccount45>(SocialAccount45Schema, this)
    }

    public static func empty(): SocialAccount45 { SocialAccount45() }
}
//@InteropV2[ArkTS]
public func SocialAccount45Unpack(bytes: Array<Byte>): SocialAccount45 {
    fromBinary<SocialAccount45>(SocialAccount45Schema, bytes /*tomsg*/)
}

public type Example45_Kind45 = Int32
//@InteropV2[ArkTS] //enum value
public const Example45_Kind45__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example45 <: Message {
    public init(){}
}

public let A45Schema: DescMessage = messageDesc<A45>(file_bigprotos_example4_proto, 24, [])

//@InteropV2[ArkTS]
public class A45 <: Message {
    public let kind: RepeatedField<Int32/*Kind45*/>

    public init(
        kind!: RepeatedField<Int32/*Kind45*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A45>(A45Schema, this)
    }

    public static func empty(): A45 { A45() }
}
//@InteropV2[ArkTS]
public func A45Unpack(bytes: Array<Byte>): A45 {
    fromBinary<A45>(A45Schema, bytes /*tomsg*/)
}

public let Person46Schema: DescMessage = messageDesc<Person46>(file_bigprotos_example4_proto, 25, [])

//@InteropV2[ArkTS]
public class Person46 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone46>
    public let socialAccounts: RepeatedField<SocialAccount46>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone46> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount46> = RepeatedField(),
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
        toBinary<Person46>(Person46Schema, this)
    }

    public static func empty(): Person46 { Person46() }
}
//@InteropV2[ArkTS]
public func Person46Unpack(bytes: Array<Byte>): Person46 {
    fromBinary<Person46>(Person46Schema, bytes /*tomsg*/)
}

public let Phone46Schema: DescMessage = messageDesc<Phone46>(file_bigprotos_example4_proto, 26, [])

//@InteropV2[ArkTS]
public class Phone46 <: Message {
    public var phoneType: Int32/*PhoneType46*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType46*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone46>(Phone46Schema, this)
    }

    public static func empty(): Phone46 { Phone46() }
}
//@InteropV2[ArkTS]
public func Phone46Unpack(bytes: Array<Byte>): Phone46 {
    fromBinary<Phone46>(Phone46Schema, bytes /*tomsg*/)
}

public let SocialAccount46Schema: DescMessage = messageDesc<SocialAccount46>(file_bigprotos_example4_proto, 27, [])

//@InteropV2[ArkTS]
public class SocialAccount46 <: Message {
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
        toBinary<SocialAccount46>(SocialAccount46Schema, this)
    }

    public static func empty(): SocialAccount46 { SocialAccount46() }
}
//@InteropV2[ArkTS]
public func SocialAccount46Unpack(bytes: Array<Byte>): SocialAccount46 {
    fromBinary<SocialAccount46>(SocialAccount46Schema, bytes /*tomsg*/)
}

public type Example46_Kind46 = Int32
//@InteropV2[ArkTS] //enum value
public const Example46_Kind46__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example46 <: Message {
    public init(){}
}

public let A46Schema: DescMessage = messageDesc<A46>(file_bigprotos_example4_proto, 29, [])

//@InteropV2[ArkTS]
public class A46 <: Message {
    public let kind: RepeatedField<Int32/*Kind46*/>

    public init(
        kind!: RepeatedField<Int32/*Kind46*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A46>(A46Schema, this)
    }

    public static func empty(): A46 { A46() }
}
//@InteropV2[ArkTS]
public func A46Unpack(bytes: Array<Byte>): A46 {
    fromBinary<A46>(A46Schema, bytes /*tomsg*/)
}

public let Person47Schema: DescMessage = messageDesc<Person47>(file_bigprotos_example4_proto, 30, [])

//@InteropV2[ArkTS]
public class Person47 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone47>
    public let socialAccounts: RepeatedField<SocialAccount47>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone47> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount47> = RepeatedField(),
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
        toBinary<Person47>(Person47Schema, this)
    }

    public static func empty(): Person47 { Person47() }
}
//@InteropV2[ArkTS]
public func Person47Unpack(bytes: Array<Byte>): Person47 {
    fromBinary<Person47>(Person47Schema, bytes /*tomsg*/)
}

public let Phone47Schema: DescMessage = messageDesc<Phone47>(file_bigprotos_example4_proto, 31, [])

//@InteropV2[ArkTS]
public class Phone47 <: Message {
    public var phoneType: Int32/*PhoneType47*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType47*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone47>(Phone47Schema, this)
    }

    public static func empty(): Phone47 { Phone47() }
}
//@InteropV2[ArkTS]
public func Phone47Unpack(bytes: Array<Byte>): Phone47 {
    fromBinary<Phone47>(Phone47Schema, bytes /*tomsg*/)
}

public let SocialAccount47Schema: DescMessage = messageDesc<SocialAccount47>(file_bigprotos_example4_proto, 32, [])

//@InteropV2[ArkTS]
public class SocialAccount47 <: Message {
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
        toBinary<SocialAccount47>(SocialAccount47Schema, this)
    }

    public static func empty(): SocialAccount47 { SocialAccount47() }
}
//@InteropV2[ArkTS]
public func SocialAccount47Unpack(bytes: Array<Byte>): SocialAccount47 {
    fromBinary<SocialAccount47>(SocialAccount47Schema, bytes /*tomsg*/)
}

public type Example47_Kind47 = Int32
//@InteropV2[ArkTS] //enum value
public const Example47_Kind47__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example47 <: Message {
    public init(){}
}

public let A47Schema: DescMessage = messageDesc<A47>(file_bigprotos_example4_proto, 34, [])

//@InteropV2[ArkTS]
public class A47 <: Message {
    public let kind: RepeatedField<Int32/*Kind47*/>

    public init(
        kind!: RepeatedField<Int32/*Kind47*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A47>(A47Schema, this)
    }

    public static func empty(): A47 { A47() }
}
//@InteropV2[ArkTS]
public func A47Unpack(bytes: Array<Byte>): A47 {
    fromBinary<A47>(A47Schema, bytes /*tomsg*/)
}

public let Person48Schema: DescMessage = messageDesc<Person48>(file_bigprotos_example4_proto, 35, [])

//@InteropV2[ArkTS]
public class Person48 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone48>
    public let socialAccounts: RepeatedField<SocialAccount48>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone48> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount48> = RepeatedField(),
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
        toBinary<Person48>(Person48Schema, this)
    }

    public static func empty(): Person48 { Person48() }
}
//@InteropV2[ArkTS]
public func Person48Unpack(bytes: Array<Byte>): Person48 {
    fromBinary<Person48>(Person48Schema, bytes /*tomsg*/)
}

public let Phone48Schema: DescMessage = messageDesc<Phone48>(file_bigprotos_example4_proto, 36, [])

//@InteropV2[ArkTS]
public class Phone48 <: Message {
    public var phoneType: Int32/*PhoneType48*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType48*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone48>(Phone48Schema, this)
    }

    public static func empty(): Phone48 { Phone48() }
}
//@InteropV2[ArkTS]
public func Phone48Unpack(bytes: Array<Byte>): Phone48 {
    fromBinary<Phone48>(Phone48Schema, bytes /*tomsg*/)
}

public let SocialAccount48Schema: DescMessage = messageDesc<SocialAccount48>(file_bigprotos_example4_proto, 37, [])

//@InteropV2[ArkTS]
public class SocialAccount48 <: Message {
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
        toBinary<SocialAccount48>(SocialAccount48Schema, this)
    }

    public static func empty(): SocialAccount48 { SocialAccount48() }
}
//@InteropV2[ArkTS]
public func SocialAccount48Unpack(bytes: Array<Byte>): SocialAccount48 {
    fromBinary<SocialAccount48>(SocialAccount48Schema, bytes /*tomsg*/)
}

public type Example48_Kind48 = Int32
//@InteropV2[ArkTS] //enum value
public const Example48_Kind48__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example48 <: Message {
    public init(){}
}

public let A48Schema: DescMessage = messageDesc<A48>(file_bigprotos_example4_proto, 39, [])

//@InteropV2[ArkTS]
public class A48 <: Message {
    public let kind: RepeatedField<Int32/*Kind48*/>

    public init(
        kind!: RepeatedField<Int32/*Kind48*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A48>(A48Schema, this)
    }

    public static func empty(): A48 { A48() }
}
//@InteropV2[ArkTS]
public func A48Unpack(bytes: Array<Byte>): A48 {
    fromBinary<A48>(A48Schema, bytes /*tomsg*/)
}

public let Person49Schema: DescMessage = messageDesc<Person49>(file_bigprotos_example4_proto, 40, [])

//@InteropV2[ArkTS]
public class Person49 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone49>
    public let socialAccounts: RepeatedField<SocialAccount49>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone49> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount49> = RepeatedField(),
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
        toBinary<Person49>(Person49Schema, this)
    }

    public static func empty(): Person49 { Person49() }
}
//@InteropV2[ArkTS]
public func Person49Unpack(bytes: Array<Byte>): Person49 {
    fromBinary<Person49>(Person49Schema, bytes /*tomsg*/)
}

public let Phone49Schema: DescMessage = messageDesc<Phone49>(file_bigprotos_example4_proto, 41, [])

//@InteropV2[ArkTS]
public class Phone49 <: Message {
    public var phoneType: Int32/*PhoneType49*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType49*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone49>(Phone49Schema, this)
    }

    public static func empty(): Phone49 { Phone49() }
}
//@InteropV2[ArkTS]
public func Phone49Unpack(bytes: Array<Byte>): Phone49 {
    fromBinary<Phone49>(Phone49Schema, bytes /*tomsg*/)
}

public let SocialAccount49Schema: DescMessage = messageDesc<SocialAccount49>(file_bigprotos_example4_proto, 42, [])

//@InteropV2[ArkTS]
public class SocialAccount49 <: Message {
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
        toBinary<SocialAccount49>(SocialAccount49Schema, this)
    }

    public static func empty(): SocialAccount49 { SocialAccount49() }
}
//@InteropV2[ArkTS]
public func SocialAccount49Unpack(bytes: Array<Byte>): SocialAccount49 {
    fromBinary<SocialAccount49>(SocialAccount49Schema, bytes /*tomsg*/)
}

public type Example49_Kind49 = Int32
//@InteropV2[ArkTS] //enum value
public const Example49_Kind49__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example49 <: Message {
    public init(){}
}

public let A49Schema: DescMessage = messageDesc<A49>(file_bigprotos_example4_proto, 44, [])

//@InteropV2[ArkTS]
public class A49 <: Message {
    public let kind: RepeatedField<Int32/*Kind49*/>

    public init(
        kind!: RepeatedField<Int32/*Kind49*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A49>(A49Schema, this)
    }

    public static func empty(): A49 { A49() }
}
//@InteropV2[ArkTS]
public func A49Unpack(bytes: Array<Byte>): A49 {
    fromBinary<A49>(A49Schema, bytes /*tomsg*/)
}

public let Person410Schema: DescMessage = messageDesc<Person410>(file_bigprotos_example4_proto, 45, [])

//@InteropV2[ArkTS]
public class Person410 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone410>
    public let socialAccounts: RepeatedField<SocialAccount410>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone410> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount410> = RepeatedField(),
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
        toBinary<Person410>(Person410Schema, this)
    }

    public static func empty(): Person410 { Person410() }
}
//@InteropV2[ArkTS]
public func Person410Unpack(bytes: Array<Byte>): Person410 {
    fromBinary<Person410>(Person410Schema, bytes /*tomsg*/)
}

public let Phone410Schema: DescMessage = messageDesc<Phone410>(file_bigprotos_example4_proto, 46, [])

//@InteropV2[ArkTS]
public class Phone410 <: Message {
    public var phoneType: Int32/*PhoneType410*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType410*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone410>(Phone410Schema, this)
    }

    public static func empty(): Phone410 { Phone410() }
}
//@InteropV2[ArkTS]
public func Phone410Unpack(bytes: Array<Byte>): Phone410 {
    fromBinary<Phone410>(Phone410Schema, bytes /*tomsg*/)
}

public let SocialAccount410Schema: DescMessage = messageDesc<SocialAccount410>(file_bigprotos_example4_proto, 47, [])

//@InteropV2[ArkTS]
public class SocialAccount410 <: Message {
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
        toBinary<SocialAccount410>(SocialAccount410Schema, this)
    }

    public static func empty(): SocialAccount410 { SocialAccount410() }
}
//@InteropV2[ArkTS]
public func SocialAccount410Unpack(bytes: Array<Byte>): SocialAccount410 {
    fromBinary<SocialAccount410>(SocialAccount410Schema, bytes /*tomsg*/)
}

public type Example410_Kind410 = Int32
//@InteropV2[ArkTS] //enum value
public const Example410_Kind410__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example410 <: Message {
    public init(){}
}

public let A410Schema: DescMessage = messageDesc<A410>(file_bigprotos_example4_proto, 49, [])

//@InteropV2[ArkTS]
public class A410 <: Message {
    public let kind: RepeatedField<Int32/*Kind410*/>

    public init(
        kind!: RepeatedField<Int32/*Kind410*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A410>(A410Schema, this)
    }

    public static func empty(): A410 { A410() }
}
//@InteropV2[ArkTS]
public func A410Unpack(bytes: Array<Byte>): A410 {
    fromBinary<A410>(A410Schema, bytes /*tomsg*/)
}

public type PhoneType41 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType41__MOBILE410: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType41__HOME141: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType41__WORK241: Int32 = 2

public type Kind41 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind41__KA41: Int32 = 0

public type PhoneType42 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType42__MOBILE420: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType42__HOME142: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType42__WORK242: Int32 = 2

public type Kind42 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind42__KA42: Int32 = 0

public type PhoneType43 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType43__MOBILE430: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType43__HOME143: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType43__WORK243: Int32 = 2

public type Kind43 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind43__KA43: Int32 = 0

public type PhoneType44 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType44__MOBILE440: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType44__HOME144: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType44__WORK244: Int32 = 2

public type Kind44 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind44__KA44: Int32 = 0

public type PhoneType45 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType45__MOBILE450: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType45__HOME145: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType45__WORK245: Int32 = 2

public type Kind45 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind45__KA45: Int32 = 0

public type PhoneType46 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType46__MOBILE460: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType46__HOME146: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType46__WORK246: Int32 = 2

public type Kind46 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind46__KA46: Int32 = 0

public type PhoneType47 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType47__MOBILE470: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType47__HOME147: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType47__WORK247: Int32 = 2

public type Kind47 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind47__KA47: Int32 = 0

public type PhoneType48 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType48__MOBILE480: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType48__HOME148: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType48__WORK248: Int32 = 2

public type Kind48 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind48__KA48: Int32 = 0

public type PhoneType49 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType49__MOBILE490: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType49__HOME149: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType49__WORK249: Int32 = 2

public type Kind49 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind49__KA49: Int32 = 0

public type PhoneType410 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType410__MOBILE4100: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType410__HOME1410: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType410__WORK2410: Int32 = 2

public type Kind410 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind410__KA410: Int32 = 0
