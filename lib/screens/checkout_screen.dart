import 'package:flutter/material.dart';
import '../models/order.dart';
import '../state/store_controller.dart';
import '../theme/app_theme.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _postalController = TextEditingController();

  ShippingMethod _shippingMethod = ShippingMethod.standard;
  String _selectedCard = 'Visa ···· 4242';
  Order? _confirmedOrder;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _postalController.dispose();
    super.dispose();
  }

  void _fillDemoInfo() {
    setState(() {
      _nameController.text = 'Alex Morgan';
      _emailController.text = 'alex.morgan@example.com';
      _streetController.text = '428 Mercer Street, Apt 4B';
      _cityController.text = 'Portland';
      _postalController.text = '97205';
    });
  }

  void _submitOrder(StoreController store) {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final order = store.placeOrder(
      address: ShippingAddress(
        fullName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        street: _streetController.text.trim(),
        city: _cityController.text.trim(),
        postalCode: _postalController.text.trim(),
      ),
      shippingMethod: _shippingMethod,
    );

    setState(() {
      _confirmedOrder = order;
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);

    if (_confirmedOrder != null) {
      final order = _confirmedOrder!;
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text(
            'Order Confirmed',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          actions: [
            IconButton(
              onPressed: () => Navigator.of(context).pop(false),
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Center(
              child: Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  color: Color(0xFFD1FAE5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  size: 42,
                  color: AppColors.success,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'ORDER #${order.id}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
                color: AppColors.success,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Thank you, ${order.address.fullName.split(' ').first}!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'A confirmation receipt was sent to ${order.address.email}. Your essentials are being prepared for dispatch.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: AppColors.inkMuted,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${order.totalItemCount} ${order.totalItemCount == 1 ? 'item' : 'items'}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.inkMuted,
                        ),
                      ),
                      Text(
                        'Total \$${order.total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(height: 1, color: AppColors.border),
                  ),
                  for (final item in order.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${item.quantity} × ${item.product.name} (${item.variantLabel})',
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                          Text(
                            '\$${item.lineTotal.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const Divider(height: 20, color: AppColors.border),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: AppColors.inkMuted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${order.address.street}, ${order.address.city}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.inkMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('View Order History'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Continue Shopping'),
            ),
          ],
        ),
      );
    }

    final standardFee = store.shippingFeeFor(ShippingMethod.standard);
    final selectedFee = store.shippingFeeFor(_shippingMethod);
    final total = store.totalFor(_shippingMethod);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            // Demo helper banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Demo checkout — no real charge is made.',
                      style: TextStyle(fontSize: 12, color: AppColors.inkMuted),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _fillDemoInfo,
                    icon: const Icon(Icons.auto_awesome_rounded, size: 15),
                    label: const Text(
                      'Fill Demo',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Shipping Address Card
            _SectionCard(
              title: 'Shipping Address',
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(labelText: 'Full Name'),
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Enter your full name'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email Address'),
                    validator: (value) {
                      final trimmed = value?.trim() ?? '';
                      if (trimmed.isEmpty || !trimmed.contains('@')) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _streetController,
                    decoration: const InputDecoration(labelText: 'Street Address'),
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Enter your street address'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          controller: _cityController,
                          decoration: const InputDecoration(labelText: 'City'),
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                                  ? 'Enter city'
                                  : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _postalController,
                          decoration:
                              const InputDecoration(labelText: 'Postal Code'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Delivery Method
            _SectionCard(
              title: 'Delivery Speed',
              child: Column(
                children: [
                  _ShippingOptionTile(
                    title: ShippingMethod.standard.label,
                    subtitle: ShippingMethod.standard.eta,
                    priceLabel:
                        standardFee == 0 ? 'Free' : '\$${standardFee.toStringAsFixed(0)}',
                    selected: _shippingMethod == ShippingMethod.standard,
                    onTap: () => setState(
                      () => _shippingMethod = ShippingMethod.standard,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _ShippingOptionTile(
                    title: ShippingMethod.express.label,
                    subtitle: ShippingMethod.express.eta,
                    priceLabel: '\$18',
                    selected: _shippingMethod == ShippingMethod.express,
                    onTap: () => setState(
                      () => _shippingMethod = ShippingMethod.express,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Payment Method (Demo)
            _SectionCard(
              title: 'Payment (Demo)',
              child: InputDecorator(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.credit_card_rounded, size: 20),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCard,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value: 'Visa ···· 4242',
                        child: Text('Visa ···· 4242'),
                      ),
                      DropdownMenuItem(
                        value: 'Mastercard ···· 1881',
                        child: Text('Mastercard ···· 1881'),
                      ),
                      DropdownMenuItem(
                        value: 'Mobile Money (Demo)',
                        child: Text('Mobile Money (Demo)'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedCard = value);
                      }
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Order Summary
            _SectionCard(
              title: 'Order Summary (${store.cartItemCount} items)',
              child: Column(
                children: [
                  _CheckoutSummaryRow(
                    label: 'Subtotal',
                    value: '\$${store.subtotal.toStringAsFixed(2)}',
                  ),
                  if (store.discount > 0) ...[
                    const SizedBox(height: 6),
                    _CheckoutSummaryRow(
                      label: 'Promo (${store.promoCode})',
                      value: '-\$${store.discount.toStringAsFixed(2)}',
                      valueColor: AppColors.success,
                    ),
                  ],
                  const SizedBox(height: 6),
                  _CheckoutSummaryRow(
                    label: 'Shipping',
                    value: selectedFee == 0
                        ? 'Free'
                        : '\$${selectedFee.toStringAsFixed(2)}',
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(height: 1, color: AppColors.border),
                  ),
                  _CheckoutSummaryRow(
                    label: 'Total Due',
                    value: '\$${total.toStringAsFixed(2)}',
                    bold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: () => _submitOrder(store),
              icon: const Icon(Icons.lock_rounded, size: 17),
              label: Text('Place Order · \$${total.toStringAsFixed(2)}'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _ShippingOptionTile extends StatelessWidget {
  const _ShippingOptionTile({
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String priceLabel;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? AppColors.background : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.ink : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              size: 20,
              color: selected ? AppColors.ink : AppColors.inkMuted,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              priceLabel,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutSummaryRow extends StatelessWidget {
  const _CheckoutSummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: bold ? 15 : 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            color: bold ? AppColors.ink : AppColors.inkMuted,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 16 : 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
            color: valueColor ?? AppColors.ink,
          ),
        ),
      ],
    );
  }
}
