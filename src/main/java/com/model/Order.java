package com.model;

import java.sql.Timestamp;

public class Order {
	private int orderId;
    private int userId;
    private Timestamp orderDate;
    private double totalAmount;
    private String status;
    
    private String shippingName;
    private String shippingAddress;
    private String mobileNumber;
    private String paymentMethod;
	public Order() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Order(int orderId, int userId, Timestamp orderDate, double totalAmount, String status, String shippingName,
			String shippingAddress, String mobileNumber, String paymentMethod) {
		super();
		this.orderId = orderId;
		this.userId = userId;
		this.orderDate = orderDate;
		this.totalAmount = totalAmount;
		this.status = status;
		this.shippingName = shippingName;
		this.shippingAddress = shippingAddress;
		this.mobileNumber = mobileNumber;
		this.paymentMethod = paymentMethod;
	}
	public int getOrderId() {
		return orderId;
	}
	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}
	public int getUserId() {
		return userId;
	}
	public void setUserId(int userId) {
		this.userId = userId;
	}
	public Timestamp getOrderDate() {
		return orderDate;
	}
	public void setOrderDate(Timestamp orderDate) {
		this.orderDate = orderDate;
	}
	public double getTotalAmount() {
		return totalAmount;
	}
	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getShippingName() {
		return shippingName;
	}
	public void setShippingName(String shippingName) {
		this.shippingName = shippingName;
	}
	public String getShippingAddress() {
		return shippingAddress;
	}
	public void setShippingAddress(String shippingAddress) {
		this.shippingAddress = shippingAddress;
	}
	public String getMobileNumber() {
		return mobileNumber;
	}
	public void setMobileNumber(String mobileNumber) {
		this.mobileNumber = mobileNumber;
	}
	public String getPaymentMethod() {
		return paymentMethod;
	}
	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}
	@Override
	public String toString() {
		return "Order [orderId=" + orderId + ", userId=" + userId + ", orderDate=" + orderDate + ", totalAmount="
				+ totalAmount + ", status=" + status + ", shippingName=" + shippingName + ", shippingAddress="
				+ shippingAddress + ", mobileNumber=" + mobileNumber + ", paymentMethod=" + paymentMethod + "]";
	}
    
	
}
