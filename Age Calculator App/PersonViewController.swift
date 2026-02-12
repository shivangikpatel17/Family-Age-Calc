//
//  PersonViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_18 on 25/08/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class PersonViewController: UIViewController,UITableViewDelegate, UITableViewDataSource
{
    var sum:Int32 = 0
    var Profiles : NSMutableArray = NSMutableArray()
    var profileobj : Profileinfo = Profileinfo()
    @IBOutlet weak var Averagevalue: UILabel!
    @IBOutlet weak var lblAverage: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblRelation: UILabel!
    @IBOutlet weak var lblAge: UILabel!
    
    @IBOutlet weak var ProfileTable: UITableView!
    var ageaverage : Double = Double()
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool)
    {
        let dh : DatabaseHelper = DatabaseHelper()
        Profiles = dh.getProfileList()
        ageaverage = 0
        sum = 0
        calculate()
        ProfileTable.reloadData()
        print(Profiles.count)
        if Profiles.count == 0
        {
            lblName.isHidden = true
            lblRelation.isHidden = true
            lblAge.isHidden = true
            lblAverage.isHidden = true
        }
        else{
            lblName.isHidden = false
            lblRelation.isHidden = false
            lblAge.isHidden = false
            lblAverage.isHidden = false
        }
        
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
     func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Profiles.count
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 1.0
    }
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : ProListTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell",for:indexPath)as! ProListTableViewCell
        let  p : Profileinfo = Profiles.object(at: indexPath.row) as! Profileinfo
        cell.lblRelation.text = p.Relation
        cell.lblAge.text = String(p.AgeYears)
        cell.lblName.text = p.Name
        return cell
    }
     func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
        func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCellEditingStyle, forRowAt indexPath: IndexPath)
    {
          let  p : Profileinfo = Profiles.object(at: indexPath.row) as! Profileinfo
        
        if (editingStyle == UITableViewCellEditingStyle.delete)
        {
            let  dh : DatabaseHelper = DatabaseHelper()
            let alert = UIAlertController(title: "Delete", message: "Are you sure you want to delete detail?", preferredStyle: .alert)
            
            let deleteAction = UIAlertAction(title: "Yes", style: .default)
                
            {
                (action:UIAlertAction!) in
                let flag = dh.deleteCandidateWhereCandidateID(p.ProfileID)
                        self.Profiles.removeAllObjects()
                        self.Profiles = dh.getProfileList()
                        self.ageaverage = 0
                        self.sum = 0
                        tableView.reloadData()
                        self.calculate()
            }
            let CancelAction = UIAlertAction(title: "No", style: .default) { (action:UIAlertAction!) in
                print("you have pressed No button");
            }
            alert.addAction(deleteAction)
            alert.addAction(CancelAction)
        self.present(alert, animated: true, completion: nil)
        }
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let backItem = UIBarButtonItem()
        backItem.title = "Back"
        navigationItem.backBarButtonItem = backItem
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath)
    {
        let p : ProfileViewController = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! ProfileViewController
         let  pp : Profileinfo = Profiles.object(at: indexPath.row) as! Profileinfo
        p.update = 1
        p.nameid = pp.ProfileID
        p.DOB = pp.DOB
        p.name = pp.Name
        p.relation = pp.Relation
        p.fromscreen = "cell"
        //calculate()
        tableView.deselectRow(at: indexPath, animated: true)
        
        self.navigationController?.pushViewController( p, animated: true)
    }
    func calculate()
    {
        if Profiles.count == 0
        {
            Averagevalue.text = ""
            lblName.isHidden = true
            lblRelation.isHidden = true
            lblAge.isHidden = true
            lblAverage.isHidden = true
        }
        for i in 0 ..< Profiles.count
        {
            let  p : Profileinfo = Profiles.object(at: i) as! Profileinfo
            print(p.AgeYears)
            if(p.AgeYears != "")
            {
                sum = sum + Int32(p.AgeYears)!
                ageaverage = Double(sum/Int32(Profiles.count))
                Averagevalue.text = String(ageaverage)
            }
        }
    }
}
