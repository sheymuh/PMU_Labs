import 'package:pmu_labs/data/dtos/characters_dto.dart';
import 'package:pmu_labs/domain/models/home.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';


const _imagePlaceholder = 'https://i.pinimg.com/736x/03/b4/5a/03b45a315dac5b5bb6ba80b2ec47c06e.jpg';

extension CharactersDtoToModel on CharactersDto {
  HomeData toDomain() => HomeData(
    data: data?.map((e) => e.toDomain()).toList(),
    nextPage: meta?.pagination?.next,
  );
}

extension CharacterDataDtoToModel on CharacterDataDto {
  CardData toDomain() => CardData(
      attributes?.name ?? 'UKNOWN',
      imageUrl: attributes?.image ?? _imagePlaceholder,
      descriptionText: '${attributes?.born} - ${attributes?.died}',
  );

  String _makeDescriptionText(String? born, String? died) {
    return born != null && died != null
        ? '$born - $died'
        : born != null
          ? 'born: $born'
          : died != null
            ? 'died: $died'
            : '';
  }
}