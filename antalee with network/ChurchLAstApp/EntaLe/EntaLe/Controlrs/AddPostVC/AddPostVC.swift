
import UIKit
import IBAnimatable
import PhotosUI
class AddPostVC: UIViewController, UIImagePickerControllerDelegate & UINavigationControllerDelegate  {

   
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var txtpost: AnimatableTextField!
    @IBOutlet weak var btnAddPost: AnimatableButton!
    var ArrOfPhotos = [UIImage]()
    override func viewDidLoad() {
        super.viewDidLoad()
        let nib = UINib(nibName: "AddPostCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier:"AddPostCell")
        collectionView.delegate = self
        collectionView.dataSource = self
        
    }
    
    
    @IBAction func BackAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    @IBAction func MenuAction(_ sender: Any) {
        openSideMenu()
    }
    
    @IBAction func btnAddPost(_ sender: Any) {
        showAlert()
      //  self.collectionView.reloadData()
    }
}

//MARK: - Networking
extension AddPostVC {
    
    
    
    
}



//MARK: - Collection_func
extension AddPostVC : UICollectionViewDelegate,UICollectionViewDataSource, PHPickerViewControllerDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return ArrOfPhotos.count
        
    }

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AddPostCell", for: indexPath) as! AddPostCell
        let image = ArrOfPhotos[indexPath.row]
        cell.setPhoto(image: image)
        return cell
    }
    
    
    func showAlert()
    {
        
        
        let alert = UIAlertController(title: "Take photo from", message:nil , preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Camera", style: .default , handler: {action in
            self.takePhoto(type: .camera)
        }))
        alert.addAction(UIAlertAction(title: "Take From Gallary", style: .default , handler: {action in
            self.takePhoto(type: .photoLibrary)
        }))
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel , handler:nil ))
        present(alert , animated: true , completion: nil)
        
        
    }
    
    func takePhoto(type :UIImagePickerController.SourceType)
    {
        if type == .camera {
                let picker = UIImagePickerController()
                picker.sourceType = .camera
                picker.delegate = self
                present(picker, animated: true)
            } else {
                var config = PHPickerConfiguration()
                config.filter = .images
                config.selectionLimit = 5 - ArrOfPhotos.count
                let picker = PHPickerViewController(configuration: config)
                picker.delegate = self
                present(picker, animated: true)
            }
//        var config = PHPickerConfiguration()
//        config.filter = .images
//        config.selectionLimit = 5 - ArrOfPhotos.count
//        let picker = PHPickerViewController(configuration: config)
//        picker.delegate = self
//        present(picker, animated: true , completion: nil)
         
    }
    
func picker(_ picker: PHPickerViewController , didFinishPicking results: [PHPickerResult]) {
    dismiss(animated: true , completion: nil)
   // print("enter piker")
    for result in results {
        result.itemProvider.loadObject(ofClass: UIImage.self, completionHandler: {(image , error)  in
            if let image = image as? UIImage {
                DispatchQueue.main.async {
                    self.ArrOfPhotos.append(image)
                    self.collectionView.reloadData()
                }
            }
            else{
                print("Error")
            
            }
        })
    }
}
    
}

