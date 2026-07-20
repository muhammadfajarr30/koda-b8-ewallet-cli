package models

import "time"

type Transaction struct {
	TransactionID     int64
	SenderWalletID    *int64
	ReceiverWalletID  *int64
	TransactionTypeID int64
	Amount            float64
	Status            string
	CreatedAt         time.Time
}
