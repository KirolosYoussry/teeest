//
//  AddPostCell.swift
//  EntaLe
//
//  Created by Mina Thabet on 26/09/2025.
//

import UIKit

class AddPostCell: UICollectionViewCell {

    @IBOutlet weak var imgPhoto: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    
    func setPhoto(image : UIImage)
    {
        imgPhoto.image = image
    }
}
