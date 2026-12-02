SELECT customer_id, purchase_amount FROM customer WHERE discount_applied = 'Yes' AND purchase_amount >=( SELECT avg( purchase_amount ) FROM customer ) 
ORDER BY
	purchase_amount DESC,
	customer_id