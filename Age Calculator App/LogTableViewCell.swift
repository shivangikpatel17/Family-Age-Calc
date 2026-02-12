//
//  LogTableViewCell.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 21/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class LogTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblLogBirthTime: UILabel!
    @IBOutlet weak var lblLogDOB: UILabel!
    
        override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
