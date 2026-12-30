//
//  BrowseSelectionState.swift
//  BrowseFeature
//
//  Created by Vladimir Gusev on 02.05.2026.
//

import Foundation
import AnkiKit

struct BrowseSelectionState: Equatable, Sendable {
    var isSelectMode: Bool = false
    var selectedNoteIDs: Set<NoteID> = []

    var isEmpty: Bool { selectedNoteIDs.isEmpty }
    var count: Int { selectedNoteIDs.count }

    mutating func enterSelectMode(preselect: NoteID? = nil) {
        isSelectMode = true
        selectedNoteIDs = preselect.map { [$0] } ?? []
    }

    mutating func exitSelectMode() {
        isSelectMode = false
        selectedNoteIDs = []
    }

    mutating func toggle(_ id: NoteID) {
        if selectedNoteIDs.contains(id) {
            selectedNoteIDs.remove(id)
        } else {
            selectedNoteIDs.insert(id)
        }
    }

    mutating func toggleSelectAll(_ ids: [NoteID]) {
        selectedNoteIDs = containsAll(ids) ? [] : Set(ids)
    }

    func containsAll(_ ids: [NoteID]) -> Bool {
        !ids.isEmpty && selectedNoteIDs.count == ids.count && selectedNoteIDs.isSuperset(of: ids)
    }

    func contains(_ id: NoteID) -> Bool {
        selectedNoteIDs.contains(id)
    }
}
