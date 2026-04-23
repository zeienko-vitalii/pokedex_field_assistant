final class PokemonListItem {
  const PokemonListItem({
    required this.id,
    required this.name,
    required this.url,
    required this.spriteUrl,
    required this.primaryType,
  });

  final int id;
  final String name;
  final String url;
  final String? spriteUrl;
  final String primaryType;
}
