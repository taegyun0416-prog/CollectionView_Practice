import UIKit
import SnapKit
import Then


class ViewController: UIViewController {

    var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout().then {
            $0.minimumLineSpacing = 60
            $0.minimumInteritemSpacing = 5
            $0.scrollDirection = .horizontal
            $0.itemSize = .init(width: 100, height: 100)
        }
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout).then {
            $0.backgroundColor = .black
        }
        return cv
    }()
        
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(collectionView)
        
        collectionView.delegate = self
        collectionView.dataSource = self
        
        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
        
        autoLayout()
        func autoLayout() {
                collectionView.snp.makeConstraints {
                    $0.edges.equalToSuperview()
                }
            }
      }

    }


extension ViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 50
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
        cell.backgroundColor = .cyan
        return cell
    }
}

