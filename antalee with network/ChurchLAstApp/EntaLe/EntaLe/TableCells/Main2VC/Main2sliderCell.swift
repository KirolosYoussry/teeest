//
//  Main2sliderCell.swift
//  EntaLe
//
//  Created by Mina Thabet on 02/10/2025.
//

import UIKit

class Main2sliderCell: UITableViewCell , UICollectionViewDelegate ,UICollectionViewDataSource ,UICollectionViewDelegateFlowLayout {

    var ArrOfImg = [UIImage]()
    @IBOutlet weak var addPostButton: UIButton!
    @IBOutlet weak var collectionView: UICollectionView!
    override func awakeFromNib() {
        ArrOfImg.append(UIImage(named: "2")!)
        ArrOfImg.append(UIImage(named: "2")!)
        ArrOfImg.append(UIImage(named: "2")!)
        ArrOfImg.append(UIImage(named: "2")!)
        super.awakeFromNib()
        setupCollection()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    private func setupCollection() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(UINib(nibName: "SliderCell", bundle: nil), forCellWithReuseIdentifier: "SliderCell")
        
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ArrOfImg.count
        
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SliderCell", for: indexPath) as! SliderCell
//        cell.ImgSliderPhoto.image = UIImage(named: "2")
        cell.SetData(image: ArrOfImg[indexPath.row])
               return cell
     
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
    }
    
}
