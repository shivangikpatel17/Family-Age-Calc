//
//  ProListTableViewCell.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 18/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class ProListTableViewCell: UITableViewCell {

    
    @IBOutlet weak var lblAge: UILabel!
    @IBOutlet weak var lblRelation: UILabel!
    @IBOutlet weak var lblName: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
