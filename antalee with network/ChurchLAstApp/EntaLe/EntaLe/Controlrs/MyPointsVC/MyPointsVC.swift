//
//  MyPointsVC.swift
//  EntaLe
//
//  Created by YoussefRomany on 01/01/2026.
//

import UIKit

class MyPointsVC: UIViewController , UITableViewDelegate , UITableViewDataSource {
    
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        tableview.register(UINib(nibName: "MyPointCell", bundle: nil), forCellReuseIdentifier: "MyPointCell")
        tableview.delegate = self
        tableview.dataSource =  self
    }


}

extension MyProfileVC{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        <#code#>
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        <#code#>
    }
}
