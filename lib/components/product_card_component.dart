import 'package:flutter/material.dart';
import 'package:pert_application_8/models/product.dart';


class ProductCardComponent extends StatelessWidget {
  final product;

  const ProductCardComponent({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){},
      child: Card(
        clipBehavior: .antiAlias,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: Image.network(
                product.thumbnail,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _,_) => const Icon(Icons.broken_image, size: 40,),
              ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(product.title, style: TextStyle(
                      fontWeight: .bold
                    ),),
                    SizedBox(height: 4,),
                    Text("Rp. ${product.price.toString()}", style:TextStyle(
                      fontWeight: .w600,
                      color: Colors.green
                    ) ,),
                  ],
                ),
              )
          ],
        ),
      ),

    );
  }
}
