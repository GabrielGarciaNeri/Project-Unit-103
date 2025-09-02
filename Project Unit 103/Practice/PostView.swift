//
//  PostView.swift
//  Project Unit 103
//
//  Created by Jr . on 8/29/25.
//

import SwiftUI

class PostModel: ObservableObject {
    @Published var likecount: Int
    @Published var caption: String
    
    let imageName: String
    let date: String
    
    init( caption: String, imageName: String, likecount: Int = 0, date: String) {
        
        self.caption = caption
        self.imageName = imageName
        self.date = date
        self.likecount = likecount
    }
}
    
   
    struct PostView: View {
        @ObservedObject var post: PostModel
        @State private var isliked: Bool = false
        
        var body: some View {
            VStack(alignment: .leading) {
                HStack{
                    Image(systemName: "person.circle")
                        .imageScale(.large)
                    Text("Username")
                        .font(.caption)
                }
                Image(post.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 200)
                
                HStack{
                    //heart -> view
                    LikeButton(isLiked: $isliked )
                    Text("\(post.likecount)")
                }
                Text(post.caption)
                    .font(.headline)
                Text(post.date)
                
                
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
            .onChange(of: isliked) {
                if isliked {
                    // increment the post.likecount +1
                    post.likecount += 1
                }else {
                    //decrease the post.likecount - 1
                    post.likecount -= 1
                }
            }
        }
    }
    
    struct LikeButton: View {

        @Binding var isLiked: Bool

        var body: some View {
            Button{
                isLiked.toggle()
            }label: {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .foregroundColor(isLiked ? .red : .gray)
                    .imageScale(.large)
            }
        }
    }


#Preview {
    let newPost: PostModel = .init(
        caption: "Beach Time",
        imageName: "Beach",
        likecount: 100000,
        date: "August 29, 2025"
        
    )
    PostView(post: newPost)
}
