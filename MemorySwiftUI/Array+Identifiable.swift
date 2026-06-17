//
//  Array+Identifiable.swift
//  MemorySwiftUI
//
//  Created by Mateusz on 17/06/2026.
//


extension Array where Element: Identifiable {
    func firstIndex(matching: Element) -> Int? {
        for index in 0..<self.count {
            if self[index].id == matching.id {
                return index
            }
        }
        return nil
    }
}
