import '../model/deliveryBoyModel.dart';
import '../model/orderModel.dart';

final mockDeliveryBoyList = [
  {
    "id": "DB001",
    "name": "Rahul Kumar",
    "phone": "9876543210",
    "otp": "1234",
    "token": "fcm_mock_token_123456789",
    "vehicleType": "Bike",
    "vehicleNumber": "KL-07-AB-2345",
    "currentStatus": "on_delivery",
    "assignedOrders": [
      {
        "orderId": "ORD1001",
        "status": "pickedUp",
        "orderDate": "2026-01-03T09:15:00Z",
        "customer": {
          "name": "Ameen Ali",
          "phone": "+91-9000000001",
          "address": "Kakkanad, Kochi, Kerala"
        },
        "items": [
          {
            "productId": "P001",
            "name": "Basmati Rice 5kg",
            "quantity": 1,
            "price": 750
          },
          {
            "productId": "P002",
            "name": "Sunflower Oil 1L",
            "quantity": 2,
            "price": 180
          }
        ],
        "payment": {"method": "COD", "amount": 1110, "paid": false},
        "delivery": {
          "expectedTime": "2026-01-03T11:00:00Z",
          "lat": 10.0159,
          "lng": 76.3419
        }
      },
      {
        "orderId": "ORD1002",
        "status": "outForDelivery",
        "orderDate": "2026-01-03T09:45:00Z",
        "customer": {
          "name": "Sana K",
          "phone": "+91-9000000002",
          "address": "Edappally, Kochi, Kerala"
        },
        "items": [
          {"productId": "P003", "name": "Sugar 1kg", "quantity": 3, "price": 55}
        ],
        "payment": {"method": "Online", "amount": 165, "paid": true},
        "delivery": {
          "expectedTime": "2026-01-03T11:30:00Z",
          "lat": 10.0261,
          "lng": 76.3085
        }
      },
      {
        "orderId": "ORD1003",
        "status": "delivered",
        "orderDate": "2026-01-03T08:30:00Z",
        "deliveredAt": "2026-01-03T10:10:00Z",
        "customer": {
          "name": "Arjun P",
          "phone": "+91-9000000003",
          "address": "Vyttila, Kochi, Kerala"
        },
        "items": [
          {
            "productId": "P004",
            "name": "Milk 500ml",
            "quantity": 2,
            "price": 30
          }
        ],
        "delivery": {
          "expectedTime": "2026-01-03T11:30:00Z",
          "lat": 10.0261,
          "lng": 76.3085
        },
        "payment": {"method": "Online", "amount": 60, "paid": true}
      }
    ]
  }
];
void updateMockOrderStatus(
  String token,
  String orderId,
  OrderStatus status,
) {
  final boyIndex = mockDeliveryBoyList.indexWhere((e) => e['token'] == token);
  if (boyIndex == -1) return;

  final orders = mockDeliveryBoyList[boyIndex]['assignedOrders'] as List;

  final orderIndex = orders.indexWhere((o) => o['orderId'] == orderId);
  if (orderIndex == -1) return;

  orders[orderIndex]['status'] = status.name;

  if (status == OrderStatus.delivered) {
    orders[orderIndex]['deliveredAt'] = DateTime.now().toIso8601String();
  }
}

// final deliveryBoy = DeliveryBoyModel.fromJson(mockDeliveryBoyJson);
