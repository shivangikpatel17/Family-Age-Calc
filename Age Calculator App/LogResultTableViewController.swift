//
//  LogResultTableViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_18 on 27/07/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

protocol Myprotocol {
    func setLogDetails(DOB : String, BOT : String)
}


class LogResultTableViewController: UITableViewController
{
    var Profileobject : Person = Person()
    var Pid : Int32 = Int32()
    var delegate:Myprotocol?
    var Logs : NSMutableArray = NSMutableArray()
    var selectedLog : String = String()
    var resultArray : NSMutableArray = NSMutableArray()
    var FromLog : String = String()
    var BDate : String = String()
    var BTime : String = String()
    var Pidarray : NSMutableArray = NSMutableArray()
    let dh : DatabaseHelper = DatabaseHelper()
    
    override func viewWillAppear(_ animated: Bool) {
        
        let Clearall = UIBarButtonItem(title: "Clear", style: .plain, target: self, action: #selector(LogResultTableViewController.clearFavourite))// action:#selector(Class.MethodName) for swift 3
            self.navigationItem.rightBarButtonItem  = Clearall
            Logs = dh.getLog()
            self.tableView.reloadData()
    }

    func clearFavourite()
    {
        let alert = UIAlertController(title: "Delete", message: "Are you sure you want to clear?", preferredStyle: .alert)
        
        let deleteAction = UIAlertAction(title: "Yes", style: .default)
            
        {
            (action:UIAlertAction!) in
            let flag =
            self.dh.ClearAllFavourite()
            self.Logs = self.dh.getLog()
            self.title = "Logs (\(self.Logs.count))"
            self.tableView.reloadData()

        }
        let CancelAction = UIAlertAction(title: "No", style: .default) { (action:UIAlertAction!) in
            print("you have pressed No button");
        }
        alert.addAction(deleteAction)
        alert.addAction(CancelAction)
        self.present(alert, animated: true, completion: nil)
            }

    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 0.01
    }
    override func viewDidLoad()
    {
        super.viewDidLoad()
        
        let dh : DatabaseHelper = DatabaseHelper()
        Logs = dh.getLog()
        Profileobject = dh.selectPersonWherePID(_PersonID: Pid )
    }
    override func didReceiveMemoryWarning()
    {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int
    {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int
    {
        // #warning Incomplete implementation, return the number of rows
        return Logs.count
    }

        override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
        {
            let cell : LogTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell1", for: indexPath)as! LogTableViewCell
            let log: Person = Logs[indexPath.row]as!Person
            cell.lblLogDOB.text = log.DOB
            cell.lblLogBirthTime.text = log.BirthTime
            let l : Person = Logs.object(at:indexPath.row) as! Person
            return cell
        }
    
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath)
    {
        tableView.deselectRow(at: indexPath, animated: true)
        let l : Person = Logs.object(at: indexPath.row)as! Person
        delegate?.setLogDetails(DOB: l.DOB, BOT: l.BirthTime)
        //self.navigationController?.popViewController(animated: true)
    }
}
