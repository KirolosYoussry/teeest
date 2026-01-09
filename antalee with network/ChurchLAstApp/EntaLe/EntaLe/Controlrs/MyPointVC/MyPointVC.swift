//
//  MyPointVC.swift
//  EntaLe
//
//  Created by Mina Thabet on 18/09/2025.
//

import UIKit
import Alamofire

class MyPointVC: UIViewController , UITableViewDelegate , UITableViewDataSource {
    var pointList: [GetUserPoint] = []
    var userPoint: GetUserPoint?

    var details : [String] = []
    var Total_point = 0
    
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var lblTotalPoint: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        print("pointList count is \(pointList.count)")
        tableview.register(UINib(nibName: "MyPointCell", bundle: nil), forCellReuseIdentifier: "MyPointCell")
        tableview.delegate = self
        tableview.dataSource =  self
        
        requestGetPostsApi()
        print("pointList count is \(pointList.count)")
        tableview.reloadData()
    }
    
    @IBAction func BackAction(_ sender: Any) {
        tabBarController?.selectedIndex = 0
    }
    
    @IBAction func MenuAction(_ sender: Any) {
        openSideMenu()
    }
    
}


extension MyPointVC{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print("pointList count is \(pointList.count)")
        return pointList.count
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MyPointCell") as! MyPointCell
        let data = pointList[indexPath.row]
//        let detail = userPoint?.details?[indexPath.row]
        cell.setData(item: data.details!)
//        let detail = userPoint?.details?[indexPath.row]
//        cell.setData(item: detail!)
        return cell
    }
}


extension MyPointVC{
    
    func requestGetPostsApi(){
        var param: Parameters = [:]
        let user_ID = UserDefaults.standard.string(forKey: "saved_id") ?? ""
        APIServices.shared.getAPIData(endPointName: AllEndPoints.GetUserPoint.rawValue + "/" + user_ID, method: .get, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: URLEncoding.queryString) { (apiData: [GetUserPoint]? , error) in
            if let error = error {
                print(error)
                
            } else{
                
                if let resp = apiData {
                    self.lblTotalPoint.text = "\(self.Total_point)"
                    self.pointList = resp
//                    print("data is \(resp)")
                }
            }
           
        }
        
    }
}

