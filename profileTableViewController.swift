//
//  profileTableViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 17/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class profileTableViewController: UITableViewController {
    var Candidates : NSMutableArray = NSMutableArray()
var Profileobject : ProcessInfo = ProcessInfo()
    var Profiledetail : NSMutableArray = NSMutableArray()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let dh : DatabaseHelper = DatabaseHelper()
        Profiledetail = dh.getpersondetails()
        

    }
    override func viewWillAppear(_ animated: Bool) {
        let dh : DatabaseHelper = DatabaseHelper()
        Candidates = dh.getProfileList()
        self.tableView.reloadData()
    }


    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return Candidates.count
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell:ProListTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! ProListTableViewCell
        
        let c:Profileinfo = Candidates.object(at: indexPath.row) as! Profileinfo
        cell.lblName.text = c.Name
        cell.lblRelation.text = c.Relation
        cell.lblAge.text = "\(c.AgeYears) yrs"

        return cell
    }
    
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath)
    {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let c:Profileinfo = Profiledetail.object(at: indexPath.row) as! Profileinfo
        
        let cd : ProfileViewController = self.storyboard?.instantiateViewController(withIdentifier: "Cell") as! ProfileViewController
        
        cd.Profileobject = c
        self.navigationController?.pushViewController(cd, animated: true)
            }
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        
        return true
    }
}
