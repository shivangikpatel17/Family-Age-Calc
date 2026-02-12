//
//  LogViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 21/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class LogViewController: UITableViewController {
    var Cand : NSMutableArray = NSMutableArray()

    
    var Logs : NSMutableArray = NSMutableArray()
    
    
    @IBOutlet var LogView: UITableView!
        override func viewDidLoad() {
        
        super.viewDidLoad()
        let dh : DatabaseHelper = DatabaseHelper()
        Logs = dh.getLog()
        LogView.delegate = self
        LogView.dataSource = self
        LogView.reloadData()
        print(Logs.count)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    override func viewWillAppear(_ animated: Bool) {
        let dh : DatabaseHelper = DatabaseHelper()
        Cand = dh.getLog()
        self.tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Logs.count
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : LogTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell1",for:indexPath)as! LogTableViewCell
        
        let  l : Person = Logs.object(at: indexPath.row) as! Person
        
        cell.lblLogDOB.text = String(l.DOB)
        cell.lblLogBirthTime.text = String(l.BirthTime)
        
        return cell
    }
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let pf : ViewController = self.storyboard?.instantiateViewController(withIdentifier: "persondetails") as! ViewController
        
        let l : Person = Logs.object(at: (indexPath as NSIndexPath).row) as! Person
      //pf.Pid = Person.PID
        self.navigationController?.pushViewController(pf, animated: true)
    }
}
