

import Foundation
struct Post : Codable {
	let id : String?
	let isPined : Bool?
	let content : String?
	let createdDate : String?
	let postImages : [PostImages]?


}
