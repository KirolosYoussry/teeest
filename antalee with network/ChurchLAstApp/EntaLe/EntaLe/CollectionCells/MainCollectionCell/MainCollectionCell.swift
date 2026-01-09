//
//  MainCollectionCell.swift
//  EntaLe
//
//  Created by Mina Thabet on 25/09/2025.
//

import UIKit
import SDWebImage
class MainCollectionCell: UICollectionViewCell {
    @IBOutlet weak var ImgOfPost: UIImageView!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ImgOfPost.image = nil
    
    }

    func config(imglink : String )
    {
        print(imglink)
        setImage(from: imglink, imageView: ImgOfPost)
    }
    func setImage(from urlString: String?, imageView: UIImageView) {
        guard let urlString = urlString,
              let url = URL(string: urlString) else {
            imageView.image = UIImage(named: "placeholder")
            return
        }

        imageView.sd_setImage(
            with: url,
            placeholderImage: UIImage(named: "placeholder"),
            options: [.retryFailed, .continueInBackground],
            completed: nil
        )
    }

    
}
