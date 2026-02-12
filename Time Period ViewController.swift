//
//  Time Period ViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_18 on 15/10/16.
//  Copyright © 2016 diet. All rights reserved.
//

import UIKit

class Time_Period_ViewController: UIViewController {
    var date : UIDatePicker = UIDatePicker()
    let calendar = Calendar.current
    let datePickerView : UIDatePicker = UIDatePicker()
    let datePickerView1 : UIDatePicker = UIDatePicker()

    @IBOutlet weak var lblAgeDays: UILabel!
    @IBOutlet weak var clearout: UIButton!
    @IBOutlet weak var calculateout: UIButton!
    @IBOutlet weak var lblAgeYears: UILabel!
    @IBOutlet weak var lblAgeMonths: UILabel!
    @IBOutlet weak var txtToDate: UITextField!
    @IBOutlet weak var txtFDate: UITextField!
    var startYear : Int32 = Int32()
    var startMonth : Int32 = Int32()
    var startDate : Int32 = Int32()
    var endDate : Int32 = Int32()
    var endMonth : Int32 = Int32()
    var endYear : Int32 = Int32()
    var ageYear : Int32 = Int32()
    var ageMonth : Int32 = Int32()
    var ageDate : Int32 = Int32()

    @IBOutlet weak var alllabelview: UIView!
    
    @IBAction func Calculate(_ sender: Any) {
        var flag : Bool = false
        
        if txtToDate.text == ""{
            flag = true
        }
        else{
            flag = false
        }
        if txtFDate.text == "" {
            flag = true
        }
        else
        {
            flag = false
        }
        
        
        if flag == false
        {
            
        ageYear = endYear-startYear
        if endMonth>=startMonth
        {
            ageMonth = endMonth-startMonth
        }
        else
        {
            ageMonth = endMonth-startMonth
            ageMonth = 12+ageMonth
            ageYear = ageYear-1
        }
        if endDate>=startDate
        {
            ageDate = endDate-startDate
        }
        else
        {
            ageDate = endDate-startDate
            ageDate = 30+ageDate
            if ageMonth==0
            {
                ageMonth=11
                ageYear = ageYear-1
            }
            else
            {
                ageMonth = ageMonth-1
            }
        }
        if startDate>endDate
        {
            ageDate = ageDate+1
        }
            if(ageYear<0||ageMonth<0||ageDate<0)
            {
                let alert = UIAlertController(title: "", message: "FromDate must be less than ToDate", preferredStyle: .alert)
                let OKAction = UIAlertAction(title: "OK", style: .default)
                { (action:UIAlertAction!) in
                    print("you have pressed OK button");
                }
                alert.addAction(OKAction)
                self.present(alert, animated: true, completion: nil)
            }
            else{
        alllabelview.isHidden = false
        lblAgeYears.text = String(ageYear)
        lblAgeMonths.text = String(ageMonth)
        lblAgeDays.text = String(ageDate)
        self.view.endEditing(true)
            }}
        else if txtFDate.text == "" || txtToDate.text == ""
        {
            
            let alert = UIAlertController(title: "", message: "Select Date", preferredStyle: .alert)
            let OKAction = UIAlertAction(title: "OK", style: .default)
            { (action:UIAlertAction!) in
                print("you have pressed OK button");
            }
            alert.addAction(OKAction)
            self.present(alert, animated: true, completion: nil)
        }

        
        let calendar = NSCalendar.init(calendarIdentifier: NSCalendar.Identifier.gregorian)
        let currentMonthInt = (calendar?.component(NSCalendar.Unit.month, from: NSDate() as Date))!
        
        
        let currentYearInt = (calendar?.component(NSCalendar.Unit.year, from: NSDate() as Date))!
        
        let currentDate = NSDate.self
        txtToDate.resignFirstResponder()
    }
    
    @IBAction func Clear(_ sender: Any) {
        txtToDate.text=""
        txtFDate.text=""
        lblAgeYears.text=""
        lblAgeMonths.text=""
        lblAgeDays.text=""
        alllabelview.isHidden = true
        startYear = 0
        startMonth = 0
        startDate = 0
        endYear = 0
        endMonth = 0
        endDate = 0
        datePickerView.date = Date()
        datePickerView1.date = Date()
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        calculateout.layer.cornerRadius = 5
        clearout.layer.cornerRadius = 5
        alllabelview.isHidden = true
        self.hideKeyboard()
                let dateFormat: DateFormatter = DateFormatter()
        let dateFormat1: DateFormatter = DateFormatter()
        datePickerView.datePickerMode = UIDatePickerMode.date
        datePickerView1.datePickerMode = UIDatePickerMode.date
        txtFDate.inputView = datePickerView
        datePickerView.addTarget(self,action:#selector(ViewController.handleDatePicker(_:)),for:UIControlEvents.valueChanged)
        txtToDate.inputView = datePickerView1
        datePickerView1.addTarget(self,action:#selector(ViewController.handleDatePicker1(_:)),for:UIControlEvents.valueChanged)
        var minDateComponent = calendar.dateComponents([.day,.month,.year], from: Date())
        minDateComponent.day = Int(endDate)
        minDateComponent.month = Int(endMonth)
        minDateComponent.year = Int(endYear-100)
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
                                         action: #selector(doneDatePickerForSecond(sender:)))
        doneButton1.tintColor = UIColor.black
        toolBar1.setItems([space1, doneButton1], animated: false)
        toolBar1.isUserInteractionEnabled = true
        toolBar1.sizeToFit()

        txtToDate.inputAccessoryView = toolBar1
        txtFDate.inputAccessoryView = toolBar
        }
    
    func doneDatePickerPressed(sender: UIBarButtonItem) {
        
        if txtFDate.text == ""
        {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            txtFDate.text = formatter.string(from: date)
            let component = Calendar.component(calendar)
            
            let fyear = calendar.component(.year, from:date)
            let fmonth = calendar.component(.month, from:date)
            let fdate = calendar.component(.day, from:date)
            startYear = Int32(fyear)
            startMonth = Int32(fmonth)
            startDate = Int32(fdate)
        }
        print("done button clicked.")
        self.view.endEditing(true)

    }
    func doneDatePickerForSecond(sender: UIBarButtonItem) {

        if(txtToDate.text == "")
        {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            txtToDate.text = formatter.string(from: date)
            let component = Calendar.component(calendar)
            
            var toyear = calendar.component(.year, from:date)
            var tomonth = calendar.component(.month, from:date)
            var todate = calendar.component(.day, from:date)
            endYear = Int32(toyear)
            endMonth = Int32(tomonth)
            endDate = Int32(todate)
        }
        print("done button clicked.")
        self.view.endEditing(true)
    }
    
    func handleDatePicker(_ sender:UIDatePicker){
        alllabelview.isHidden = true
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        txtFDate.text  = dateFormatter.string(from:sender.date)
        let component = Calendar.component(calendar)
        
        let fyear = calendar.component(.year, from:sender.date)
        let fmonth = calendar.component(.month, from:sender.date)
        let fdate = calendar.component(.day, from:sender.date)
        startYear = Int32(fyear)
        startMonth = Int32(fmonth)
        startDate = Int32(fdate)
    }
    func handleDatePicker1(_ sender:UIDatePicker){
        alllabelview.isHidden = true
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        txtToDate.text  = dateFormatter.string(from:sender.date)
        let component = Calendar.component(calendar)
        
        var toyear = calendar.component(.year, from:sender.date)
        var tomonth = calendar.component(.month, from:sender.date)
        var todate = calendar.component(.day, from:sender.date)
        endYear = Int32(toyear)
        endMonth = Int32(tomonth)
        endDate = Int32(todate)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        
    }
    }
