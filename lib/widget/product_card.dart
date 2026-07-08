import 'package:flutter/material.dart';
import 'package:flutter_project/model/product_model.dart';
import 'package:flutter_project/productcontroller.dart';
class ProductCard extends StatelessWidget {
  final Products product;
  final VoidCallback onDelete;
  const ProductCard({
    super.key,
    required this.product,
    required this.onDelete
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Image.network(
          product.images != null && product.images!.isNotEmpty 
            ? product.images![0] 
            : 'https://via.placeholder.com/150',
          height: 100,
          width: 100,
          fit: BoxFit.cover,
        )
              ),
              Text(product.title.toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              ),
              Text(product.price.toString(),style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(onPressed: () {}, icon: Icon(Icons.edit,color: Colors.blue,)),
                  IconButton(
                    onPressed:onDelete,
                    icon: Icon(Icons.delete,
                    color: Colors.red),),
                    
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
