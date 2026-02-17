//
//  ViewController.swift
//  Random Photo
//
//  Created by Sneha Vakharia on 02/01/26.
//

import UIKit

class ViewController: UIViewController
{
    
    private let imageView: UIImageView =
    {
        let imageView = UIImageView()
        
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .systemPurple
        return imageView
        
    }()
    
    private let button: UIButton = {
        let button = UIButton()
        button.setTitle("New Photo", for: .normal)
        button.backgroundColor = .white
        button.setTitleColor(.black, for: .normal)
        return button
    }()
    
    let colors: [UIColor] = [
        
        .systemRed,
        .systemBlue,
        .systemYellow,
        .systemGreen,
        .systemGreen,
        .systemOrange,
        .systemPink,
        .systemTeal,
        .systemIndigo,
        .systemPurple,
        .systemGray,
        .systemYellow,
        
    ]

    override func viewDidLoad()
    {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = .systemPink
        
        view.addSubview(imageView)
        imageView.frame = CGRect(x: 0, y: 0, width: 300, height: 300)
        imageView.center = view.center
        
        view.addSubview(button)
        
        getRandomPhoto()
        button.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        
    }
    
    @objc func didTapButton()
    {
        getRandomPhoto()
        
        view.backgroundColor = colors.randomElement()!
        
    }
    
    override func viewDidLayoutSubviews()
    {
        
        button.frame = CGRect(x: 20, y: view.frame.size.height - 50 - view.safeAreaInsets.bottom, width: view.frame.size.width - 40, height: 50)
        
    }
    
    func getRandomPhoto()
    {
        
        let urlString = "https://picsum.photos/600?random=1"

        let url = URL(string: urlString)!
        
        guard let data = try? Data(contentsOf: url) else{
            
            return print("No data")
            
        }
        
        imageView.image = UIImage(data: data)
        
    }

}


