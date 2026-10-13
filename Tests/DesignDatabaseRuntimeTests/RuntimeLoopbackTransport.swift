import DesignDatabaseService

actor RuntimeLoopbackTransport: DesignDatabaseServiceWireTransport {
  private let dispatcher: DesignDatabaseServiceRemoteDispatcher
  private var isClosed = false

  init(dispatcher: DesignDatabaseServiceRemoteDispatcher) {
    self.dispatcher = dispatcher
  }

  func exchange(_ frame: [UInt8], timeout: Duration)
    async throws(DesignDatabaseServiceWireTransportError) -> [UInt8] {
    guard !isClosed else { throw .closed }
    guard timeout > .zero else { throw .deadlineExceeded }
    do { return try await dispatcher.dispatch(frame) }
    catch { throw .invalidFrame(error) }
  }

  func close() async throws(DesignDatabaseServiceWireTransportError) {
    isClosed = true
  }
}
