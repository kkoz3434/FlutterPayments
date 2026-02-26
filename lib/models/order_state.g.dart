// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_state.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OrderStateAdapter extends TypeAdapter<OrderState> {
  @override
  final typeId = 1;

  @override
  OrderState read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read()};
    return OrderState(
      orderId: fields[0] == null ? 0 : (fields[0] as num).toInt(),
      productIds: fields[1] == null ? const [] : (fields[1] as List).cast<int>(),
      isPaid: fields[2] == null ? false : fields[2] as bool?,
      paidAmount: fields[3] == null ? 0.0 : (fields[3] as num).toDouble(),
    );
  }

  @override
  void write(BinaryWriter writer, OrderState obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.orderId)
      ..writeByte(1)
      ..write(obj.productIds)
      ..writeByte(2)
      ..write(obj.isPaid)
      ..writeByte(3)
      ..write(obj.paidAmount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderStateAdapter && runtimeType == other.runtimeType && typeId == other.typeId;
}
