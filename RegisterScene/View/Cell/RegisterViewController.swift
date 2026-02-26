//
//  RegisterViewController.swift
//  Sheryan
//
//  Created by Ahmed Emad on 19/02/2026.
//

import UIKit

class RegisterViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource,UIImagePickerControllerDelegate,UINavigationControllerDelegate   {
    
    @IBOutlet weak var profileImageView: UIImageView!
    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var bloodTF: UITextField!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var menuButton: UIButton!
    @IBOutlet weak var saveButton: UIButton!
    //    Properties
    let bloodTypes = ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
    //    Initializers
    init() {
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        //        save button circular
        saveButton.layer.cornerRadius = saveButton.frame.height / 2
        saveButton.clipsToBounds = true
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //        Clear any saved donors (for testing purposes)
        UserDefaults.standard.removeObject(forKey: "donors")
        
        //        Enable tapping on the profile image to select a photo
        profileImageView.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(selectImage))
        profileImageView.addGestureRecognizer(tap)
        //        Setup the blood type selection menu
        setupBloodPicker()
    }
    //    Blood Type Picker Setup
    func setupBloodPicker() {
        var options: [UIAction] = []
        //        Create an action for each blood type
        for type in bloodTypes {
            let option = UIAction(title: type) { _ in
                self.bloodTF.text = type
            }
            options.append(option)
        }
        //        Attach the options to the menu button
        let menu = UIMenu(title: "Blood Type", children: options)
        menuButton.menu = menu
        menuButton.showsMenuAsPrimaryAction = true
    }
    //    UIPickerView DataSource & Delegate
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { bloodTypes.count }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? { bloodTypes[row] }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        bloodTF.text = bloodTypes[row]
    }
    //    Dismiss the picker view keyboard
    @objc func doneTapped() {
        bloodTF.resignFirstResponder()
    }
    //    Image Selection
    @objc func selectImage() {
        //        Open the photo library to select a profile image
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        present(picker, animated: true)
    }
    
    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        //        Set the selected image to the profileImageView
        if let image = info[.originalImage] as? UIImage {
            profileImageView.image = image
        }
        picker.dismiss(animated: true)
    }
    //    Save Button Action
    @IBAction func saveTapped(_ sender: UIButton) {
        //        Validate that all fields are filled
        guard let name = nameTF.text, !name.isEmpty,
              let phone = phoneTF.text, !phone.isEmpty,
              let bloodType = bloodTF.text, !bloodType.isEmpty else {
            let alert = UIAlertController(title: " Wrong ",
                                          message: " Please Enter All The Data ",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            self.present(alert, animated: true)
            return
        }
        //        Validate that an image has been selected
        guard let imageData = profileImageView.image?.jpegData(compressionQuality: 0.7) else {
            let alert = UIAlertController(title: " Wrong ",
                                          message: " Please Upload Your Photo ",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            self.present(alert, animated: true)
            return
        }
        //        Create a Donor instance
        let donor = Donor(
            name: name,
            bloodType: bloodType,
            phone: phone,
            lastDonation: Date(),
            imageData: imageData
        )
        //        Save the donor
        StorageManager.shared.save(donor: donor)
        //        Change the save button color as feedback
        sender.backgroundColor = .darkRed
        //        Navigate to the main TabBar after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.navigateIntoTabBar()
        }
    }
    //    Initialize the main TabBarController
    func navigateIntoTabBar() {
        let tabBarController = MainTabBarController()
        //        Replace the current window's rootViewController with the TabBar
        if let window = view.window {
            window.rootViewController = tabBarController
            UIView.transition(with: window,
                              duration: 0.5,
                              options: .transitionFlipFromRight,
                              animations: nil,
                              completion: nil)
        }
    }
    
}
