import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'rating_stars.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;

  const RecipeCard({super.key, required this.recipe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 8,  // زيادة الظل لمظهر أكثر عمقاً
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),  // زوايا أكثر استدارة
        shadowColor: Colors.black26,  // لون الظل أكثر نعومة
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(  // تدرج لوني خفيف لجعل البطاقة أكثر حيوية
              colors: [Colors.white, Color(0xFFFFF5F0)],  // من الأبيض إلى لون الخلفية الدافئ
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // الصورة مع Hero animation
              Hero(
                tag: recipe.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    recipe.image,
                    height: 300,  // زيادة الارتفاع قليلاً لصورة أكبر
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 140,
                        color: Colors.grey[200],
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 140,
                        color: Colors.grey[200],
                        child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
              // المحتوى النصي
              Padding(
                padding: const EdgeInsets.all(12.0),  // زيادة الحشو لمساحة أكبر
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // اسم الوصفة
                    Text(
                      recipe.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,  // حجم أكبر للاسم
                        color: Color(0xFF333333),  // لون داكن للنص
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 6),
                    // الوصف
                    Text(
                      recipe.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],  // لون رمادي للوصف
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8),
                    // النجوم والوقت
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RatingStars(rating: recipe.rating),
                        Row(
                          children: [
                            Icon(Icons.access_time, size: 16, color: Color(0xFFFF7043)),  // أيقونة للوقت بلون الثيم
                            SizedBox(width: 4),
                            Text(
                              recipe.cookingTime,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFFFF7043),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}