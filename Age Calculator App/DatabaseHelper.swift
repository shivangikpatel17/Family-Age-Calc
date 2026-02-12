//
//  DatabaseHelper.swift
//  Age Calculator App
//
//  Created by MAC_04_31_27 on 16/02/17.
//  Copyright © 2017 diet. All rights reserved.
//

import UIKit

class DatabaseHelper: NSObject {
    
    func insertCandidate(_ query : String) -> Bool {
        let dbConn = FMDatabase(path: Utility.getpath("MST_Log.db"))
        if(dbConn?.open())!
        {
            let result = dbConn?.executeUpdate(query, withArgumentsIn: nil)
            if !result! {
                print("Error: \(dbConn?.lastErrorMessage())")
                dbConn?.close()
                return false
            }
            else {
                print("Record Added")
                dbConn?.close()
                return true
                }
        }
        else
        {
            print("Error: \(dbConn?.lastErrorMessage())")
            dbConn?.close()
            return false
        }
    }
    
    func insertlog(p : Person)
    {
        let Logs : NSMutableArray = NSMutableArray()
        let dbConn = FMDatabase(path: Utility.getpath("MST_Log.db"))
        if(dbConn?.open())!
        {
            let insertQuery = "insert into MST_logs(DOB,TimeofBirth) values ('\(p.DOB)','\(p.BirthTime)')"
             let result =  dbConn?.executeUpdate(insertQuery, withArgumentsIn: nil)
            
            if !result! {
                print("Error: \(dbConn?.lastErrorMessage())")
                dbConn?.close()
           
            }
            else {
                print("Record Added")
                dbConn?.close()
              
            }

        }
    }
    
    func Persondesc(ps : Person) ->NSMutableArray
   {
    let Logs : NSMutableArray = NSMutableArray()
    let dbConn = FMDatabase(path:Utility.getpath("MST_Log.db")as String)
    
    if (dbConn?.open())!
    {
        let querySQL = "select * from MST_logs order by PersonID DESC"
        let results : FMResultSet! = dbConn!.executeQuery(querySQL, withArgumentsIn: nil)
        while results!.next() == true {
            let l : Person = Person()
            l.PersonID = results.int(forColumn: "PersonID")
            l.DOB = results.string(forColumn: "DOB")
            l.BirthTime = results.string(forColumn: "TimeofBirth")
            Logs.add(l)
        }
        dbConn?.close()
    }
    else
    {
        print("Error\(dbConn?.lastErrorMessage())")
    }
    return Logs

    }
    
    func getProfileList() -> NSMutableArray
    {
        let Profiles : NSMutableArray = NSMutableArray()
        let dbConn = FMDatabase(path:Utility.getpath("MST_Log.db")as String)
        
        if (dbConn?.open())!
        {
            let querySQL = "SELECT * From MST_profiles"
            let results : FMResultSet! = dbConn!.executeQuery(querySQL, withArgumentsIn: nil)
            while results!.next() == true {
            let p : Profileinfo = Profileinfo()
                p.ProfileID = results.int(forColumn: "ProfileID")
                p.Name = results.string(forColumn: "Name")
                p.Relation = results.string(forColumn: "Relation")
                p.AgeYears = results.string(forColumn: "AgeYears")
                Profiles.add(p)
            }
        }
        else
        {
            print("Error\(dbConn?.lastErrorMessage())")
        }
        return Profiles
    }
    
        func getLog() -> NSMutableArray
    {
        let Logs : NSMutableArray = NSMutableArray()
        let dbConn = FMDatabase(path:Utility.getpath("MST_Log.db")as String)
        
        if (dbConn?.open())!
        {
            let querySQL = "SELECT * From MST_logs  order by PersonID DESC"
            let results : FMResultSet! = dbConn!.executeQuery(querySQL, withArgumentsIn: nil)
            while results!.next() == true {
                let l : Person = Person()
                l.PersonID = results.int(forColumn: "PersonID")
                l.DOB = results.string(forColumn: "DOB")
                l.BirthTime = results.string(forColumn: "TimeofBirth")
                Logs.add(l)
            }
            dbConn?.close()
        }
        else
        {
            print("Error\(dbConn?.lastErrorMessage())")
        }
        return Logs
    }
    
    func ClearAllFavourite ()
    {
        let dbConn = FMDatabase(path:Utility.getpath("MST_Log.db")as String)
        if (dbConn?.open())!
        {
            let querySqL = "delete from MST_logs"
            let flag = (dbConn?.executeUpdate(querySqL, withArgumentsIn: nil))!
        }
        else
        {
            print("Error:\(dbConn?.lastErrorMessage())")
            
        }
        
    }

    
    func selectPersonWherePID(_PersonID : Int32) ->Person
    {
         let Persons : Person = Person()
        let dbconn = FMDatabase(path: Utility.getpath("MST_Log.db")as String)
        let searchQuery = "select * from MST_profiles where ProfileID=\(_PersonID)"
        if(dbconn?.open())!
        {
            let results:FMResultSet! = dbconn!.executeQuery(searchQuery,
                withArgumentsIn: nil)
            
            while results!.next() == true {
               
                Persons.PersonID = results.int(forColumn: "PersonID")
                Persons.DOB = results.string(forColumn: "DOB")
                Persons.BirthTime = results.string(forColumn: "BirthTime")
            }
            dbconn?.close()
        }
        else{
            print("Error: \(dbconn?.lastErrorMessage())")
        }
        return Persons
    }

    func getpersondetails() -> NSMutableArray
    {
        
        var Candidates : NSMutableArray = NSMutableArray()
        
        let dbConn = FMDatabase(path:Utility.getpath("MST_Log.db") as String)
        
        if (dbConn?.open())!
        {
            let querySQL = "select * from MST_logs"
            let results:FMResultSet! = dbConn!.executeQuery(querySQL, withArgumentsIn: nil)
            
            
            while results!.next() == true
            {
                let p : Profileinfo = Profileinfo()
                p.ProfileID = results.int(forColumn: "ProfileID")
                p.DOB = results.string(forColumn: "DOB")
                p.BirthTime = results.string(forColumn: "TimeofBirth")
                p.AgeYears = results.string(forColumn: "AgeYear")
                Candidates.add(p)
                while results!.next() == true {
                    if (results.string(forColumn: "Name") != nil)
                    {
                        //Person.PersonID = results.int(forColumn: "PersonID")
                    }
                    if (results.string(forColumn: "DOB") != nil)
                    {
                        //Person.DOB = results.string(forColumn: "DOB")
                    }
                    if (results.string(forColumn: "BirthTime") != nil)
                    {
                        //Person.BirthTime = results.string(forColumn: "BirthTime")
                    }
                }
            }
            dbConn?.close()
        }
        else
        {
            print("Error: \(dbConn?.lastErrorMessage())")
        }
        return Candidates
    }
    func editperson(_PersonID : Int32) ->Profileinfo
    {
        let Persons : Profileinfo = Profileinfo()
        let dbconn = FMDatabase(path: Utility.getpath("MST_Log.db")as String)
        let searchQuery = "select * from MST_profiles where ProfileID=\(_PersonID)"
        if(dbconn?.open())!
        {
            let results:FMResultSet! = dbconn!.executeQuery(searchQuery,
                                                            withArgumentsIn: nil)
            
            while results!.next() == true {
                if (results.string(forColumn: "Name") != nil)
                {
                    Persons.ProfileID = results.int(forColumn: "ProfileID")
                }
                if (results.string(forColumn: "DOB") != nil)
                {
                    Persons.DOB = results.string(forColumn: "DOB")
                }
                if (results.string(forColumn: "Relation") != nil)
                {
                    Persons.Relation = results.string(forColumn: "Relation")
                }

                if (results.string(forColumn: "Name") != nil)
                {
                    Persons.Name = results.string(forColumn: "Name")
                }

                if (results.string(forColumn: "BirthTime") != nil)
                {
                    Persons.BirthTime = results.string(forColumn: "BirthTime")
                }
            }
            dbconn?.close()
        }
        else{
            print("Error: \(dbconn?.lastErrorMessage())")
        }
        return Persons
    }

    func updateProfileList(p : Profileinfo) -> Bool
    {
        let Profiles : NSMutableArray = NSMutableArray()
        let dbConn = FMDatabase(path:Utility.getpath("MST_Log.db")as String)
        
        if (dbConn?.open())!
        {
            
            let querySQL = "Update MST_profiles set Name = '\(p.Name)' , Relation = '\(p.Relation)' , BirthTime = '\(p.BirthTime)' , DOB = '\(p.DOB)',AgeYears = '\(p.AgeYears)' where ProfileID=\(p.ProfileID)"
            print(querySQL)
            let results = dbConn?.executeUpdate(querySQL, withArgumentsIn: nil)
            if !results!
            {
                print("Error: \(dbConn?.lastErrorMessage())")
                dbConn?.close()
                return false
            } else
            {
                print("Record Added")
                dbConn?.close()
                return true
            }
        }
        else
        {
            print("Error: \(dbConn?.lastErrorMessage())")
            dbConn?.close()
            return false
        }

    }
    func deleteCandidateWhereCandidateID(_ Pro : Int32) -> Bool
    {
        let dbConn = FMDatabase(path: Utility.getpath("MST_Log.db") as String)
        let deleteCandidate = "delete from MST_profiles where ProfileID = '\(Pro)'"
        print(deleteCandidate)
        if (dbConn?.open())!
        {
            
            let result = dbConn?.executeUpdate(deleteCandidate, withArgumentsIn: nil)
            
            if result!
            {
                print("Error: \(dbConn?.lastErrorMessage())")
                dbConn?.close()
                return false
            }
            else
            {
                print("Record deleted")
                dbConn?.close()
                return true
            }
        }
        else
        {
            print("Error: \(dbConn?.lastErrorMessage())")
            dbConn?.close()
            return false
        }
    }
}
