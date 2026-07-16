package models

import "time"

type User struct {
	ID         int64
	FirstName  string
	LastName   string
	Email      string
	Password   string
	created_at time.Time
	updated_at time.Time
}
