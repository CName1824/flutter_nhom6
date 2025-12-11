import 'package:flutter/material.dart';

class MyBooking extends StatelessWidget {
  const MyBooking({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              decoration: BoxDecoration(color: Colors.blue[700]),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange, width: 2),
                ),
                child: Row(
                  children: [
                    Icon(Icons.arrow_back, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Xung quanh vị trí hiện tại',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '23 thg 10 — 24 thg 10',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Filter buttons
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(child: _buildFilterChip('Sắp xếp', Icons.swap_vert)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildFilterChip('Lọc', Icons.tune)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildFilterChip('Bản đồ', Icons.map_outlined),
                  ),
                ],
              ),
            ),

            // Results count
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 8),
              child: Text(
                '757 chỗ nghỉ',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),

            const SizedBox(height: 8),

            // Hotel list
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _buildHotelCard(
                    hasBreakfast: true,
                    hotelName: 'ahhill Boutique',
                    rating: '9.5',
                    ratingLabel: 'Xuất sắc',
                    reviewCount: '95 đánh giá',
                    location: 'Huế',
                    distance: 'Cách bạn 0,6km',
                    roomType: '1 suite riêng tư: 1 giường',
                    price: 'US\$109',
                    imageUrl: 'assets/images/hotel5.jpg',
                  ),
                  const SizedBox(height: 12),
                  _buildHotelCard(
                    hasBreakfast: true,
                    hotelName: 'An Nam Hue Boutique',
                    rating: '9.2',
                    ratingLabel: 'Tuyệt hảo',
                    reviewCount: '34 đánh giá',
                    location: 'Cư Chính',
                    distance: 'Cách bạn 0,9km',
                    roomType: '1 phòng khách sạn: 1 giường',
                    price: 'US\$20',
                    imageUrl: 'assets/images/hotel6.jpg',
                  ),
                  const SizedBox(height: 12),
                  _buildHotelCard(
                    hasBreakfast: false,
                    hotelName: 'Huế Jade Hill Villa',
                    rating: '9.0',
                    ratingLabel: 'Rất tốt',
                    reviewCount: '1 đánh giá',
                    location: 'Cư Chính',
                    distance: 'Cách bạn 1,3km',
                    roomType: '1 biệt thự nguyên căn – 1.000 m²',
                    extraInfo:
                        '4 giường • 3 phòng ngủ • 1 phòng khách • 3 phòng tắm',
                    price: 'US\$285',
                    hasWarning: true,
                    imageUrl: 'assets/images/hotel7.jpg',
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[400]!),
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: Colors.black87),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildHotelCard({
    required bool hasBreakfast,
    required String hotelName,
    required String rating,
    required String ratingLabel,
    required String reviewCount,
    required String location,
    required String distance,
    required String roomType,
    String? extraInfo,
    required String price,
    bool hasWarning = false,
    required String imageUrl,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
                child: Image.asset(
                  imageUrl,
                  width: 126,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 126,
                      height: 180,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.hotel,
                        size: 40,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
              if (hasBreakfast)
                Positioned(
                  top: 8,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    color: Colors.green[700],
                    child: const Text(
                      'Bao bữa sáng',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // Details section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              hotelName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.orange[700],
                                ),
                                Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.orange[700],
                                ),
                                Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.orange[700],
                                ),
                                Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.orange[700],
                                ),
                                Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.orange[700],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.favorite_border,
                        size: 22,
                        color: Colors.grey[700],
                      ),
                    ],
                  ),

                  if (rating.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue[800],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            rating,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '$ratingLabel · $reviewCount',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[800],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ] else if (ratingLabel.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      ratingLabel,
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ],

                  if (location.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Colors.blue[700],
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '$location · $distance',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],

                  if (roomType.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        roomType,
                        style: TextStyle(fontSize: 13, color: Colors.grey[800]),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],

                  if (extraInfo != null) ...[
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        extraInfo,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                          height: 1.3,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],

                  if (price.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            price,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Đã bao gồm thuế và phí',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  if (hasWarning) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Chỉ còn 1 căn với giá này trên Booking.com',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.red[800],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                Icons.check,
                                size: 12,
                                color: Colors.green[700],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Không cần thanh toán trước',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
