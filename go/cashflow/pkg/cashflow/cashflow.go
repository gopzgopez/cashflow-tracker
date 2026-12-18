package cashflow

import "time"

type Account struct {
	ID             int64
	Name           string
	Description    string
	InitialBalance int64
	IsArchived     bool
}

type Category struct {
	ID int64
	// Type of the transaction, could be an expense, income, or transfer between accounts
	Type        int // 0 - expense, 1 - income, 2 - transfer
	Name        string
	Description string
	IsArchived  bool
}

type Tag struct {
	ID          int64
	Name        string
	Description string
	IsArchived  bool
}

type Transaction struct {
	// ID of the transaction
	ID int64

	// Date of the transaction
	Date time.Time

	// Details of the transaction
	Details string

	// Category of the transaction
	// 0 - uncategorized
	CategoryID int

	// Other tags a transaction may be a part of
	Tags []int64

	// Transaction Amount in PHP, Centavos
	// Positive = inflow, Negative = outflow
	TotalAmount int64

	// Breakdown of the total amount to the accounts
	AccountBreakdown []AccountTransaction
}

type AccountTransaction struct {
	// ID of the transaction on the account
	ID int64

	// ID of the transaction this refers to
	TransactionID int64

	// ID of the account for this transaction
	AccountID int64

	// Amount of the transaction related to the account
	Amount int64
}

type TransactionTag struct {
	// ID of the transaction tag
	ID int64

	// ID of the transaction this refers to
	TransactionID int64

	// ID of the tag for this transaction
	TagID int64
}
