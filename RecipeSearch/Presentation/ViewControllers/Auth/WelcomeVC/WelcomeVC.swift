// ViewController.swift by mac 08.10.2026

import UIKit

final class WelcomeVC: UIViewController {

    // MARK: Repositories -
    let coreSavedRecipesRepo: CoreSavedRecipesRepo
    
    // MARK: Callback -
    var onCreateAccount: (() -> Void)?
    var onLogIn: (() -> Void)?
    var onTryDemoAccount: (() -> Void)?
    
    // MARK: LifeCircle -
    init(coreSavedRecipesRepo: CoreSavedRecipesRepo) {
        self.coreSavedRecipesRepo = coreSavedRecipesRepo
        super.init()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        super.loadView()
        self.view = createContentView()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    // MARK: Functions -
    private func createContentView() -> UIView {
        let contentView = WelcomeContentView(frame: .zero)
        
        // Buttons action
        contentView.onCreateAccount = { [weak self] in
            guard let strongSelf = self else { return }
            strongSelf.onCreateAccount?()
        }
        
        contentView.onLogIn = { [weak self] in
            guard let strongSelf = self else { return }
            strongSelf.onLogIn?()
        }
        
        contentView.onTryDemoAccount = { [weak self] in
            guard let strongSelf = self else { return }
            strongSelf.onTryDemoAccount?()
        }
        
        return contentView
    }
}
