import Foundation
import Supabase

final class SupabaseService: @unchecked Sendable {
    static let shared = SupabaseService()

    let client: SupabaseClient

    private init() {
        let projectUrl = URL(string: "https://yzgfkaqebmzdhuxacpot.supabase.co")!
        let anonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl6Z2ZrYXFlYm16ZGh1eGFjcG90Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NjkzNDQsImV4cCI6MjA4NzQ0NTM0NH0.P4vawsbOa2iIQpAIFmKRUPQGdmtjc4sfhBlCh_OLB20"

        client = SupabaseClient(
            supabaseURL: projectUrl,
            supabaseKey: anonKey
        )
    }
}
