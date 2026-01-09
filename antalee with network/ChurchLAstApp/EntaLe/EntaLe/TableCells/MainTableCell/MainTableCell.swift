
import UIKit

class MainTableCell: UITableViewCell, UICollectionViewDelegateFlowLayout
,UICollectionViewDelegate,UICollectionViewDataSource
{
   
    @IBOutlet weak var collectionview: UICollectionView!
    
    
    @IBOutlet weak var lblpost: UILabel!
    var arrOfPostImage = [UIImage]()
    {
        didSet {
            collectionview.reloadData()
        }
    }
   
    override func awakeFromNib() {
        super.awakeFromNib()
        let nib = UINib(nibName: "MainCollectionCell", bundle: nil)
        collectionview.register(nib, forCellWithReuseIdentifier: "MainCollectionCell")
        collectionview.delegate = self
        collectionview.dataSource = self
        collectionview.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrOfPostImage.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionview.dequeueReusableCell(withReuseIdentifier: "MainCollectionCell", for: indexPath) as! MainCollectionCell
        let Data = arrOfPostImage[indexPath.row]
//        cell.SetImg(image: Data)
        collectionview.reloadData()
        return cell

    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionview.frame.width , height: collectionview.frame.height )
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0

    }
    
    
    func SetPostData( postText : String)
    {
//        lblpost.text = postText
        lblpost.text = "koko"
    }
}
