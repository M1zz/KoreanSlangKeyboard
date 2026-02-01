import UIKit

enum KeyboardMode {
    case slang
    case sentence
}

class KeyboardViewController: UIInputViewController {

    // MARK: - Properties
    private var collectionView: UICollectionView!
    private var categoryScrollView: UIScrollView!
    private var categoryStackView: UIStackView!
    private var containerView: UIView!
    private var modeToggleButton: UIButton!

    private var currentMode: KeyboardMode = .slang
    private var currentCategory: SlangCategory = .general
    private var currentSentenceCategory: SentenceCategory = .greetings
    private var filteredSlangs: [SlangItem] = []
    private var filteredSentences: [SentenceItem] = []
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateContent()
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        updateLayout()
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        // Container View
        containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = UIColor.systemBackground
        view.addSubview(containerView)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: view.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            containerView.heightAnchor.constraint(equalToConstant: 280)
        ])

        setupCategoryBar()
        setupCollectionView()
        setupBottomBar()
    }
    
    private func setupCategoryBar() {
        // Mode toggle button
        modeToggleButton = UIButton(type: .system)
        modeToggleButton.translatesAutoresizingMaskIntoConstraints = false
        modeToggleButton.setTitle("💬", for: .normal)
        modeToggleButton.titleLabel?.font = UIFont.systemFont(ofSize: 20)
        modeToggleButton.backgroundColor = UIColor.systemBlue
        modeToggleButton.layer.cornerRadius = 15
        modeToggleButton.addTarget(self, action: #selector(toggleMode), for: .touchUpInside)
        containerView.addSubview(modeToggleButton)

        categoryScrollView = UIScrollView()
        categoryScrollView.translatesAutoresizingMaskIntoConstraints = false
        categoryScrollView.showsHorizontalScrollIndicator = false
        categoryScrollView.backgroundColor = UIColor.systemGray5
        containerView.addSubview(categoryScrollView)

        categoryStackView = UIStackView()
        categoryStackView.translatesAutoresizingMaskIntoConstraints = false
        categoryStackView.axis = .horizontal
        categoryStackView.spacing = 8
        categoryStackView.alignment = .center
        categoryScrollView.addSubview(categoryStackView)

        updateCategoryList()

        NSLayoutConstraint.activate([
            modeToggleButton.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 5),
            modeToggleButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 8),
            modeToggleButton.widthAnchor.constraint(equalToConstant: 30),
            modeToggleButton.heightAnchor.constraint(equalToConstant: 30),

            categoryScrollView.topAnchor.constraint(equalTo: containerView.topAnchor),
            categoryScrollView.leadingAnchor.constraint(equalTo: modeToggleButton.trailingAnchor, constant: 8),
            categoryScrollView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            categoryScrollView.heightAnchor.constraint(equalToConstant: 40),

            categoryStackView.topAnchor.constraint(equalTo: categoryScrollView.topAnchor),
            categoryStackView.bottomAnchor.constraint(equalTo: categoryScrollView.bottomAnchor),
            categoryStackView.leadingAnchor.constraint(equalTo: categoryScrollView.leadingAnchor, constant: 8),
            categoryStackView.trailingAnchor.constraint(equalTo: categoryScrollView.trailingAnchor, constant: -8),
            categoryStackView.heightAnchor.constraint(equalTo: categoryScrollView.heightAnchor)
        ])

        updateCategoryButtons()
    }
    
    private func createSlangCategoryButton(for category: SlangCategory) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(category.displayName, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        button.layer.cornerRadius = 14
        button.contentEdgeInsets = UIEdgeInsets(top: 6, left: 12, bottom: 6, right: 12)
        button.tag = SlangCategory.allCases.firstIndex(of: category) ?? 0
        button.addTarget(self, action: #selector(slangCategoryTapped(_:)), for: .touchUpInside)
        return button
    }

    private func createSentenceCategoryButton(for category: SentenceCategory) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(category.displayName, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        button.layer.cornerRadius = 14
        button.contentEdgeInsets = UIEdgeInsets(top: 6, left: 12, bottom: 6, right: 12)
        button.tag = SentenceCategory.allCases.firstIndex(of: category) ?? 0
        button.addTarget(self, action: #selector(sentenceCategoryTapped(_:)), for: .touchUpInside)
        return button
    }

    private func updateCategoryList() {
        // Remove all existing category buttons
        categoryStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }

        if currentMode == .slang {
            for category in SlangCategory.allCases {
                let button = createSlangCategoryButton(for: category)
                categoryStackView.addArrangedSubview(button)
            }
        } else {
            for category in SentenceCategory.allCases {
                let button = createSentenceCategoryButton(for: category)
                categoryStackView.addArrangedSubview(button)
            }
        }
    }
    
    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8
        layout.sectionInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = UIColor.systemBackground
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(SlangCell.self, forCellWithReuseIdentifier: "SlangCell")
        containerView.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: categoryScrollView.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -44)
        ])
    }
    
    private func setupBottomBar() {
        let bottomBar = UIView()
        bottomBar.translatesAutoresizingMaskIntoConstraints = false
        bottomBar.backgroundColor = UIColor.systemGray6
        containerView.addSubview(bottomBar)
        
        // Globe button (switch keyboard)
        let globeButton = UIButton(type: .system)
        globeButton.setImage(UIImage(systemName: "globe"), for: .normal)
        globeButton.addTarget(self, action: #selector(handleInputModeList(from:with:)), for: .allTouchEvents)
        globeButton.translatesAutoresizingMaskIntoConstraints = false
        bottomBar.addSubview(globeButton)
        
        // Backspace button
        let backspaceButton = UIButton(type: .system)
        backspaceButton.setImage(UIImage(systemName: "delete.left"), for: .normal)
        backspaceButton.addTarget(self, action: #selector(backspaceTapped), for: .touchUpInside)
        backspaceButton.translatesAutoresizingMaskIntoConstraints = false
        bottomBar.addSubview(backspaceButton)
        
        // Space button
        let spaceButton = UIButton(type: .system)
        spaceButton.setTitle("space", for: .normal)
        spaceButton.backgroundColor = UIColor.systemBackground
        spaceButton.layer.cornerRadius = 6
        spaceButton.addTarget(self, action: #selector(spaceTapped), for: .touchUpInside)
        spaceButton.translatesAutoresizingMaskIntoConstraints = false
        bottomBar.addSubview(spaceButton)
        
        // Return button
        let returnButton = UIButton(type: .system)
        returnButton.setImage(UIImage(systemName: "return"), for: .normal)
        returnButton.addTarget(self, action: #selector(returnTapped), for: .touchUpInside)
        returnButton.translatesAutoresizingMaskIntoConstraints = false
        bottomBar.addSubview(returnButton)
        
        NSLayoutConstraint.activate([
            bottomBar.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            bottomBar.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            bottomBar.heightAnchor.constraint(equalToConstant: 44),
            
            globeButton.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor, constant: 12),
            globeButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            globeButton.widthAnchor.constraint(equalToConstant: 40),
            
            backspaceButton.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -12),
            backspaceButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            backspaceButton.widthAnchor.constraint(equalToConstant: 40),
            
            returnButton.trailingAnchor.constraint(equalTo: backspaceButton.leadingAnchor, constant: -8),
            returnButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            returnButton.widthAnchor.constraint(equalToConstant: 40),
            
            spaceButton.leadingAnchor.constraint(equalTo: globeButton.trailingAnchor, constant: 8),
            spaceButton.trailingAnchor.constraint(equalTo: returnButton.leadingAnchor, constant: -8),
            spaceButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            spaceButton.heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    
    private func updateLayout() {
        if let layout = collectionView?.collectionViewLayout as? UICollectionViewFlowLayout {
            let width = (view.bounds.width - 32) / 2
            layout.itemSize = CGSize(width: width, height: 60)
        }
    }
    
    // MARK: - Actions
    @objc private func toggleMode() {
        currentMode = (currentMode == .slang) ? .sentence : .slang
        modeToggleButton.setTitle(currentMode == .slang ? "💬" : "✨", for: .normal)
        updateCategoryList()
        updateCategoryButtons()
        updateContent()
    }

    @objc private func slangCategoryTapped(_ sender: UIButton) {
        currentCategory = SlangCategory.allCases[sender.tag]
        updateCategoryButtons()
        updateSlangs()
    }

    @objc private func sentenceCategoryTapped(_ sender: UIButton) {
        currentSentenceCategory = SentenceCategory.allCases[sender.tag]
        updateCategoryButtons()
        updateSentences()
    }
    
    @objc private func backspaceTapped() {
        textDocumentProxy.deleteBackward()
    }
    
    @objc private func spaceTapped() {
        textDocumentProxy.insertText(" ")
    }
    
    @objc private func returnTapped() {
        textDocumentProxy.insertText("\n")
    }
    
    private func updateCategoryButtons() {
        if currentMode == .slang {
            for (index, view) in categoryStackView.arrangedSubviews.enumerated() {
                guard let button = view as? UIButton else { continue }
                let isSelected = index == SlangCategory.allCases.firstIndex(of: currentCategory)
                button.backgroundColor = isSelected ? UIColor.systemBlue : UIColor.systemBackground
                button.setTitleColor(isSelected ? .white : .systemBlue, for: .normal)
            }
        } else {
            for (index, view) in categoryStackView.arrangedSubviews.enumerated() {
                guard let button = view as? UIButton else { continue }
                let isSelected = index == SentenceCategory.allCases.firstIndex(of: currentSentenceCategory)
                button.backgroundColor = isSelected ? UIColor.systemBlue : UIColor.systemBackground
                button.setTitleColor(isSelected ? .white : .systemBlue, for: .normal)
            }
        }
    }

    private func updateSlangs() {
        filteredSlangs = SlangData.slangs(for: currentCategory)
        collectionView.reloadData()
    }

    private func updateSentences() {
        filteredSentences = SentenceData.sentences(for: currentSentenceCategory)
        collectionView.reloadData()
    }

    private func updateContent() {
        if currentMode == .slang {
            updateSlangs()
        } else {
            updateSentences()
        }
    }
    
    private func insertSlang(_ slang: SlangItem) {
        textDocumentProxy.insertText(slang.korean)

        // Visual feedback
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    private func insertSentence(_ sentence: SentenceItem) {
        textDocumentProxy.insertText(sentence.korean)

        // Visual feedback
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }
}

// MARK: - UICollectionViewDelegate & DataSource
extension KeyboardViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return currentMode == .slang ? filteredSlangs.count : filteredSentences.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SlangCell", for: indexPath) as! SlangCell
        if currentMode == .slang {
            cell.configure(with: filteredSlangs[indexPath.item])
        } else {
            cell.configure(with: filteredSentences[indexPath.item])
        }
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if currentMode == .slang {
            insertSlang(filteredSlangs[indexPath.item])
        } else {
            insertSentence(filteredSentences[indexPath.item])
        }
    }
}

// MARK: - SlangCell
class SlangCell: UICollectionViewCell {
    private let englishLabel = UILabel()
    private let koreanLabel = UILabel()
    private let arrowLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        contentView.backgroundColor = UIColor.systemGray6
        contentView.layer.cornerRadius = 10
        
        englishLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        englishLabel.textColor = UIColor.systemBlue
        englishLabel.translatesAutoresizingMaskIntoConstraints = false
        
        arrowLabel.text = "→"
        arrowLabel.font = UIFont.systemFont(ofSize: 10)
        arrowLabel.textColor = UIColor.systemGray
        arrowLabel.translatesAutoresizingMaskIntoConstraints = false
        
        koreanLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        koreanLabel.textColor = UIColor.label
        koreanLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(englishLabel)
        contentView.addSubview(arrowLabel)
        contentView.addSubview(koreanLabel)
        
        NSLayoutConstraint.activate([
            englishLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            englishLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            
            arrowLabel.centerYAnchor.constraint(equalTo: englishLabel.centerYAnchor),
            arrowLabel.leadingAnchor.constraint(equalTo: englishLabel.trailingAnchor, constant: 4),
            
            koreanLabel.topAnchor.constraint(equalTo: englishLabel.bottomAnchor, constant: 4),
            koreanLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            koreanLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10)
        ])
    }
    
    func configure(with slang: SlangItem) {
        englishLabel.text = slang.english
        koreanLabel.text = slang.korean
    }

    func configure(with sentence: SentenceItem) {
        englishLabel.text = sentence.english
        koreanLabel.text = sentence.korean
    }

    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.1) {
                self.contentView.backgroundColor = self.isHighlighted ?
                    UIColor.systemBlue.withAlphaComponent(0.3) : UIColor.systemGray6
            }
        }
    }
}
