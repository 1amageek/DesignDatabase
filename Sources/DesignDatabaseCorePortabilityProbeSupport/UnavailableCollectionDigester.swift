import CircuiteFoundation

struct UnavailableCollectionDigester: ContentDigesting {
  func digest(
    using algorithm: ContentDigestAlgorithm,
    limits: ContentDigestSessionLimits,
    _ body: (borrowing ContentDigestUpdateLease) throws(ContentDigestError) -> Void
  ) throws(ContentDigestError) -> ContentDigestResult {
    throw .backendUnavailable(reason: "Collection portability failure probe.")
  }
}
