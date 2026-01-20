import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});
  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final supabase = Supabase.instance.client;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  bool _loading = false;

  Future<void> _addProduct() async {
    final name = _nameController.text.trim();
    final priceText = _priceController.text.trim();
    final description = _descriptionController.text.trim();
    final imageUrl = _imageUrlController.text.trim();

    if (name.isEmpty || priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Name and Price are needed')));
      return;
    }

    double? price = double.tryParse(priceText);
    if (price == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Invalid price')));
      return;
    }

    setState(() => _loading = true);

    try {
      await supabase.from('products').insert({
        'name': name,
        'price': price,
        'description': description,
        'image_url': imageUrl,
        'author': supabase.auth.currentUser!.id,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Product added')));

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding product: $e')));
    }

    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('ADD PRODUCT', 
          style: TextStyle(fontWeight: FontWeight.w700, 
          letterSpacing: 1.1)
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [

              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blueGrey[50],
                child: Icon(Icons.add_photo_alternate_rounded, 
                  size: 40, 
                  color: Colors.blueGrey[900]
                ),
              ),
              const SizedBox(height: 24),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Product Name',
                    style: TextStyle(fontSize: 14, 
                    fontWeight: FontWeight.w600
                     )
                  ),

                  const SizedBox(height: 8),

                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'e.g. Wireless Headphones',
                        prefixIcon: const Icon(Icons.wrap_text_sharp, 
                        color: Colors.blueGrey, 
                        size: 20
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF1F3F5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), 
                          borderSide: BorderSide.none
                          ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), 
                          borderSide: BorderSide(color: Colors.blueGrey, 
                          width: 1.5
                          )
                         ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text('Price', 
                    style: TextStyle(fontSize: 14, 
                    fontWeight: FontWeight.w600
                    )
                    ),
                    const SizedBox(height: 8),

                    TextField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '0.00',
                        prefixIcon: const Icon(
                          Icons.payments_outlined, 
                          color: Colors.blueGrey, 
                          size: 20),
                        filled: true,
                        fillColor: const Color(0xFFF1F3F5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), 
                          borderSide: BorderSide.none
                          ),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.blueGrey[900]!, width: 1.5)),
                      ),
                    ),
                    const SizedBox(height: 20),                 
                    const Text('Image URL', style: 
                    TextStyle(fontSize: 14, 
                    fontWeight: FontWeight.w600
                    )
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _imageUrlController,
                      decoration: InputDecoration(
                        hintText: 'https://...',
                        prefixIcon: const Icon(Icons.link, 
                        color: Colors.blueGrey, 
                        size: 20),
                        filled: true,
                        fillColor: const Color(0xFFF1F3F5),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
                         borderSide: BorderSide.none
                         ),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), 
                        borderSide: BorderSide(color: Colors.blueGrey[900]!, width: 1.5)
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text('Description', 
                    style: TextStyle(fontSize: 14, 
                    fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _descriptionController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'about this item...',
                        prefixIcon: const Icon(Icons.segment, color: Colors.blueGrey, size: 20),
                        filled: true,
                        fillColor: const Color(0xFFF1F3F5),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.blueGrey[900]!, width: 1.5)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey[900],
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _loading ? null : _addProduct,
                  child: _loading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(color: Colors.white,),
                        )
                      : const Text(
                          'Upload Product',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}