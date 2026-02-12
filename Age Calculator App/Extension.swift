//
//  Extension.swift
//  Age Calculator App
//
//  Created by MAC_04_31_30 on 12/09/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

extension UIViewController
{
    
    func hideKeyboard()
    {
//        let tap: UITapGestureRecognizer = UITapGestureRecognizer(
//            target: self,
//            action: #selector(UIViewController.dismissKeyboard))
//        
//        view.addGestureRecognizer(tap)
    }
    
    func dismissKeyboard()
    {
        view.endEditing(true)
    }
}
