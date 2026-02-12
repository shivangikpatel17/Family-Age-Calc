//
//  ProfileViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 18/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class ProfileViewController: UIViewController {
    var name : String = ""
    var relation : String = ""
    var DOB : String = ""
    var BirthTime : String = ""
    var date : UIDatePicker = UIDatePicker()
    let calendar = Calendar.current
    var ageYear : Int32 = Int32()
    var startyear : Int32 = Int32()
    var startMonth : Int32 = Int32()
    var startDate : Int32 = Int32()
    var endMonth : Int32 = Int32()
    var endDate : Int32 = Int32()
    var endyear : Int32 = Int32()
    var nameid : Int32 = Int32()
    var updatecheck :Int32 = Int32()
    var editarray : Profileinfo = Profileinfo()
    var Profileobject : Profileinfo = Profileinfo()
    var update : Int32 = Int32()
    let dh : DatabaseHelper = DatabaseHelper()
    var fromscreen : String = String()
    let datePickerView : UIDatePicker = UIDatePicker()
    let datePickerView1 : UIDatePicker = UIDatePicker()

    
    @IBOutlet weak var button: UIButton!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtRelation: UITextField!
    @IBOutlet weak var txtDOB: UITextField!
    @IBOutlet weak var txtBirthTime: UITextField!
    
    @IBAction func Save(_ sender: Any)
    {
      //  txtBirthTime.text = "00:00"
        var flag :Bool = false
        txtName.resignFirstResponder()
        txtDOB.resignFirstResponder()
        txtRelation.resignFirstResponder()
        txtBirthTime.resignFirstResponder()
        
        if txtName.text != ""
        {
            name = txtName.text!
            flag = true
        }
        else
        {
            flag = false
        }
        if txtRelation.text != ""
        {
            relation = txtRelation.text!
            flag = true
        }
        else
        {
            flag = false
        }

        if txtDOB.text != ""
        {
            DOB = txtDOB.text!
            flag = true
        }
        else
        {
            flag = false
        }
        if txtBirthTime.text != ""
        {
            BirthTime = txtBirthTime.text!

        }
        else
        {
            BirthTime = "00:00"
        }
        if flag == true
        {
            datecomponent()
            ageYear = endyear-startyear
        
            let dh : DatabaseHelper = DatabaseHelper()
            var success : Bool = Bool()
            if update == 0
            {
                
                let insertQuery = "insert into MST_profiles(Name,Relation,DOB,BirthTime,AgeYears) values ('\(name)','\(relation)','\(DOB)','\(BirthTime)','\(ageYear)')"
                print("\(insertQuery)")
                
                success = dh.insertCandidate(insertQuery)
                if success
                {
                self.navigationController?.popViewController(animated: true)
                }
            }
        }
        else
        {
            if txtName.text == ""
            {
                let alert = UIAlertController(title: "Please Enter Name", message: "", preferredStyle: .alert)
                let OKAction = UIAlertAction(title: "OK", style: .default)
                { (action:UIAlertAction!) in
                    print("you have pressed OK button");
                }
                alert.addAction(OKAction)
                self.present(alert, animated: true, completion: nil)
            }
            if txtRelation.text == ""
            {
            let alert = UIAlertController(title: "Please Enter Relation", message: "", preferredStyle: .alert)
            let OKAction = UIAlertAction(title: "OK", style: .default)
            { (action:UIAlertAction!) in
                print("you have pressed OK button");
            }
            alert.addAction(OKAction)
            self.present(alert, animated: true, completion: nil)
            }
            if txtDOB.text == ""
            {
                let alert = UIAlertController(title: "Please Enter Date Of Birth", message: "", preferredStyle: .alert)
                let OKAction = UIAlertAction(title: "OK", style: .default)
                { (action:UIAlertAction!) in
                    print("you have pressed OK button");
                }
                alert.addAction(OKAction)
                self.present(alert, animated: true, completion: nil)
            }
            if txtBirthTime.text == ""
            {
                txtBirthTime.text = "00:00"

            }
        }
        
        var p : Profileinfo = Profileinfo()
        var Profile1 : NSMutableArray = NSMutableArray()
        var flag1 : Int32 = Int32()
        var a : Profileinfo = Profileinfo()
        
        a.DOB = txtDOB.text!
        if txtBirthTime.text == ""
        {
            a.BirthTime = "00:00"
        }
        else{
        a.BirthTime = txtBirthTime.text!
        }
        a.Relation = txtRelation.text!
        a.Name = txtName.text!
        a.ProfileID = editarray.ProfileID
        a.AgeYears = String(ageYear)
        if update == 1
        {
            datePickerView1.date = Date()
            datePickerView.date = Date()
            dh.updateProfileList(p: a)
        }
        self.navigationController?.popViewController(animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if fromscreen == "cell"
        {
            button.setTitle("Update", for: UIControlState())
        }
        self.hideKeyboard()
        let dh : DatabaseHelper = DatabaseHelper()
        
        editarray = dh.editperson(_PersonID: nameid)
        txtName.text = editarray.Name
        txtBirthTime.text = editarray.BirthTime
        txtDOB.text = editarray.DOB
        
        txtRelation.text = editarray.Relation
        
        
        //self.navigationController?.navigationBar.tintColor = UIColor.black
        //self.navigationItem.backBarButtonItem?.title="Back"
        navigationItem.title = "Profile"
        
        
        datePickerView.maximumDate = Date()
        
        let dateFormat: DateFormatter = DateFormatter()
        let dateFormat1: Timer = Timer()
        
        datePickerView.datePickerMode = UIDatePickerMode.date
        datePickerView1.datePickerMode = UIDatePickerMode.time
        
        txtDOB.inputView = datePickerView
        datePickerView.addTarget(self,action:#selector(ViewController.handleDatePicker(_:)),for:UIControlEvents.valueChanged)
        
        txtBirthTime.inputView = datePickerView1
        datePickerView1.addTarget(self,action:#selector(ViewController.handleDatePicker1(_:)),for:UIControlEvents.valueChanged)
        
        let date = NSDate()
        let calendar = NSCalendar.current
        
        endDate = Int32(calendar.component(.day, from: date as Date))
        endMonth = Int32(calendar.component(.month, from: date as Date))
        endyear = Int32(calendar.component(.year, from: date as Date))
        var minDateComponent = calendar.dateComponents([.day,.month,.year], from: Date())
        minDateComponent.day = Int(endDate)
        minDateComponent.month = Int(endMonth)
        minDateComponent.year = Int(endyear-100)
        let mindate = calendar.date(from: minDateComponent)
        print("min date:\(mindate)")
        datePickerView.minimumDate = mindate! as Date
        let toolBar = UIToolbar()
        toolBar.barStyle = .default
        toolBar.isTranslucent = true
        
        let space = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "Done",
                                         style: .done,
                                         target: self,
                                         action: #selector(doneDatePickerPressed(sender:)))
        doneButton.tintColor = UIColor.black
        toolBar.setItems([space, doneButton], animated: false)
        toolBar.isUserInteractionEnabled = true
        toolBar.sizeToFit()
        
        let toolBar1 = UIToolbar()
        toolBar1.barStyle = .default
        toolBar1.isTranslucent = true
        
        let space1 = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton1 = UIBarButtonItem(title: "Done",
                                          style: .done,
                                          target: self,
                                          action: #selector(doneButtonForTime(sender:)))
        doneButton1.tintColor = UIColor.black
        toolBar1.setItems([space1, doneButton1], animated: false)
        toolBar1.isUserInteractionEnabled = true
        toolBar1.sizeToFit()

        
        
        
        txtDOB.inputAccessoryView = toolBar
        txtBirthTime.inputAccessoryView = toolBar1
    }
    
    func doneDatePickerPressed(sender: UIBarButtonItem) {
        if txtDOB.text == ""
        {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            txtDOB.text = formatter.string(from: date)
            
        }

        print("done button clicked.")
        self.view.endEditing(true)
    }
    
    
    func doneButtonForTime(sender : UIBarButtonItem)
    {
        if txtBirthTime.text == ""
        {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm"
            txtBirthTime.text = formatter.string(from: date)
            
        }
        print("done button clicked.")
        self.view.endEditing(true)
        
    }

    func handleDatePicker(_ sender:UIDatePicker){
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        txtDOB.text  = dateFormatter.string(from:sender.date)
        let component = Calendar.component(calendar)
        
        var byear = calendar.component(.year, from:sender.date)
        var bmonth = calendar.component(.month, from:sender.date)
        var bdate = calendar.component(.day, from:sender.date)
        startyear=Int32(byear)
        startMonth=Int32(bmonth)
        startDate = Int32(bdate)
    }
    func handleDatePicker1(_ sender:UIDatePicker){
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm"
        txtBirthTime.text  = dateFormatter.string(from:sender.date)
    }
    func datecomponent()
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let sender = dateFormatter.date(from:txtDOB.text! )
        // txtBDate.text  = dateFormatter.string(from:sender.date)
        let component = Calendar.component(calendar)
        
        var byear = calendar.component(.year, from:sender!)
        var bmonth = calendar.component(.month, from:sender!)
        var bdate = calendar.component(.day, from:sender!)
        startyear=Int32(byear)
        startMonth=Int32(bmonth)
        startDate = Int32(bdate)
}
}
