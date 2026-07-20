package services

import (
	"context"
	"koda-b8-ewallet-cli/internal/models"
	"koda-b8-ewallet-cli/internal/repository"
)

type WalletService struct {
	walletRepo *repository.WalletRepository
}

func NewWalletService(walletRepo *repository.WalletRepository) *WalletService {
	return &WalletService{walletRepo: walletRepo}
}

func (s *WalletService) GetBalance(ctx context.Context, userID int64) (*models.Wallet, error) {
	return s.walletRepo.FindWalletByUserID(ctx, userID)
}
