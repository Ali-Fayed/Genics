//
//  AppCollection.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import SwiftUI

/// One row builder across layouts. Attach native listStyle, swipeActions, refreshable,
/// scrollIndicators and other SwiftUI modifiers at the call site.
public struct AppCollection<Data: RandomAccessCollection, ID: Hashable, Row: View, Header: View, Footer: View, Empty: View>: View {
    private let data: Data
    private let id: KeyPath<Data.Element, ID>
    private let layout: AppCollectionLayout
    private let spacing: CGFloat?
    private let alignment: Alignment
    private let scrolls: Bool
    private let pinned: PinnedScrollableViews
    private let selection: Binding<Set<ID>>?
    private let delete: ((IndexSet) -> Void)?
    private let move: ((IndexSet, Int) -> Void)?
    private let row: (Data.Element) -> Row
    private let header: Header
    private let footer: Footer
    private let empty: Empty

    /// Selection, deletion and reordering are native list features.
    public init(
        _ data: Data,
        id: KeyPath<Data.Element, ID>,
        layout: AppCollectionLayout = .list,
        spacing: CGFloat? = nil,
        alignment: Alignment = .center,
        scrolls: Bool = true,
        pinned: PinnedScrollableViews = [],
        selection: Binding<Set<ID>>? = nil,
        onDelete: ((IndexSet) -> Void)? = nil,
        onMove: ((IndexSet, Int) -> Void)? = nil,
        @ViewBuilder row: @escaping (Data.Element) -> Row,
        @ViewBuilder header: () -> Header = { EmptyView() },
        @ViewBuilder footer: () -> Footer = { EmptyView() },
        @ViewBuilder empty: () -> Empty = { EmptyView() }
    ) {
        self.data = data
        self.id = id
        self.layout = layout
        self.spacing = spacing
        self.alignment = alignment
        self.scrolls = scrolls
        self.pinned = pinned
        self.selection = selection
        delete = onDelete
        move = onMove
        self.row = row
        self.header = header()
        self.footer = footer()
        self.empty = empty()
    }

    public var body: some View {
        if case .list = layout {
            List(selection: selection) {
                header
                if data.isEmpty {
                    empty
                } else {
                    rows.onDelete(perform: delete).onMove(perform: move)
                }
                footer
            }
            .appListBackground()
        } else if scrolls {
            ScrollView(layout.axis) { stack }
        } else {
            stack
        }
    }

    private var rows: ForEach<Data, ID, Row> {
        ForEach(data, id: id, content: row)
    }

    @ViewBuilder private var section: some View {
        Section {
            if data.isEmpty { empty } else { rows }
        } header: {
            header
        } footer: {
            footer
        }
    }

    @ViewBuilder private var stack: some View {
        switch layout {
        case .list: EmptyView()
        case .vStack:
            VStack(alignment: alignment.horizontal, spacing: spacing) { section }
        case .hStack:
            HStack(alignment: alignment.vertical, spacing: spacing) { section }
        case .lazyVStack:
            LazyVStack(alignment: alignment.horizontal, spacing: spacing, pinnedViews: pinned) { section }
        case .lazyHStack:
            LazyHStack(alignment: alignment.vertical, spacing: spacing, pinnedViews: pinned) { section }
        case .lazyVGrid(let columns):
            LazyVGrid(columns: columns, alignment: alignment.horizontal, spacing: spacing, pinnedViews: pinned) { section }
        case .lazyHGrid(let rows):
            LazyHGrid(rows: rows, alignment: alignment.vertical, spacing: spacing, pinnedViews: pinned) { section }
        }
    }
}
