//
//  ViewController.swift
//  Age Calculator App
//
//  Created by MAC_04_31_24 on 14/09/16.
//  Copyright © 2016 diet. All rights reserved.
//

import UIKit

class ViewController: UIViewController,Myprotocol,UITableViewDelegate,UITableViewDataSource
{
    var Options = ["Share","Developer"]

    var date : UIDatePicker = UIDatePicker()
    let calendar = Calendar.current
    var selectedLogs : String = ""
    var BDate : String = String()
    var BTime : String = String()
    var j : Int = Int()
    

    @IBOutlet weak var logout: UIButton!
    @IBOutlet weak var clearout: UIButton!
    @IBOutlet weak var calculateout: UIButton!
    @IBOutlet weak var lblAgeMinutes: UILabel!
    @IBOutlet weak var lblAgeHours: UILabel!
    @IBOutlet weak var lblAgeWeeks: UILabel!
    @IBOutlet weak var lblSundays: UILabel!
    @IBOutlet weak var lblSaturdays: UILabel!
    @IBOutlet weak var lblFridays: UILabel!
    @IBOutlet weak var lblThursdays: UILabel!
    @IBOutlet weak var lblWednesdays: UILabel!
    @IBOutlet weak var lblTuesdays: UILabel!
    @IBOutlet weak var lblMondays: UILabel!
    @IBOutlet weak var lblBirthdays: UILabel!
    @IBOutlet weak var lblTotalMinutes: UILabel!
    @IBOutlet weak var lblTotalHours: UILabel!
    @IBOutlet weak var txtBDate: UITextField!
    @IBOutlet weak var lblTotalDays: UILabel!
    @IBOutlet weak var lblTotalSeconds: UILabel!
    @IBOutlet weak var lblTotalWeeks: UILabel!
    @IBOutlet weak var lblTotalMonths: UILabel!
    @IBOutlet weak var lblTotalYears: UILabel!
    @IBOutlet weak var lblNDays: UILabel!
    @IBOutlet weak var lblNMonths: UILabel!
    @IBOutlet weak var txtBTime: UITextField!
    @IBOutlet weak var lblAgeDays: UILabel!
    @IBOutlet weak var lblAgeMonths: UILabel!
    @IBOutlet weak var lblAgeYears: UILabel!
    var ageYear : Int32 = Int32()
    var ageMonth : Int32 = Int32()
    var ageDate : Int32 = Int32()
    var ageWeek : Int32 = Int32()
    var startyear : Int32 = Int32()
    var startMonth : Int32 = Int32()
    var startDate : Int32 = Int32()
    var endMonth : Int32 = Int32()
    var endDate : Int32 = Int32()
    var endyear : Int32 = Int32()
    var endHour : Int32 = Int32()
    var endMinute : Int32 = Int32()
    var startHour : Int32 = Int32()
    var startMinute : Int32 = Int32()
    let numberFormatter = NumberFormatter()
    
    @IBOutlet weak var alllabelview: UIView!
    
    @IBOutlet weak var optionview: UITableView!
    @IBAction func option(_ sender: Any)
    {
        if Utility.flag == false
        {
            optionview.isHidden = false
            Utility.flag = true
        }
        else
        {
            optionview.isHidden = true
            Utility.flag = false
        }
    }
    
    @IBAction func Calculate(_ sender: AnyObject)
    {
        var bdate : Bool = false
        var btime : Bool = false

        if txtBDate.text == ""{
            bdate = true
        }
        else{
            bdate = false
        }
        if txtBTime.text == "" {
            txtBTime.text = "00:00"
        }
        view.resignFirstResponder()
        if bdate == false
        {
            alllabelview.isHidden = false
            datecomponent()
            timecomponent()
          ageYear = endyear-startyear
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
        var weeks : Int32 = Int32()
        var hours : Int32 = Int32()
        var minutes : Int32 = Int32()
        weeks = ageDate/7
        ageDate = ageDate-(ageWeek*7)
        hours = endHour - startHour
        if(hours<0)
        {
            hours = hours+24
        }
            minutes = endMinute - startMinute
            if(minutes<0)
            {
                minutes = minutes*(-1)
            }
        numberFormatter.numberStyle = NumberFormatter.Style.decimal
        lblAgeYears.text = numberFormatter.string(from: NSNumber(value:ageYear))
        lblAgeMonths.text = numberFormatter.string(from: NSNumber(value:ageMonth))
        lblAgeDays.text = numberFormatter.string(from: NSNumber(value:ageDate))
        lblAgeWeeks.text = numberFormatter.string(from: NSNumber(value:weeks))
            
        lblAgeHours.text = numberFormatter.string(from: NSNumber(value:hours))
        lblAgeMinutes.text = numberFormatter.string(from: NSNumber(value:minutes))
        self.view.endEditing(true)
        
        var nextDate : Int32 = Int32()
        var nextMonth : Int32 = Int32()
        
            if ((startMonth) >= endMonth) {
                nextMonth = startMonth - endMonth;
            } else {
                nextMonth = startMonth - endMonth;
                nextMonth = 12 + nextMonth;
            }
            
//            
                nextDate = startDate - endDate;
                nextDate = 30 + nextDate;
                
                if (nextMonth == 0)
                {
                    nextMonth = 11;
                } else
                {
                    nextMonth -= 1;
                }
        lblNMonths.text = String(nextMonth)
        lblNDays.text = String(nextDate)
        lblTotalYears.text = String(ageYear)
        var totalmonths : Double = Double()
        var totalweeks : Int32 = Int32()
        var totaldays : Double = Double()
        var totalhours : Double = Double()
        var totalminutes : Double = Double()
        var totalseconds : Double = Double()
        totalmonths = Double((ageYear*12)+ageMonth)
        totaldays = (Double((365*ageYear)+(ageYear/4)+(ageDate)+((153*ageMonth)/5)))
        totalweeks = Int32(totaldays/7)
        totalminutes = totaldays*24*60+Double(endMinute)
        totalhours = totaldays*24+Double(endHour)
        totalseconds = totaldays*24*60*60
            
        lblTotalMonths.text = numberFormatter.string(from: NSNumber(value:totalmonths))
        lblTotalWeeks.text = numberFormatter.string(from: NSNumber(value:totalweeks))
        lblTotalDays.text = numberFormatter.string(from: NSNumber(value:totaldays))
        lblTotalHours.text = numberFormatter.string(from: NSNumber(value:totalhours))
        lblTotalMinutes.text = numberFormatter.string(from: NSNumber(value:totalminutes))
        lblTotalSeconds.text = numberFormatter.string(from: NSNumber(value:totalseconds))
        lblBirthdays.text = numberFormatter.string(from: NSNumber(value:ageYear))
        var month :Int32 = Int32()
        var sunday : Int32 = Int32()
        var monday : Int32 = Int32()
        var tuesday : Int32 = Int32()
        var wednesday : Int32 = Int32()
        var thursday : Int32 = Int32()
        var friday : Int32 = Int32()
        var saturday : Int32 = Int32()
        var i : Int32 = Int32()
        
        for i in 0..<(ageYear+1)
        {
            let lastTwoDigit = startyear % 100;
            var firstTwoDigit = startyear / 100;
            
            if (startMonth == 1 || startMonth == 10) {
                month = 5;
            } else if (startMonth == 2 || startMonth == 3 || startMonth == 11) {
                month = 1;
            } else if (startMonth == 4 || startMonth == 7) {
                month = 4;
            } else if (startMonth == 5) {
                month = 6;
            } else if (startMonth == 6) {
                month = 2;
            } else if (startMonth == 8) {
                month = 0;
            } else if (startMonth == 9 || startMonth == 12) {
                month = 3;
            }
            var remainder : Int32 = Int32()
            var number : Int32 = Int32()
            remainder = firstTwoDigit % 4;
            if (remainder == 3) {
                number = 2;
            } else if (remainder == 2) {
                number = 4;
            } else if (remainder == 1) {
                number = 6;
            } else if (remainder == 0) {
                number = 1;
            }
            
            var fraction = lastTwoDigit + (lastTwoDigit / 4);
            var result = ((fraction + startDate + number + month) % 7);
            
            if (result == 0)
            {
                sunday = sunday + 1;
            }
            else if (result == 1)
            {
                monday = monday + 1;
            }
            
            else if (result == 2) {
                tuesday = tuesday + 1;
            } else if (result == 3) {
                wednesday = wednesday + 1;
            } else if (result == 4) {
                thursday = thursday + 1;
            } else if (result == 5) {
                friday = friday + 1;
            } else if (result == 6) {
                saturday = saturday + 1;
            }
            startyear += 1;
        }
        lblMondays.text = String(monday)
        lblTuesdays.text = String(tuesday)
        lblWednesdays.text = String(wednesday)
        lblThursdays.text = String(thursday)
        lblFridays.text = String(friday)
        lblSaturdays.text = String(saturday)
        lblSundays.text = String(sunday)
        }
    
        else
        {
            if txtBDate.text == ""
            {
            let alert = UIAlertController(title: "", message: "Select Date", preferredStyle: .alert)
            let OKAction = UIAlertAction(title: "OK", style: .default)
            { (action:UIAlertAction!) in
                print("you have pressed OK button");
            }
            alert.addAction(OKAction)
            self.present(alert, animated: true, completion: nil)
            }
            else
            {
                let alert = UIAlertController(title: "", message: "Select Time", preferredStyle: .alert)
                let OKAction = UIAlertAction(title: "OK", style: .default)
                { (action:UIAlertAction!) in
                    print("you have pressed OK button");
                }
                alert.addAction(OKAction)
                self.present(alert, animated: true, completion: nil)
            }
        }
        
        let dh : DatabaseHelper = DatabaseHelper()
        var Persons : NSMutableArray = NSMutableArray()
        var flag1 : Int32 = Int32()
        var a : Person = Person()
        Persons = dh.getLog()
        
        for j in 0 ..< Persons.count
        {
            
            a =  Persons.object(at: j) as! Person
            
            if(a.DOB == String(txtBDate.text!)! && a.BirthTime == String(txtBTime.text!)!  )
            {
                flag1 = 1
                self.j += 1;
                break;
            }
        }
        if(flag1 == 0)
        {
            if txtBDate.text != "" && txtBTime.text != ""
            {
            a.DOB = txtBDate.text!
            a.BirthTime = txtBTime.text!
            let dh : DatabaseHelper = DatabaseHelper()
            dh.insertlog(p: a)
            }
        }
    }
    
    @IBAction func Clear(_ sender: AnyObject) {
        txtBTime.text = "12:00"
        lblAgeYears.text=""
        lblAgeMonths.text=""
        lblAgeDays.text=""
        lblNMonths.text=""
        lblNDays.text=""
        lblTotalYears.text=""
        lblTotalMonths.text = ""
        lblTotalWeeks.text = ""
        lblTotalDays.text = ""
        lblTotalHours.text = ""
        lblTotalMinutes.text = ""
        lblTotalSeconds.text = ""
        lblMondays.text = ""
        lblTuesdays.text = ""
        lblWednesdays.text = ""
        lblThursdays.text = ""
        lblFridays.text = ""
        lblSaturdays.text = ""
        lblSundays.text = ""
        lblAgeWeeks.text = ""
        lblAgeMinutes.text = ""
        lblAgeHours.text = ""
        txtBDate.text = ""
        lblBirthdays.text = ""
        
        alllabelview.isHidden = true
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        calculateout.layer.cornerRadius = 5
        clearout.layer.cornerRadius = 5
        logout.layer.cornerRadius = 5
        alllabelview.isHidden = true
        self.hideKeyboard()
        let datePickerView : UIDatePicker = UIDatePicker()
        datePickerView.maximumDate = Date()
        
        let datePickerView1 : UIDatePicker = UIDatePicker()
        
        let dateFormat: DateFormatter = DateFormatter()
        let dateFormat1: Timer = Timer()
        
        datePickerView.datePickerMode = UIDatePickerMode.date
        datePickerView1.datePickerMode = UIDatePickerMode.time
        
        txtBDate.inputView = datePickerView
        datePickerView.addTarget(self,action:#selector(ViewController.handleDatePicker(_:)),for:UIControlEvents.valueChanged)
        
        
        txtBTime.inputView = datePickerView1
        datePickerView1.addTarget(self,action:#selector(ViewController.handleDatePicker1(_:)),for:UIControlEvents.valueChanged)
        
        let date = NSDate()
        let calendar = NSCalendar.current
        
        endDate = Int32(Int(calendar.component(.day, from: date as Date)))
        endMonth = Int32(Int(calendar.component(.month, from: date as Date)))
        endyear = Int32(Int(calendar.component(.year, from: date as Date)))
        endHour = Int32(Int(calendar.component(.hour, from: date as Date)))
        endMinute = Int32(Int(calendar.component(.minute, from: date as Date)))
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
        
        
        
        txtBTime.inputAccessoryView = toolBar1
        txtBDate.inputAccessoryView = toolBar
    }
        
   
    func doneDatePickerPressed(sender: UIBarButtonItem) {
        if txtBDate.text == ""
        {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            txtBDate.text = formatter.string(from: date)
        }
        datecomponent()
        print("done button clicked.")
        self.view.endEditing(true)
        Calculate(self)
    }
    
    
    func doneButtonForTime(sender : UIBarButtonItem)
    {
        timecomponent()
        if txtBTime.text == "12:00"
        {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "hh:mm"
            txtBTime.text = formatter.string(from: date)
        }
        print("done button clicked.")
        self.view.endEditing(true)
        Calculate(self)

        
    }

    func handleDatePicker(_ sender:UIDatePicker){
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        txtBDate.text  = dateFormatter.string(from:sender.date)
        let component = Calendar.component(calendar)
        
        var byear = calendar.component(.year, from:sender.date)
        var bmonth = calendar.component(.month, from:sender.date)
        var bdate = calendar.component(.day, from:sender.date)
        
         startyear=Int32(byear)
         startMonth=Int32(bmonth)
         startDate = Int32(bdate)
         BDate = txtBDate.text!
    }
    
    func handleDatePicker1(_ sender:UIDatePicker){
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm"
        txtBTime.text  = dateFormatter.string(from:sender.date)
        let component = Calendar.component(calendar)
        
        var BHour = calendar.component(.hour, from:sender.date)
        var BMinute = calendar.component(.minute, from:sender.date)
        
        let startHour=Int32(BHour)
        let startMinute=Int32(BMinute)
        BTime = txtBTime.text!
    }
    
    @IBAction func Log(_ sender: AnyObject) {
        var desc : Person = Person()
        let dh : DatabaseHelper = DatabaseHelper()
        dh.Persondesc(ps : desc)
        let cd : LogResultTableViewController = self.storyboard?.instantiateViewController(withIdentifier: "log")as!LogResultTableViewController
        cd.delegate = self
        self.navigationController?.pushViewController(cd, animated: true)
    }
    
    func setLogDetails(DOB: String, BOT: String) {
        if DOB != "" && BOT != ""
        {
        txtBDate.text = DOB
        txtBTime.text = BOT
        datecomponent()
        timecomponent()
        Calculate(self)
        self.navigationController?.popViewController(animated: true)
        }
    }
    
    func datecomponent()
    {
        if txtBDate.text != ""
        {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let sender = dateFormatter.date(from:txtBDate.text! )
        let component = Calendar.component(calendar)
        var byear = calendar.component(.year, from:sender!)
        var bmonth = calendar.component(.month, from:sender!)
        var bdate = calendar.component(.day, from:sender!)
            let datePickerView : UIDatePicker = UIDatePicker()
        
        startyear=Int32(byear)
        startMonth=Int32(bmonth)
        startDate = Int32(bdate)
            
        BDate = txtBDate.text!
        }
    }
        func timecomponent()
            {
                if txtBTime.text != ""
                {
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "hh:mm"
                let sender1 = dateFormatter.date(from:txtBTime.text! )
                var BHour = calendar.component(.hour, from:sender1!)
                var BMinute = calendar.component(.minute, from:sender1!)
                let startHour=Int32(BHour)
                let startMinute=Int32(BMinute)
                BTime = txtBTime.text!
            }
    }
    
    func controller(_ controller: LogResultTableViewController, didSelectLog: NSMutableArray, didSelectPersonID: NSMutableArray){
        lblBirthdays.text = "All Logs"
        self.navigationController?.popViewController(animated: true)
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 1.0
    }
        
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int
    {
        return Options.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
    {
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) 
        cell.textLabel?.text = Options[indexPath.row]
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if indexPath.row == 0
        {   optionview.isHidden = true
            let textToShare = "Download Age Calculator App to Calculate age,date difference and maintain family age profile from App Store: http://tiny.cc/iagecalc or Play Store: http://tiny.cc/aagecalc"
            let objectsToShare = [textToShare]
            let activityVC = UIActivityViewController(activityItems: objectsToShare, applicationActivities: nil)
            self.present(activityVC, animated: true, completion: nil)
        }
        else
        {   optionview.isHidden = true
            let cd : DeveloperViewController = self.storyboard?.instantiateViewController(withIdentifier: "developer") as! DeveloperViewController
            self.navigationController?.pushViewController(cd, animated: true)
            
        }
        tableView.deselectRow(at: indexPath, animated: true)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
}
