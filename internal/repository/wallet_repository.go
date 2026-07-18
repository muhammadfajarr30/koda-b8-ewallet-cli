package repository

import (
	"context"
	"koda-b8-ewallet-cli/internal/models"

	"github.com/jackc/pgx/v5"
)

type WalletRepository struct {
	db *pgx.Conn
}

func NewWalletRepository(db *pgx.Conn) *WalletRepository {
	return &WalletRepository{db: db}

}

func (r *WalletRepository) FindWalletByUserID(ctx context.Context, userID int64) (*models.Wallet, error) {
	var w models.Wallet
	query := `SELECT wallet_id, user_id, balance, created_at, updated_at FROM wallet WHERE user_id = $1`
	err := r.db.QueryRow(ctx, query, userID).Scan(
		&w.ID, &w.UserID, &w.CreatedAt, &w.UpdatedAt,
	)

	return &w, err
}
