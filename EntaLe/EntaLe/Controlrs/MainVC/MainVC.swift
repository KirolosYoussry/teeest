//
//  MainVC.swift
//  EntaLe
//
//  Created by Mina Thabet on 23/09/2025.
//

import UIKit

class MainVC: UIViewController ,UICollectionViewDelegate,UICollectionViewDataSource , UITableViewDelegate , UITableViewDataSource ,UICollectionViewDelegateFlowLayout{
    
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var collection: UICollectionView!
   
    let post : [(title: String, postImg: [UIImage])] = [
        (" اجتماع انت لي كل يوم جمعه الساعه5 جامعه وخريجين وخريجين",
         [UIImage(named: "1")!,UIImage(named: "2")!]),
        ("اجتماع انت لي كل يوم جمعه الساعه5 جامعه وخريجين",
         [UIImage(named: "1")!,UIImage(named: "2")!]) ]
    
    
    var ArrOfImg = [UIImage]()
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //topslider
        ArrOfImg.append(UIImage(named: "2")!)
        ArrOfImg.append(UIImage(named: "2")!)
        ArrOfImg.append(UIImage(named: "2")!)
        ArrOfImg.append(UIImage(named: "2")!)
        let nib = UINib(nibName: "SliderCell", bundle: nil)
        collection.register(nib, forCellWithReuseIdentifier: "SliderCell")
        collection.delegate = self
        collection.dataSource = self

        tableView.register(UINib(nibName: "MainCell", bundle: nil), forCellReuseIdentifier: "MainCell")
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
        
        
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ArrOfImg.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collection.dequeueReusableCell(withReuseIdentifier: "SliderCell", for: indexPath) as! SliderCell
        let img = ArrOfImg[indexPath.row]
        cell.SetData(image: img)
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collection.frame.width , height: collection.frame.width )
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
        
    }
    
    // tableView function
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        print("num \(post.count)")
        return post.count
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MainCell") as! MainCell
        let data = post[indexPath.row]
        print("in second")
       cell.SetPostData(postText: data.title)
//        cell.arrOfPostImage = data.postImg
        
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
     


}
