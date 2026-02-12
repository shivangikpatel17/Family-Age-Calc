//
//  CandidateViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 18/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class CandidateViewController: UITableViewController {
    //navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Add" , style: .plain, target: self, action: #selector(addTapped))
    
    var Profiles : NSMutableArray = NSMutableArray()
    
    
    @IBOutlet weak var ProfileTable: UITableView!
        override func viewDidLoad() {
        super.viewDidLoad()
    }
   
    override func viewWillAppear(_ animated: Bool) {
        let dh : DatabaseHelper = DatabaseHelper()
        Profiles = dh.getProfileList()
        ProfileTable.delegate = self
        ProfileTable.dataSource = self
        ProfileTable.reloadData()
        print(Profiles.count)

    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
                return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return Profiles.count
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : ProListTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell",for:indexPath)as! ProListTableViewCell
        
        let  p : Profileinfo = Profiles.object(at: indexPath.row) as! Profileinfo
       
        cell.lblRelation.text = p.Relation
        cell.lblAge.text = String(p.AgeYears)
        cell.lblName.text = p.Name
        return cell
    }
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
}
