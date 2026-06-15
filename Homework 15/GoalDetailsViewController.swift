import UIKit
import SnapKit

class GoalDetailsViewController: UIViewController {
    
    weak var delegate: ViewController?
    var goalIndex: Int = 0
    
    private let goalNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 40, weight: .bold)
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.textColor = .gray
        return label
    }()
    
    private let progressLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        return label
    }()
    
    private let progressSlider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 0
        slider.maximumValue = 100
        slider.addTarget(self, action: #selector(sliderValueChanged), for: .valueChanged)
        return slider
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
}

private extension GoalDetailsViewController {
    func setupUI() {
       
        title = "Details"
        view.backgroundColor = .white
        
        guard let goal = delegate?.goals[goalIndex] else { return }
        
        goalNameLabel.text = goal.title
        descriptionLabel.text = goal.description
        progressLabel.text = "Progress: \(goal.progress)%"
        progressSlider.value = goal.progress
        
        view.addSubview(goalNameLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(progressLabel)
        view.addSubview(progressSlider)
        
        
        goalNameLabel.snp.makeConstraints { make in
            make.top.equalTo(self.view.safeAreaLayoutGuide).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        descriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(goalNameLabel.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        progressSlider.snp.makeConstraints { make in
            make.top.equalTo(progressLabel.snp.bottom).offset(10)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        progressLabel.snp.makeConstraints { make in
            make.top.equalTo(descriptionLabel.snp.bottom).offset(30)
            make.leading.equalTo(progressSlider.snp.trailing).offset(20)
        }
    }
    
    @objc func sliderValueChanged() {
        let currentProgress = progressSlider.value
        progressLabel.text = "Progress: \(currentProgress)%"
        delegate?.goals[goalIndex].progress = currentProgress
    }
}


