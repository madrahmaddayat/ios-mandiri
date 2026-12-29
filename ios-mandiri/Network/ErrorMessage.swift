//
//  ErrorMessage.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

extension Error {
    var displayMessage: String {
        switch self as? NetworkError {
        case .noConnection: return "Tidak ada koneksi internet."
        case .unauthorized: return "Akses ditolak. Silakan coba lagi dan periksa credential."
        case .server: return "Internal Server Error"
        default: return "Terjadi kesalahan. Silakan coba lagi."
        }
    }
}
