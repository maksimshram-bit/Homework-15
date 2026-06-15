import UIKit
import SnapKit

struct Goal {
    var title: String
    var description: String?
    var progress: Float
}

class ViewController: UIViewController {
    
    var goals: [Goal] = [Goal(title: "Example goal", description: "Description", progress: 45)]
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
}

private extension ViewController {
    func setupTableView() {
        
        title = "Goals"
        
        view.backgroundColor = .white
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addGoal))
       
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

private extension ViewController {
    @objc func addGoal() {
        let addingGoalVC = AddingGoalViewController()
        addingGoalVC.delegate = self
        
        navigationController?.pushViewController(addingGoalVC, animated: true)
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        goals.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let goal = goals[indexPath.row]
        cell.textLabel?.text = "\(goal.title) - \(goal.progress)%"
        return cell
    }
}

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let detailVC = GoalDetailsViewController()
        detailVC.delegate = self
        detailVC.goalIndex = indexPath.row
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
}



