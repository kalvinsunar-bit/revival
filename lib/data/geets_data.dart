class Geet {
  final String title;
  final String titleUrdu;
  final String artist;
  final String artistUrdu;
  final String youtubeUrl;
  final String thumbnailUrl;
  final String duration;
  final String views;
  final List<String> tags;

  const Geet({
    required this.title,
    required this.titleUrdu,
    required this.artist,
    required this.artistUrdu,
    required this.youtubeUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.views,
    required this.tags,
  });
}

class GeetArtist {
  final String name;
  final String nameUrdu;
  final String bio;
  final String imageUrl;
  final String channelUrl;
  final List<Geet> geets;

  const GeetArtist({
    required this.name,
    required this.nameUrdu,
    required this.bio,
    required this.imageUrl,
    required this.channelUrl,
    required this.geets,
  });
}

class GeetsData {
  static final List<GeetArtist> artists = [
    GeetArtist(
      name: 'Arsalan John',
      nameUrdu: 'ارسلان جان',
      bio: 'One of Pakistan\'s most beloved Urdu Christian worship leaders, known for heartfelt geets and praise songs.',
      imageUrl: 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400',
      channelUrl: 'https://www.youtube.com/results?search_query=arsalan+john+christian+geet',
      geets: [
        Geet(
          title: 'Mera Khuda Bara Hai',
          titleUrdu: 'میرا خدا بڑا ہے',
          artist: 'Arsalan John',
          artistUrdu: 'ارسلان جان',
          youtubeUrl: 'https://www.youtube.com/results?search_query=arsalan+john+mera+khuda+bara+hai',
          thumbnailUrl: 'https://images.unsplash.com/photo-1510519133418-6936ad252415?w=400',
          duration: '5:24',
          views: '2.1M',
          tags: ['Praise', 'Worship'],
        ),
        Geet(
          title: 'Tu Hi Meri Ummeed',
          titleUrdu: 'تُو ہی میری اُمید',
          artist: 'Arsalan John',
          artistUrdu: 'ارسلان جان',
          youtubeUrl: 'https://www.youtube.com/results?search_query=arsalan+john+tu+hi+meri+ummeed',
          thumbnailUrl: 'https://images.unsplash.com/photo-1507692049790-de58290a4334?w=400',
          duration: '6:10',
          views: '1.4M',
          tags: ['Hope', 'Worship'],
        ),
        Geet(
          title: 'Yeshu Mera Rakhwala',
          titleUrdu: 'یسوع میرا رکھوالا',
          artist: 'Arsalan John',
          artistUrdu: 'ارسلان جان',
          youtubeUrl: 'https://www.youtube.com/results?search_query=arsalan+john+yeshu+mera+rakhwala',
          thumbnailUrl: 'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=400',
          duration: '4:52',
          views: '980K',
          tags: ['Praise', 'Jesus'],
        ),
        Geet(
          title: 'Teri Shaan Hai Buland',
          titleUrdu: 'تیری شان ہے بلند',
          artist: 'Arsalan John',
          artistUrdu: 'ارسلان جان',
          youtubeUrl: 'https://www.youtube.com/results?search_query=arsalan+john+teri+shaan+hai+buland',
          thumbnailUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400',
          duration: '5:38',
          views: '1.7M',
          tags: ['Praise', 'Glory'],
        ),
      ],
    ),
    GeetArtist(
      name: 'Daim Gill',
      nameUrdu: 'دائم گل',
      bio: 'A gifted Pakistani Christian singer whose powerful voice has brought thousands into worship across the nation.',
      imageUrl: 'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=400',
      channelUrl: 'https://www.youtube.com/results?search_query=daim+gill+christian+geet',
      geets: [
        Geet(
          title: 'Khuda Ki Rahmat',
          titleUrdu: 'خدا کی رحمت',
          artist: 'Daim Gill',
          artistUrdu: 'دائم گل',
          youtubeUrl: 'https://www.youtube.com/results?search_query=daim+gill+khuda+ki+rahmat',
          thumbnailUrl: 'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?w=400',
          duration: '6:45',
          views: '3.2M',
          tags: ['Grace', 'Worship'],
        ),
        Geet(
          title: 'Hai Mera Yeshu Zinda',
          titleUrdu: 'ہے میرا یسوع زندہ',
          artist: 'Daim Gill',
          artistUrdu: 'دائم گل',
          youtubeUrl: 'https://www.youtube.com/results?search_query=daim+gill+hai+mera+yeshu+zinda',
          thumbnailUrl: 'https://images.unsplash.com/photo-1492176273113-2d51f47b23b0?w=400',
          duration: '5:19',
          views: '2.5M',
          tags: ['Resurrection', 'Jesus'],
        ),
        Geet(
          title: 'Aaja Mere Pass',
          titleUrdu: 'آجا میرے پاس',
          artist: 'Daim Gill',
          artistUrdu: 'دائم گل',
          youtubeUrl: 'https://www.youtube.com/results?search_query=daim+gill+aaja+mere+pass',
          thumbnailUrl: 'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=400',
          duration: '4:33',
          views: '1.8M',
          tags: ['Invitation', 'Worship'],
        ),
        Geet(
          title: 'Shan-e-Masih',
          titleUrdu: 'شانِ مسیح',
          artist: 'Daim Gill',
          artistUrdu: 'دائم گل',
          youtubeUrl: 'https://www.youtube.com/results?search_query=daim+gill+shan+e+masih',
          thumbnailUrl: 'https://images.unsplash.com/photo-1508558936510-0af1e3cccbab?w=400',
          duration: '7:02',
          views: '4.1M',
          tags: ['Glory', 'Praise'],
        ),
      ],
    ),
    GeetArtist(
      name: 'Tahmina Tariq',
      nameUrdu: 'تہمینہ طارق',
      bio: 'A celebrated Urdu Christian worship singer known for her soulful voice and deeply moving praise songs.',
      imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
      channelUrl: 'https://www.youtube.com/results?search_query=tahmina+tariq+christian+geet',
      geets: [
        Geet(
          title: 'Teri Meherbani',
          titleUrdu: 'تیری مہربانی',
          artist: 'Tahmina Tariq',
          artistUrdu: 'تہمینہ طارق',
          youtubeUrl: 'https://www.youtube.com/results?search_query=tahmina+tariq+teri+meherbani',
          thumbnailUrl: 'https://images.unsplash.com/photo-1609220136736-443140cffec6?w=400',
          duration: '5:08',
          views: '1.1M',
          tags: ['Grace', 'Worship'],
        ),
        Geet(
          title: 'Meri Rooh Pukare',
          titleUrdu: 'میری روح پکارے',
          artist: 'Tahmina Tariq',
          artistUrdu: 'تہمینہ طارق',
          youtubeUrl: 'https://www.youtube.com/results?search_query=tahmina+tariq+meri+rooh+pukare',
          thumbnailUrl: 'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=400',
          duration: '6:21',
          views: '850K',
          tags: ['Prayer', 'Spirit'],
        ),
        Geet(
          title: 'Haleluya Gao',
          titleUrdu: 'ہلیلویاہ گاؤ',
          artist: 'Tahmina Tariq',
          artistUrdu: 'تہمینہ طارق',
          youtubeUrl: 'https://www.youtube.com/results?search_query=tahmina+tariq+hallelujah+gao',
          thumbnailUrl: 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400',
          duration: '4:47',
          views: '1.3M',
          tags: ['Hallelujah', 'Praise'],
        ),
        Geet(
          title: 'Khuda Tujhe Pyar Karta Hai',
          titleUrdu: 'خدا تجھے پیار کرتا ہے',
          artist: 'Tahmina Tariq',
          artistUrdu: 'تہمینہ طارق',
          youtubeUrl: 'https://www.youtube.com/results?search_query=tahmina+tariq+khuda+tujhe+pyar+karta+hai',
          thumbnailUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
          duration: '5:55',
          views: '2.0M',
          tags: ['Love', 'Gospel'],
        ),
      ],
    ),
  ];

  static List<Geet> get allGeets =>
      artists.expand((a) => a.geets).toList();

  static List<Geet> getGeetsByTag(String tag) =>
      allGeets.where((g) => g.tags.contains(tag)).toList();
}
