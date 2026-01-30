//
//  HomeViewController.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import UIKit

enum TableOption {
    case cats
    case likes
}

class HomeViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var catBarImage: UIImageView!
    @IBOutlet weak var likeDislikeImage: UIImageView!
    @IBOutlet weak var customTabBarView: UIViewX!
    @IBOutlet weak var homeTitle: UILabel!
    @IBOutlet weak var emptyListView: UIView!
    
    private var viewModel: HomeViewModel
    private var tableOption: TableOption = .cats
    private var catsIndexPath: IndexPath?
    private var likesIndexPath: IndexPath?
    
    required init?(coder: NSCoder) {
        self.viewModel = DependencyContainer.shared.makeHomeViewModel()
        super.init(coder: coder)
    }
    
    func configure(viewModel: HomeViewModel) {
        self.viewModel = viewModel
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        bindViewModel()
        viewModel.loadCats()
    }
    
    private func setupUI() {
        navigationController?.interactivePopGestureRecognizer?.isEnabled = true
        navigationController?.interactivePopGestureRecognizer?.delegate = self
        
        customTabBarView.layer.cornerRadius = 16
        customTabBarView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "CatsCell", bundle: nil), forCellReuseIdentifier: "CatsCell")
        tableView.register(UINib(nibName: "LikeHistoricCell", bundle: nil), forCellReuseIdentifier: "LikeHistoricCell")
    }
    
    private func bindViewModel() {
        viewModel.onStateChanged = { [weak self] state in
            self?.handleStateChange(state)
        }
    }
    
    private func handleStateChange(_ state: HomeViewState) {
        switch state {
        case .idle:
            break
            
        case .loading:
            showLoadingView(vista: self)
            
        case .loaded(_):
            HideLoadingView(vista: self)
            emptyListView.isHidden = true
            tableView.isHidden = false
            tableView.reloadData()
            
        case .error(let message):
            HideLoadingView(vista: self)
            showErrorAlert(message: message)
            emptyListView.isHidden = false
            tableView.isHidden = true
            
        case .empty:
            HideLoadingView(vista: self)
            emptyListView.isHidden = false
            tableView.isHidden = true
        }
    }
    
    private func showErrorAlert(message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .cancel))
        present(alert, animated: true)
    }
    
    private func topVisibleIndexPath() -> IndexPath? {
        return tableView.indexPathsForVisibleRows?.sorted().first
    }
    
    @IBAction func catsAction(_ sender: Any) {
        likesIndexPath = topVisibleIndexPath()

        homeTitle.text = "Cats"
        tableOption = .cats
        catBarImage.image = UIImage(named: "CatsSelected")
        likeDislikeImage.image = UIImage(named: "LikeDislikeUnSelected")

        let isEmpty = viewModel.numberOfCats == 0
        emptyListView.isHidden = !isEmpty
        tableView.isHidden = isEmpty

        tableView.reloadData()

        restoreScrollPosition(indexPath: catsIndexPath)
    }


    
    @IBAction func likeDislikeAction(_ sender: Any) {
        catsIndexPath = topVisibleIndexPath()

        homeTitle.text = "Likes"
        tableOption = .likes
        catBarImage.image = UIImage(named: "CatsUnselected")
        likeDislikeImage.image = UIImage(named: "LikeDisLikeSelected")

        viewModel.loadFavorites()

        let isEmpty = viewModel.numberOfFavorites == 0
        emptyListView.isHidden = !isEmpty
        tableView.isHidden = isEmpty

        tableView.reloadData()

        restoreScrollPosition(indexPath: likesIndexPath)
    }
    
    private func restoreScrollPosition(indexPath: IndexPath?) {
        guard let indexPath = indexPath else { return }

        DispatchQueue.main.async {
            self.tableView.scrollToRow(
                at: indexPath,
                at: .top,
                animated: false
            )
        }
    }



    
    @objc private func handleLike(sender: UIButton) {
        let index = sender.tag
        guard let cat = viewModel.getCat(at: index) else { return }
        
        if cat.isLiked == true {
            let success = viewModel.toggleLike(for: cat.name, currentStatus: cat.isLiked, Image: cat.image?.url ?? "")
            if success {
                viewModel.updateCatLikeStatus(at: index, isLiked: nil)
                if let cell = tableView.cellForRow(at: IndexPath(row: index, section: 0)) as? CatsCell {
                    animateLikeButton(cell: cell, isLiked: false)
                }
            }
            return
        }
        
        guard viewModel.canAddMoreFavorites() else {
            showLinkCardAlert()
            return
        }
        
        let success = viewModel.toggleLike(for: cat.name, currentStatus: cat.isLiked, Image: cat.image?.url ?? "")
        if success {
            viewModel.updateCatLikeStatus(at: index, isLiked: true)
            if let cell = tableView.cellForRow(at: IndexPath(row: index, section: 0)) as? CatsCell {
                animateLikeButton(cell: cell, isLiked: true)
            }
        }
    }
    
    @objc private func handleDislike(sender: UIButton) {
        let index = sender.tag
        guard let cat = viewModel.getCat(at: index) else { return }
        
        if cat.isLiked == false {
            let success = viewModel.toggleDislike(for: cat.name, currentStatus: cat.isLiked, Image: cat.image?.url ?? "")
            if success {
                viewModel.updateCatLikeStatus(at: index, isLiked: nil)
                if let cell = tableView.cellForRow(at: IndexPath(row: index, section: 0)) as? CatsCell {
                    animateDislikeButton(cell: cell, isDisliked: false)
                }
            }
            return
        }
        
        guard viewModel.canAddMoreFavorites() else {
            showLinkCardAlert()
            return
        }
        
        let success = viewModel.toggleDislike(for: cat.name, currentStatus: cat.isLiked, Image: cat.image?.url ?? "")
        if success {
            viewModel.updateCatLikeStatus(at: index, isLiked: false)
            if let cell = tableView.cellForRow(at: IndexPath(row: index, section: 0)) as? CatsCell {
                animateDislikeButton(cell: cell, isDisliked: true)
            }
        }
    }
    
    private func showLinkCardAlert() {
        let alert = UIAlertController(
            title: "Cupo alcanzado",
            message: "Solo puedes guardar 3 favoritos. ¿Deseas vincular una tarjeta para desbloquear acceso ilimitado?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        alert.addAction(UIAlertAction(title: "Vincular Tarjeta", style: .default) { _ in
            self.showCardLinkingForm()
        })
        
        present(alert, animated: true)
    }
    
    private func showCardLinkingForm() {
        let alert = UIAlertController(title: "Vincular Tarjeta", message: nil, preferredStyle: .alert)
        
        alert.addTextField { tf in
            tf.placeholder = "Número (ej. 4242424242424242)"
            tf.keyboardType = .numberPad
        }
        alert.addTextField { tf in
            tf.placeholder = "CVV (ej. 123)"
            tf.keyboardType = .numberPad
        }
        alert.addTextField { tf in
            tf.placeholder = "Expiración (MM/YY)"
        }
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        alert.addAction(UIAlertAction(title: "Vincular", style: .default) { _ in
            let fields = alert.textFields ?? []
            let number = (fields[0].text ?? "").trimmingCharacters(in: .whitespaces)
            let cvv = (fields[1].text ?? "").trimmingCharacters(in: .whitespaces)
            let expiry = (fields[2].text ?? "").trimmingCharacters(in: .whitespaces)
            
            if number.count >= 12 && cvv.count >= 3 && expiry.count >= 5 {
                if self.viewModel.linkCard(number: number, cvv: cvv, expiry: expiry) {
                    self.showSuccessMessage("¡Tarjeta vinculada! Ahora tienes favoritos ilimitados.")
                } else {
                    self.showErrorAlert(message: "No se pudo vincular la tarjeta.")
                }
            } else {
                self.showErrorAlert(message: "Por favor ingresa datos válidos.")
            }
        })
        
        present(alert, animated: true)
    }
    
    private func showSuccessMessage(_ message: String) {
        let alert = UIAlertController(title: "Éxito", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func animateLikeButton(cell: CatsCell, isLiked: Bool) {
        cell.heightLike.constant = 16
        
        UIView.animate(withDuration: 0.2, delay: 0.0, options: .curveEaseOut) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            cell.heightLike.constant = 24
            
            UIView.animate(withDuration: 0.2, delay: 0.0, options: .curveEaseOut) {
                self.view.layoutIfNeeded()
            } completion: { _ in
                cell.likeImage.image = UIImage(named: isLiked ? "LikeFill" : "like")
                if isLiked {
                    cell.dislikeImage.image = UIImage(named: "Dislike")
                }
            }
        }
    }
    
    private func animateDislikeButton(cell: CatsCell, isDisliked: Bool) {
        cell.heightDisLike.constant = 16
        
        UIView.animate(withDuration: 0.2, delay: 0.0, options: .curveEaseOut) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            cell.heightDisLike.constant = 24
            
            UIView.animate(withDuration: 0.2, delay: 0.0, options: .curveEaseOut) {
                self.view.layoutIfNeeded()
            } completion: { _ in
                cell.dislikeImage.image = UIImage(named: isDisliked ? "DislikeFill" : "Dislike")
                if isDisliked {
                    cell.likeImage.image = UIImage(named: "like")
                }
            }
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let detailVC = segue.destination as? CatDetailViewController,
           let cat = sender as? Cat {
            detailVC.configure(cat: cat)
        }
    }
}

extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tableOption == .cats ? viewModel.numberOfCats : viewModel.numberOfFavorites
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableOption == .cats {
            return configureCatCell(at: indexPath)
        } else {
            return configureFavoriteCell(at: indexPath)
        }
    }
    
    private func configureCatCell(at indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CatsCell", for: indexPath) as! CatsCell
        
        guard let cat = viewModel.getCat(at: indexPath.row) else {
            return cell
        }
        
        cell.imageViewBack.loadFrom(urlString: cat.image?.url ?? "")
        cell.catImageView.loadFrom(urlString: cat.image?.url ?? "")
        cell.cellTitle.text = cat.name
        cell.dislikeButton.tag = indexPath.row
        cell.likeButton.tag = indexPath.row
        cell.dislikeButton.addTarget(self, action: #selector(handleDislike(sender:)), for: .touchUpInside)
        cell.likeButton.addTarget(self, action: #selector(handleLike(sender:)), for: .touchUpInside)
        if let isLiked = cat.isLiked {
            cell.likeImage.image = UIImage(named: isLiked ? "LikeFill" : "like")
            cell.dislikeImage.image = UIImage(named: isLiked ? "Dislike" : "DislikeFill")
        } else {
            cell.likeImage.image = UIImage(named: "like")
            cell.dislikeImage.image = UIImage(named: "Dislike")
        }
        
        cell.selectionStyle = .none
        return cell
    }
    
    private func configureFavoriteCell(at indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LikeHistoricCell", for: indexPath) as! LikeDisLikeCell
        
        guard indexPath.row < viewModel.favorites.count else {
            return cell
        }
        
        let favorite = viewModel.favorites[indexPath.row]
        cell.name.text = favorite.name
        cell.imageViewBack.loadFrom(urlString: favorite.imageURL)
        cell.catImageView.loadFrom(urlString: favorite.imageURL)

        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        cell.time.text = dateFormatter.string(from: favorite.date)
        
        cell.likeImage.image = UIImage(named: favorite.isLike ? "LikeFill" : "DislikeFill")
        cell.selectionStyle = .none
        
        return cell
    }
}

extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard tableOption == .cats,
              let cat = viewModel.getCat(at: indexPath.row) else {
            return
        }
        
        performSegue(withIdentifier: "CatDetail", sender: cat)
    }
}

extension HomeViewController: UIGestureRecognizerDelegate {}
