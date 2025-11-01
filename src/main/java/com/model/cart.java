package com.model;

public class Cart {
		
	
		private int cartId;
	    private String productId; 
	    private String productName;
	    private double price;
	    private int quantity;
	    private String size; 
	    private int userId;
		public Cart() {
			super();
			// TODO Auto-generated constructor stub
		}
		public Cart(int cartId, String productId, String productName, double price, int quantity, String size,
				int userId) {
			super();
			this.cartId = cartId;
			this.productId = productId;
			this.productName = productName;
			this.price = price;
			this.quantity = quantity;
			this.size = size;
			this.userId = userId;
		}
		public int getCartId() {
			return cartId;
		}
		public void setCartId(int cartId) {
			this.cartId = cartId;
		}
		public String getProductId() {
			return productId;
		}
		public void setProductId(String productId) {
			this.productId = productId;
		}
		public String getProductName() {
			return productName;
		}
		public void setProductName(String productName) {
			this.productName = productName;
		}
		public double getPrice() {
			return price;
		}
		public void setPrice(double price) {
			this.price = price;
		}
		public int getQuantity() {
			return quantity;
		}
		public void setQuantity(int quantity) {
			this.quantity = quantity;
		}
		public String getSize() {
			return size;
		}
		public void setSize(String size) {
			this.size = size;
		}
		public int getUserId() {
			return userId;
		}
		public void setUserId(int userId) {
			this.userId = userId;
		}
		@Override
		public String toString() {
			return "Cart [cartId=" + cartId + ", productId=" + productId + ", productName=" + productName + ", price="
					+ price + ", quantity=" + quantity + ", size=" + size + ", userId=" + userId + "]";
		}
	    
	    
    
}
