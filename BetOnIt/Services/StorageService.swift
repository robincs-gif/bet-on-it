import Foundation
import Supabase

final class StorageService: Sendable {
    private let client = SupabaseService.shared.client

    func uploadProofMedia(betId: UUID, proofId: UUID, data: Data, isVideo: Bool) async throws -> String {
        let ext = isVideo ? "mp4" : "jpg"
        let path = "\(betId.uuidString)/\(proofId.uuidString).\(ext)"
        let contentType = isVideo ? "video/mp4" : "image/jpeg"

        try await client.storage
            .from(Constants.Storage.proofMediaBucket)
            .upload(path: path, file: data, options: .init(contentType: contentType))

        let publicUrl = try client.storage
            .from(Constants.Storage.proofMediaBucket)
            .getPublicURL(path: path)

        return publicUrl.absoluteString
    }

    func uploadAvatar(userId: UUID, data: Data) async throws -> String {
        let path = "\(userId.uuidString).jpg"

        try await client.storage
            .from(Constants.Storage.avatarsBucket)
            .upload(path: path, file: data, options: .init(contentType: "image/jpeg", upsert: true))

        let publicUrl = try client.storage
            .from(Constants.Storage.avatarsBucket)
            .getPublicURL(path: path)

        return publicUrl.absoluteString
    }
}
