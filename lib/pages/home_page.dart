import 'package:flutter/material.dart';
// ignore: unnecessary_import
import 'package:flutter/rendering.dart';
import 'package:apps/components/category_filter_component.dart';
import 'package:apps/components/favorite_component.dart';
import 'package:apps/components/product_card_component.dart';
import 'package:apps/providers/product_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    
    super.initState();

    Future.microtask((){
      if(mounted){
        context.read<ProductProvider>().fetchProducts("all");
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Catalog"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [FavoriteComponent()],
      ),
      body: Consumer<ProductProvider>(
        builder: (context,productProvider, _){
          return Column(
            children: [
              const CategoryFilterComponent(),
              Expanded(child: _buildWindget(productProvider))
            ],
          );
        },
      ),
    );
  }



  Widget _buildWindget(ProductProvider provider){
    if(provider.isLoading){
      return const Center(child: CircularProgressIndicator());
    }

    return LayoutBuilder(
      builder: (context, constraints){
        int columnCount = 2;
        if(constraints.maxWidth >= 900){
          columnCount = 4;
        } else if (constraints.maxWidth >= 600){
          columnCount =3;
        }

        return GridView.builder(
          padding: .all(12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columnCount,
            childAspectRatio: 0.75,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12
          ),
          itemCount: provider.products.length,
          itemBuilder: (context, index){
            return ProductCardComponent(product: provider.products[index]);
          }
        );
      }
    );
  }
}