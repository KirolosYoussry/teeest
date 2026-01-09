//
//  MainCell.swift
//  EntaLe
//
//  Created by Mina Thabet on 28/09/2025.
//

import UIKit
import SDWebImage

class MainCell: UITableViewCell,UICollectionViewDelegateFlowLayout,UICollectionViewDelegate,UICollectionViewDataSource {
    var imageURLs: [String] = []
//
//    var arrOfPostImage = [UIImage](){
//        didSet {
//            collectionview.reloadData()
//        }
//    }
    
    @IBOutlet weak var lblpost: UILabel!
    @IBOutlet weak var collectionview: UICollectionView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        let nib = UINib(nibName: "MainCollectionCell", bundle: nil)
        collectionview.register(nib, forCellWithReuseIdentifier: "MainCollectionCell")
        collectionview.delegate = self
        collectionview.dataSource = self
    }
        
        func configure(item: PostsModel) {
            lblpost.text = item.content
            imageURLs = item.images ?? []
            collectionview.reloadData()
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


    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
    return imageURLs.count
}

func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
    let cell = collectionview.dequeueReusableCell(withReuseIdentifier: "MainCollectionCell", for: indexPath) as! MainCollectionCell
    
    cell.config(imglink: imageURLs[indexPath.row])
    
    return cell

}
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionview.frame.width , height: collectionview.frame.height  )
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0

    }
    
    
    
    
    func SetPostData( postText : String)
    {
        lblpost.text = postText
        
    }
    
}
