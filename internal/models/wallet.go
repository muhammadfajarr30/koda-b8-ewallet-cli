package models

import "time"

type Wallet struct {
	ID        int64
	UserID    int64
	Balance   float64
	CreatedAt time.Time
	UpdatedAt time.Time
}
