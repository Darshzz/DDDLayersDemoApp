//
//  UserDetailRowView.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 14/03/26.
//

import SwiftUI

struct UserDetailRowView: View {
    
    var user: UserModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text(user.title)
                .fontWeight(.semibold)
            Text(user.body)
        }
        .padding(5)
    }
}

#Preview {
    UserDetailRowView(user: UserModel(id: 1, title: "sunt aut facere repellat provident occaecati excepturi optio reprehenderit", body: "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"))
}
