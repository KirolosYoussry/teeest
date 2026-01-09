//
//  Main2VC.swift
//  EntaLe
//
//  Created by Mina Thabet on 02/10/2025.
//

import UIKit
import Alamofire

class Main2VC: UIViewController , UITableViewDelegate, UITableViewDataSource {
    
    var i = 0
    var ArrOfImg = [UIImage]()
    var PostsList: [PostsModel] = []
    @IBOutlet weak var tableview: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        requestGetPostsApi()
        tableview.register(UINib(nibName: "Main2sliderCell", bundle: nil), forCellReuseIdentifier: "Main2sliderCell")
        tableview.register(UINib(nibName: "MainCell", bundle: nil), forCellReuseIdentifier: "MainCell")
        tableview.delegate = self
        tableview.dataSource =  self
        tableview.reloadData()
    }
    func intiateTabBar(){
        let vc = TabBarVC()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0
        {
            return 1
            
        }
        else {
            return PostsList.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "Main2sliderCell") as! Main2sliderCell
            while(i < ArrOfImg.count){
                
                let img = ArrOfImg[indexPath.row]
                cell.ArrOfImg.append(img)
                i += 1
            }
                return cell
            }
        else
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "MainCell") as! MainCell
            let data = PostsList[indexPath.row]
            cell.configure(item: data)
            return cell
            
        }
    }
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
           if indexPath.section == 0
            {
               return 300
           }
                else
            {
                    return 400
//                    return UITableView.automaticDimension

                } }
    
    }
extension Main2VC{
    func requestGetPostsApi(){
        let user_ID = UserDefaults.standard.string(forKey: "saved_id")
        print("id id : \(user_ID)")
        var param: Parameters = [:]
        APIServices.shared.getAPIData(endPointName: AllEndPoints.POST_API.rawValue+"?pageIndex=1&pageSize=10", method: .get, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: URLEncoding.queryString) { (apiData: [PostsModel]? , error) in
            
            if let error = error {
                print(error)
                
            }else{
                if let resp = apiData {
                    self.PostsList = resp
                    self.tableview.reloadData()
                }else{
                    
                    
                }
            }
        }
    }
}
