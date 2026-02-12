//
//  Utility.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 17/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class Utility: NSObject {
    static var flag = false
    class func getpath(_ fileName: String) -> String {
        
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let fileURL = documentsURL.appendingPathComponent(fileName)
        print(fileURL)
        return fileURL.path
        
        
    }
    
    class func copyFile(_ fileName: NSString){
        let dbpath: String = getpath(fileName as String)
        print(dbpath)
        let fileManager = FileManager.default
        if !fileManager.fileExists(atPath: dbpath){
            
            let documentsURL = Bundle.main.resourceURL
            let frompath =
                documentsURL!.appendingPathComponent(fileName as String)
            
            var error : NSError?
            do {
                try fileManager.copyItem(atPath: frompath.path, toPath: dbpath)
                
            }
            catch let error1 as NSError{
                error = error1
            }
            let alert: UIAlertView = UIAlertView()
            if (error != nil) {
                alert.title = "Error Occured"
                alert.message = error?.localizedDescription
            } else {
                
            }
            alert.delegate = nil
        }
    }
    
    class func invokeAlertMethod(_ strTitle: NSString, strBody: NSString, delegate: AnyObject?) {
        let alert: UIAlertView = UIAlertView()
        alert.message = strBody as String
        alert.title = strTitle as String
        alert.delegate = delegate
        alert.addButton(withTitle: "Ok")
        alert.show()
    }
}
    

