//
//  ContentView.swift
//  app2ai
//
//  Created by Aashrith Vithana on 7/29/25.
//

import SwiftUI

struct CheckboxItem {
    var name: String
    var isChecked: Bool
}

struct CheckboxView: View {
    @Binding var item: CheckboxItem
    
    var body: some View{
        HStack {
            Text(item.name)
            Spacer()
            Image(systemName: item.isChecked
                  ? "checkmark.circle.fill"
                  :"circle")
            .foregroundColor(item.isChecked ? .green : .gray)
            .onTapGesture {
                item.isChecked.toggle()
            }
        }
    }
}


struct ContentView: View {
    @State private var items = [
        CheckboxItem(name: "eat", isChecked: true),
        CheckboxItem(name: "drink water", isChecked: false),
        CheckboxItem(name: "sleep", isChecked: false)
    ]
    

    var body: some View{
        Button ("Add List") {
        }
        .offset(x: 150, y: 10)
        VStack(alignment: .leading) {
            HStack {
                Text("To Do List")
                    .font(.largeTitle)
                    .bold()
                Spacer()
                Button(action: {
                    items.append(CheckboxItem(name: "New Task", isChecked: false))
                }) {
                    Image(systemName: "plus")
                        .font(.title2)
                }
            }
            .padding([.horizontal, .top])
            List {
                ForEach($items, id: \.name) { $item in
                    CheckboxView(item: $item)
                }
            }
        }
    }
}

//struct CheckboxToggleStyle: ToggleStyle {
//
//}

#Preview {
//    CheckboxView(item: .constant(CheckboxItem(name: "Bath", isChecked: false)))
    ContentView()
}
