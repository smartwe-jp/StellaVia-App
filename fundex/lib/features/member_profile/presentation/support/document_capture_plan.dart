enum DocumentSide { front, oblique, back }

List<DocumentSide> documentSides(String? documentType) =>
    documentType == 'my_number'
    ? const [DocumentSide.front, DocumentSide.oblique]
    : DocumentSide.values;

/// A replacement never counts for a different document type. On resume, keep
/// the uploaded sides and start at the first missing one.
DocumentSide? nextDocumentSide(
  List<DocumentSide> sides,
  Map<DocumentSide, String> photos,
) {
  for (final side in sides) {
    if (!photos.containsKey(side)) return side;
  }
  return null;
}
