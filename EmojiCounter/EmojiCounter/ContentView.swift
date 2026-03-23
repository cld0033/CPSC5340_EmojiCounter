//
//  ContentView.swift
//  EmojiCounter
//
//  Created by Chester Davidson on 3/22/26.
//

import SwiftUI

struct ContentView: View {
    @State var emojiList = ["😄", "😬", "🤣", "😝", "😎"]
    var body: some View {
          NavigationStack {
              List {
                  ForEach(emojiList, id: \.self) { emoji in
                      ListItem(emoji: emoji)
                  }
              }
              .listStyle(GroupedListStyle())
              .navigationTitle(Text("EmojiCounter"))
              .navigationBarTitleDisplayMode(.inline)
          }
          
    }
}

struct ListItem: View {
    var emoji : String
    
    var body: some View {
       
        HStack{
            Text(emoji)
                .font(.largeTitle)
            CounterItem()
        }
        
    }
}



struct CounterItem : View {
    @State var counter : Int = 0
    var body: some View {
        HStack {
            Text("Counter \(counter)")
            Spacer()
            Image(systemName: "plus")
                .imageScale(.large)
                .frame(width: 30, height: 30)
                .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray, lineWidth: 2)
                        )
                .onTapGesture {
                    counter += 1
                }
            Image(systemName: "minus")
                .imageScale(.large)
                .frame(width: 30, height: 30)
                .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray, lineWidth: 2)
                        )
                .onTapGesture {
                    counter -= 1
                }
    
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
