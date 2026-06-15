import UIKit
import SnapKit

class AddingGoalViewController: UIViewController {
    
    weak var delegate: ViewController?
    
    private let textField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Target name (required)"
        textField.borderStyle = .roundedRect
        return textField
    }()
    
    private let textView: UITextView = {
        let textView = UITextView()
        textView.layer.borderWidth = 1
        textView.layer.borderColor = UIColor.lightGray.cgColor
        textView.layer.cornerRadius = 6
        return textView
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton()
        button.setTitle("Save", for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 8
        button.addTarget(self, action: #selector(saveGoal), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
         super.viewDidLoad()
        
        setupUI()
    }
}

private extension AddingGoalViewController {
    func setupUI() {
        
        title = "New Goal"
        view.backgroundColor = .white
        
        view.addSubview(textField)
        view.addSubview(textView)
        view.addSubview(saveButton)
        
        textField.snp.makeConstraints { make in
            make.top.equalTo(self.view.safeAreaLayoutGuide).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(44)
        }
        
        textView.snp.makeConstraints { make in
            make.top.equalTo(textField.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(120)
        }
        
        saveButton.snp.makeConstraints { make in
            make.top.equalTo(textView.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)
        }
    }
}

private extension AddingGoalViewController {
    @objc func saveGoal() {
        guard let title = textField.text, !title.isEmpty else { return }
        let description = textView.text.isEmpty ? "no description": textView.text!
        let newGoal = Goal(title: title, description: description, progress: 0.0)
        
        delegate?.goals.append(newGoal)
        
        navigationController?.popViewController(animated: true)
    }
}
