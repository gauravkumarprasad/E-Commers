import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../model/model.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductTile({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CachedNetworkImage(
        imageUrl: product.image,
        width: 50,
        errorWidget: (_, __, ___) =>
        const Icon(Icons.error),
      ),
      title: Text(product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis),
      subtitle: Text("\$${product.price} ⭐ ${product.rating}"),
      onTap: onTap,
    );
  }
}
