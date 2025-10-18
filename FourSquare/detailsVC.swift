//
//  detailsVC.swift
//  FourSquare
//
//  Created by Talha Pakdil on 13.10.2025.
//

import UIKit
import MapKit
import ParseCore


class detailsVC: UIViewController,MKMapViewDelegate,CLLocationManagerDelegate  {

    
    
    @IBOutlet weak var detailsImage: UIImageView!
    
    
    @IBOutlet weak var detailsPlaceName: UILabel!
    
    
    @IBOutlet weak var detailsPlaceType: UILabel!
    
    
    @IBOutlet weak var detailsPlaceAtmosfer: UILabel!
    
    var chosenplaceId = ""
    var chosenlatitude = Double()
    var chosenlongitude = Double()
    
    @IBOutlet weak var detailsMapView: MKMapView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

      
        
        detailsMapView.delegate = self
     
        
        
            getdataParse()
            
            
            
        }
    
    @objc func backButton() {
        self.dismiss(animated:true, completion: nil)
    }

    
    func getdataParse(){
        
        let query = PFQuery(className: "Places")
        query.whereKey("objectId", equalTo: chosenplaceId)
        
        query.findObjectsInBackground { (objects: [PFObject]?, error: Error?) in
            if let error = error {
                // Log details of the failure
                print(error.localizedDescription)
            }
            else if let objects = objects {
                
                if objects != nil {
                    let myobject = objects[0]
                    
                    
                    if let placeName = myobject.object(forKey: "name") as? String
                    {
                        
                        self.detailsPlaceName.text = placeName
                        
                    }
                    if let placetype = myobject.object(forKey: "type") as? String
                        {
                        self.detailsPlaceType.text = placetype
                    }
                    
                    if let placeatmosphere = myobject.object(forKey: "atmosphere") as? String
                    {
                        self.detailsPlaceAtmosfer.text = placeatmosphere
                    }
                    
                    
                    if let latitude = myobject.object(forKey: "latitude") as? String
                    {
                        
                        if let placelatitude = Double(latitude)
                        {
                            
                            self.chosenlatitude = placelatitude
                            
                        }
                      
                        
                    }
                    if let longtitude = myobject.object(forKey: "longtitude") as? String
                    {
                        
                        if let placelongtitude = Double(longtitude)
                        {
                            
                            self.chosenlongitude = placelongtitude
                            
                        }
                        
                    }
                    
                    
                    if let imageData = myobject.object(forKey: "image") as? PFFileObject
                    {
                        imageData.getDataInBackground { (data: Data?, error: Error?) in
                            
                            if error == nil {
                                if data != nil{
                                    self.detailsImage.image = UIImage(data: data!)
                                    
                                }
                                
                            }
                            
                            
                        }
                        
                        
                    }
                    
                    var location = CLLocationCoordinate2D(latitude: self.chosenlatitude, longitude: self.chosenlongitude)
                    var span = MKCoordinateSpan(latitudeDelta: 0.0030, longitudeDelta: 0.0030)
                    let region = MKCoordinateRegion(center: location, span: span)
                    self.detailsMapView.setRegion(region, animated: true)
                    
                    print(self.chosenlatitude)
                    let annotation = MKPointAnnotation()
                    annotation.coordinate = location
                    annotation.title = self.detailsPlaceName.text
                    annotation.subtitle = self.detailsPlaceType.text
                    self.detailsMapView.addAnnotation(annotation)
  
                    }
                
               
                
              
            }
        }
    }
        
        
    func mapView(_ mapView: MKMapView, viewFor annotation: any MKAnnotation) -> MKAnnotationView? {
     
        //konum kuolanıcıyı gosterıyorda info annotatıon ekleme
        
        if annotation is MKUserLocation {
            return nil
        }
        
        
        let reuseId = "pin"
    
     
        var pinview = mapView.dequeueReusableAnnotationView(withIdentifier: reuseId) as? MKPinAnnotationView
        
        if pinview == nil{
            pinview = MKPinAnnotationView(annotation: annotation, reuseIdentifier: reuseId)
            pinview?.canShowCallout = true
            let button = UIButton(type: .detailDisclosure)
            pinview?.rightCalloutAccessoryView = button
            pinview?.pinTintColor = .red
        }
        
        else{
            pinview?.annotation = annotation
        }
        
        return pinview
        
    }
    
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        
        
        if self.chosenlatitude != 0.0 && self.chosenlongitude != 0.0{
            let reguestloc = CLLocation(latitude: self.chosenlatitude, longitude: self.chosenlongitude)
            
            
            CLGeocoder().reverseGeocodeLocation(reguestloc) { (placemarks, error) in
                if let placemark = placemarks {
                    
                    if placemark.count > 0{
                        let mkplacemark = MKPlacemark(placemark: placemark[0])
                        let mapitem = MKMapItem(placemark: mkplacemark)
                        mapitem.name = self.detailsPlaceName.text
                        let launchopt = [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving]
                        mapitem.openInMaps(launchOptions: launchopt)
                        
                    }
                }
            }
            
        }
        
        
        
        
    }
    
    
    
    }
    

   


