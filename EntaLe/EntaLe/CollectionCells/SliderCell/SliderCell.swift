//
//  SliderCell.swift
//  EntaLe
//
//  Created by Mina Thabet on 24/09/2025.
//

import UIKit

class SliderCell: UICollectionViewCell {

    @IBOutlet weak var ImgSliderPhoto: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func SetData(image : UIImage){
        ImgSliderPhoto.image = image
    }

}
