//
//  MyPointCell.swift
//  EntaLe
//
//  Created by YoussefRomany on 01/01/2026.
//

import UIKit

class MyPointCell: UITableViewCell {
//    var details : [String] = []
    @IBOutlet weak var LblPointCount: UILabel!
    @IBOutlet weak var LblPointName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setData(item : Details){
//        LblPointName.text = item.details?[1]
//        LblPointCount.text = "\(item.details?[3])"
        LblPointName.text = item.pointTypeAr ?? item.pointType
        LblPointCount.text = "\(item.totalPoints ?? 0)"
    }
}
