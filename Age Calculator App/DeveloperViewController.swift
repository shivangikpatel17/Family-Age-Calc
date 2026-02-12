//
//  DeveloperViewController.swift
//  DLibrary
//
//  Created by MAC_04_31_24 on 12/02/16.
//  Copyright © 2016 diet. All rights reserved.
//

import UIKit
import MessageUI

class DeveloperViewController: UIViewController , MFMailComposeViewControllerDelegate {
    
    
    @IBOutlet weak var lblAppTitle: UILabel!
    @IBOutlet weak var lblASWDCDes: UILabel!
    @IBOutlet weak var lblcontactemail: UILabel!
    @IBOutlet weak var lblContactNumber: UILabel!
    @IBOutlet weak var lblContactwebsite: UILabel!
    @IBOutlet weak var lblshare: UILabel!
    @IBOutlet weak var lblmore: UILabel!
    @IBOutlet weak var lblrate: UILabel!
    @IBOutlet weak var lbllike: UILabel!
    @IBOutlet weak var lblcheck: UILabel!
    @IBOutlet weak var lblYear: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = "Developer"
        let nsObject: AnyObject? = Bundle.main.infoDictionary!["CFBundleShortVersionString"] as AnyObject?
        let version = nsObject as! String
        lblAppTitle.text = "Family Age Calculator(v\(version))"
        let htmlString  = "<html><body align=\"justify\"><font face=\"Arial\" color = \"#969696\">ASWDC is Application, Software and Website Development Center @ Darshan Engineering College run by Students and Staff of Computer Engineering Department.<br><br> Sole purpose of ASWDC is to bridge gap between university curriculum &amp; industry demands. Students learn cutting edge technologies, develop real world application &amp; experiences professional environment @ ASWDC under guidance of industry experts &amp; faculty members.</font></body></html>"
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .justified
        paragraphStyle.firstLineHeadIndent = 0.001
        
        let attrStr = try! NSAttributedString(data: htmlString.data(using: String.Encoding.utf8)!, options: [NSDocumentTypeDocumentAttribute:NSHTMLTextDocumentType] , documentAttributes: nil)
        
        lblASWDCDes.attributedText = attrStr
        lblcontactemail.font = UIFont(name: "fontawesome", size: 13)
        lblcontactemail.text = "\u{f0e0}"
        lblContactwebsite.font = UIFont(name: "fontawesome", size: 13)
        lblContactwebsite.text = "\u{f0ac}"
        lblContactNumber.font = UIFont(name: "fontawesome", size: 13)
        lblContactNumber.text = "\u{f095}"
        lblshare.font = UIFont(name: "fontawesome", size: 13)
        lblshare.text = "\u{f1e0}"
        lblrate.font = UIFont(name: "fontawesome", size: 13)
        lblrate.text = "\u{f006}"
        lblmore.font = UIFont(name: "fontawesome", size: 13)
        lblmore.text = "\u{f179}"
        lbllike.font = UIFont(name: "fontawesome", size: 13)
        lbllike.text = "\u{f164}"
        lblcheck.font = UIFont(name: "fontawesome", size: 13)
        lblcheck.text = "\u{f021}"
        let formatter : DateFormatter =  DateFormatter()
        formatter.dateFormat = "yyyy"
        let yearString = formatter.string(from: Date())
        lblYear.text = "© \(yearString) Darshan Institute of Engineering & Technology"
        
    }
    
    @IBAction func actionshare(_ sender: AnyObject) {
        let textToShare = "Download Age Calculator App to Calculate age,date difference and maintain family age profile from App Store: http://tiny.cc/iagecalc or Play Store: http://tiny.cc/aagecalc"
        let objectsToShare = [textToShare]
        let activityVC = UIActivityViewController(activityItems: objectsToShare, applicationActivities: nil)
        self.present(activityVC, animated: true, completion: nil)
    }
    @IBAction func actionRate(_ sender: AnyObject)
    {
        UIApplication.shared.openURL(URL(string:"http://tiny.cc/iagecalc")!)
    }
    
    @IBAction func actionmore(_ sender: AnyObject) {
        UIApplication.shared.openURL(URL(string:"https://itunes.apple.com/in/developer/g-sanghani/id772995906")!)
    }
    
    @IBAction func actionlike(_ sender: AnyObject) {
        UIApplication.shared.openURL(URL(string:"https://www.facebook.com/DarshanInstitute.Official")!)
    }
    
    @IBAction func actionCheck(_ sender: AnyObject) {
        UIApplication.shared.openURL(URL(string:"http://tiny.cc/iagecalc")!)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    
}
