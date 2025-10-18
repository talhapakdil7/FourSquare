//
//  mapVC.swift
//  FourSquare
//
//  Created by Talha Pakdil on 13.10.2025.
//

import UIKit
import MapKit
import ParseCore

class mapVC: UIViewController,MKMapViewDelegate, CLLocationManagerDelegate {

    var locationmanager = CLLocationManager()
  
    
    @IBOutlet weak var mapView: MKMapView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationController?.navigationBar.topItem?.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .save, target: self, action: #selector(saveButtonClicked))
        navigationController?.navigationBar.topItem?.leftBarButtonItem = UIBarButtonItem(title: "<Back", style: .plain, target: self, action: #selector(backButton))
        
        mapView.delegate = self
        locationmanager.delegate = self
        locationmanager.desiredAccuracy = kCLLocationAccuracyBest
        locationmanager.requestWhenInUseAuthorization()
        locationmanager.startUpdatingLocation()
        
        
        let recognizer = UILongPressGestureRecognizer(target: self, action: #selector(choseLoc))
        recognizer.minimumPressDuration = 3
        mapView.addGestureRecognizer(recognizer)
        

    }
    
    
    
    @objc func choseLoc(gestureRecognizer: UIGestureRecognizer){
        
        if gestureRecognizer.state == UIGestureRecognizer.State.began {
            
            let touches = gestureRecognizer.location(in: mapView)
            let coordinate = self.mapView.convert(touches, toCoordinateFrom: self.mapView)

            
            let annotation = MKPointAnnotation()
            annotation.coordinate = coordinate
            annotation.title = PlaceModel.sharedinstance.placename
            annotation.subtitle = PlaceModel.sharedinstance.placetype
            
            self.mapView.addAnnotation(annotation)
            
            PlaceModel.sharedinstance.chosenLatitude = String(coordinate.latitude)
            PlaceModel.sharedinstance.chosenLongtitude = String(coordinate.longitude)
            
        }
    }
    
    
    @objc func saveButtonClicked() {
        
        let placeModel = PlaceModel.sharedinstance
        
        
        let object = PFObject(className:"Places")
        
        object["name"] = placeModel.placename
        object["type"] = placeModel.placetype
        object["atmosphere"] = placeModel.placeAtmosphere
        object["latitude"] = placeModel.chosenLatitude
        object["longtitude"] = placeModel.chosenLongtitude
        
        if let imageData = placeModel.placeImage.jpegData(compressionQuality: 0.5) {
            
            object["image"] = PFFileObject(name: "image.jpg", data: imageData)
            
            
        }
        
        object.saveInBackground { (success, error) in
            if error != nil {
                let alert = UIAlertController(title: "hata", message: error?.localizedDescription, preferredStyle: .alert)
                let okbutton = UIAlertAction(title: "OK", style: .default, handler: nil)
                alert.addAction(okbutton)
                self.present(alert, animated: true, completion: nil)
                
            }
            else{
                self.performSegue(withIdentifier: "frommaptoPlace", sender: nil)
                
            }
        }
        
        
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        locationmanager.stopUpdatingLocation()
        let location = CLLocationCoordinate2D(latitude: locations[0].coordinate.latitude, longitude: locations[0].coordinate.longitude)
        let span = MKCoordinateSpan(latitudeDelta: 0.035, longitudeDelta: 0.035)
        let region = MKCoordinateRegion(center: location, span: span)
        mapView.setRegion(region, animated: true)
        
    }
    
    
    
    @objc func backButton() {
        self.dismiss(animated:true, completion: nil)
    }

   

}


