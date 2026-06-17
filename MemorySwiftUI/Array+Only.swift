//
//  Array+Only.swift
//  MemorySwiftUI
//
//  Created by Mateusz on 18/06/2026.
//

import Foundation

extension Array {
    var only: Element?  {
        count == 1 ? first: nil
    }
}
