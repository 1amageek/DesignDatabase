import CircuiteFoundation
import DesignDatabaseCore

actor RevocableRetentionReadAuthorizer: DesignDatabaseAuthorizing {
  private var readAuthorized = true

  func setReadAuthorized(_ value: Bool) { readAuthorized = value }

  func authorizeRequestedGrants(_ grants: DesignDatabaseAuthorizationGrantSet,
    for subject: DesignAuthorizationSubjectScopeID) async throws(DesignDatabaseError) -> DesignDatabaseAuthorizationGrantSet {
    grants
  }

  func authorize(_ grant: DesignDatabaseAuthorizationGrant,
    for subject: DesignAuthorizationSubjectScopeID) async throws(DesignDatabaseError) {
    if grant == .read && !readAuthorized { throw .unauthorized(grant: grant, subjectScopeID: subject) }
  }
}
