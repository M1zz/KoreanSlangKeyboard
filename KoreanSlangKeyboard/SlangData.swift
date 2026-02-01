import Foundation

struct SlangItem: Identifiable, Hashable {
    let id = UUID()
    let english: String
    let korean: String
    let category: SlangCategory
    let description: String
}

enum SlangCategory: String, CaseIterable {
    case emotions = "😊 Emotions"
    case food = "🍜 Food"
    case reactions = "💬 Reactions"
    case internet = "📱 Internet"
    case compliments = "👍 Compliments"
    case insults = "😤 Insults"
    case general = "🌟 General"

    var displayName: String {
        return rawValue
    }
}

// MARK: - Sentence Mode
struct SentenceItem: Identifiable, Hashable {
    let id = UUID()
    let english: String
    let korean: String
    let category: SentenceCategory
}

enum SentenceCategory: String, CaseIterable {
    case greetings = "👋 Greetings"
    case daily = "💭 Daily"
    case questions = "❓ Questions"
    case reactions = "🎉 Reactions"
    case kpop = "🎵 K-pop"
    case emotions = "💗 Feelings"

    var displayName: String {
        return rawValue
    }
}

struct SlangData {
    static let allSlangs: [SlangItem] = [
        // Emotions
        SlangItem(english: "So happy", korean: "개행복", category: .emotions, description: "Extremely happy"),
        SlangItem(english: "So sad", korean: "개슬픔", category: .emotions, description: "Very sad"),
        SlangItem(english: "Annoyed", korean: "빡침", category: .emotions, description: "Feeling irritated"),
        SlangItem(english: "Excited", korean: "설렘", category: .emotions, description: "Feeling excited"),
        SlangItem(english: "Bored", korean: "심심", category: .emotions, description: "Feeling bored"),
        SlangItem(english: "Shocked", korean: "헐", category: .emotions, description: "Expression of shock"),
        SlangItem(english: "OMG", korean: "대박", category: .emotions, description: "Oh my god / Amazing"),
        SlangItem(english: "Tired AF", korean: "존나 피곤", category: .emotions, description: "Extremely tired"),
        SlangItem(english: "So fun", korean: "존잼", category: .emotions, description: "Super fun"),
        SlangItem(english: "No fun", korean: "노잼", category: .emotions, description: "Not fun at all"),
        SlangItem(english: "Awkward", korean: "갑분싸", category: .emotions, description: "Suddenly awkward atmosphere"),
        SlangItem(english: "Mental breakdown", korean: "멘붕", category: .emotions, description: "Mentally broken down"),
        SlangItem(english: "Reality check", korean: "현타", category: .emotions, description: "Hit by reality"),
        SlangItem(english: "So annoying", korean: "킹받네", category: .emotions, description: "King level annoying"),
        SlangItem(english: "Acting cute", korean: "응애", category: .emotions, description: "Baby talk/cute acting"),
        SlangItem(english: "High energy", korean: "텐션업", category: .emotions, description: "Energy level up"),
        SlangItem(english: "Super fun", korean: "꿀잼", category: .emotions, description: "Honey fun"),
        SlangItem(english: "Extremely hate", korean: "극혐", category: .emotions, description: "Extreme disgust"),
        
        // Food
        SlangItem(english: "Delicious", korean: "존맛", category: .food, description: "Super delicious"),
        SlangItem(english: "Yummy", korean: "맛남", category: .food, description: "Tasty"),
        SlangItem(english: "Tastes bad", korean: "맛없", category: .food, description: "Not tasty"),
        SlangItem(english: "Food porn", korean: "먹스타그램", category: .food, description: "Food photos for Instagram"),
        SlangItem(english: "Eating alone", korean: "혼밥", category: .food, description: "Eating alone"),
        SlangItem(english: "Drinking alone", korean: "혼술", category: .food, description: "Drinking alone"),
        SlangItem(english: "Late night snack", korean: "야식", category: .food, description: "Night time food"),
        SlangItem(english: "Chicken & Beer", korean: "치맥", category: .food, description: "Chicken and beer combo"),
        SlangItem(english: "So delicious!", korean: "JMT", category: .food, description: "존맛탱 - Super yummy"),
        SlangItem(english: "Best food ever", korean: "인생맛집", category: .food, description: "Best restaurant of my life"),
        SlangItem(english: "Mukbang", korean: "먹방", category: .food, description: "Eating broadcast"),
        SlangItem(english: "Loud eater", korean: "쩝쩝박사", category: .food, description: "Chewing loudly expert"),
        SlangItem(english: "Iced even in winter", korean: "얼죽아", category: .food, description: "Iced drink lover in winter"),
        
        // Reactions
        SlangItem(english: "LOL", korean: "ㅋㅋㅋ", category: .reactions, description: "Laughing"),
        SlangItem(english: "LMAO", korean: "ㅋㅋㅋㅋㅋㅋ", category: .reactions, description: "Laughing hard"),
        SlangItem(english: "Crying", korean: "ㅠㅠ", category: .reactions, description: "Sad/crying emoticon"),
        SlangItem(english: "What?!", korean: "뭐?!", category: .reactions, description: "Expression of surprise"),
        SlangItem(english: "No way", korean: "에이 설마", category: .reactions, description: "Disbelief"),
        SlangItem(english: "For real?", korean: "레알?", category: .reactions, description: "Really? (from 'real')"),
        SlangItem(english: "True", korean: "ㄹㅇ", category: .reactions, description: "Real/True (abbreviation)"),
        SlangItem(english: "I agree", korean: "인정", category: .reactions, description: "Acknowledged/Agree"),
        SlangItem(english: "Whatever", korean: "알빠노", category: .reactions, description: "Don't care"),
        SlangItem(english: "OK OK", korean: "ㅇㅋ", category: .reactions, description: "OK abbreviation"),
        SlangItem(english: "Ditto", korean: "디토", category: .reactions, description: "Same/I agree"),
        SlangItem(english: "King correct", korean: "킹정", category: .reactions, description: "Totally right"),
        SlangItem(english: "Obviously", korean: "빼박", category: .reactions, description: "For sure/Obviously"),
        SlangItem(english: "Agree", korean: "ㅇㅈ", category: .reactions, description: "Agree (인정)"),
        SlangItem(english: "That's scary", korean: "흠좀무", category: .reactions, description: "Scary when you think about it"),
        SlangItem(english: "That's no no", korean: "댓츠노노", category: .reactions, description: "That's not it"),
        SlangItem(english: "Is this real?", korean: "실화냐", category: .reactions, description: "Is this for real?"),
        SlangItem(english: "Facts", korean: "팩트", category: .reactions, description: "Facts only"),
        SlangItem(english: "No comment", korean: "노코멘트", category: .reactions, description: "No comment"),
        
        // Internet/Social
        SlangItem(english: "TMI", korean: "티엠아이", category: .internet, description: "Too much information"),
        SlangItem(english: "Influencer", korean: "인플루언서", category: .internet, description: "Social media influencer"),
        SlangItem(english: "Trending", korean: "핫함", category: .internet, description: "Something popular/hot"),
        SlangItem(english: "Subscribe", korean: "구독", category: .internet, description: "Subscribe (YouTube)"),
        SlangItem(english: "Like please", korean: "좋아요 눌러줘", category: .internet, description: "Please hit like"),
        SlangItem(english: "DM me", korean: "디엠 줘", category: .internet, description: "Send me a DM"),
        SlangItem(english: "Comment", korean: "댓글", category: .internet, description: "Leave a comment"),
        SlangItem(english: "Viral", korean: "바이럴", category: .internet, description: "Going viral"),
        SlangItem(english: "Reply", korean: "답글", category: .internet, description: "Reply to comment"),
        SlangItem(english: "Share this", korean: "공유해줘", category: .internet, description: "Please share"),
        SlangItem(english: "Moving GIF", korean: "움짤", category: .internet, description: "Animated image"),
        SlangItem(english: "Bad comment", korean: "악플", category: .internet, description: "Hateful comment"),
        SlangItem(english: "Selfie", korean: "셀카", category: .internet, description: "Self camera/selfie"),
        SlangItem(english: "Happy weekend", korean: "주불", category: .internet, description: "Weekend is coming"),
        SlangItem(english: "Stress relief", korean: "스불재", category: .internet, description: "Stress relief"),
        SlangItem(english: "Private account", korean: "사클", category: .internet, description: "Private/secret account"),
        SlangItem(english: "Reverse charting", korean: "역주행", category: .internet, description: "Song becoming popular again"),
        SlangItem(english: "Like comment subscribe", korean: "좋댓구알", category: .internet, description: "Like, comment, subscribe, notifications"),
        
        // Compliments
        SlangItem(english: "So pretty", korean: "존예", category: .compliments, description: "Super pretty"),
        SlangItem(english: "Handsome", korean: "존잘", category: .compliments, description: "Super handsome"),
        SlangItem(english: "Cute", korean: "귀여워", category: .compliments, description: "So cute"),
        SlangItem(english: "Cool", korean: "쩐다", category: .compliments, description: "That's cool/awesome"),
        SlangItem(english: "Impressive", korean: "대단해", category: .compliments, description: "Impressive/Great"),
        SlangItem(english: "Legend", korean: "레전드", category: .compliments, description: "Legendary"),
        SlangItem(english: "Best", korean: "최고", category: .compliments, description: "The best"),
        SlangItem(english: "Perfect", korean: "완벽", category: .compliments, description: "Perfect"),
        SlangItem(english: "Genius", korean: "천재", category: .compliments, description: "Genius"),
        SlangItem(english: "Love it", korean: "좋아좋아", category: .compliments, description: "Love it"),
        SlangItem(english: "God tier", korean: "갓성비", category: .compliments, description: "God-tier value"),
        SlangItem(english: "Visual feast", korean: "비주얼 맛집", category: .compliments, description: "Visually stunning"),
        SlangItem(english: "Face genius", korean: "얼굴천재", category: .compliments, description: "Beautiful face"),
        SlangItem(english: "Real/Genuine", korean: "찐", category: .compliments, description: "Real deal"),
        SlangItem(english: "Hip/Cool", korean: "힙하다", category: .compliments, description: "Hip and trendy"),
        SlangItem(english: "Masterpiece", korean: "띵작", category: .compliments, description: "Great work"),
        SlangItem(english: "Great deal", korean: "혜자", category: .compliments, description: "Generous/good deal"),
        SlangItem(english: "Mind-blowing", korean: "지렸다", category: .compliments, description: "So good it's shocking"),
        
        // Light Insults/Teasing
        SlangItem(english: "Idiot", korean: "바보", category: .insults, description: "Silly/Idiot (light)"),
        SlangItem(english: "Dummy", korean: "멍청이", category: .insults, description: "Dummy"),
        SlangItem(english: "Weirdo", korean: "이상해", category: .insults, description: "Weird person"),
        SlangItem(english: "Cringe", korean: "오글", category: .insults, description: "Cringeworthy"),
        SlangItem(english: "Try hard", korean: "노력충", category: .insults, description: "Someone who tries too hard"),
        SlangItem(english: "Attention seeker", korean: "관종", category: .insults, description: "Attention seeker"),
        SlangItem(english: "Lame", korean: "쪼잔", category: .insults, description: "Being petty/lame"),
        SlangItem(english: "Cheapskate", korean: "짠돌이", category: .insults, description: "Stingy person"),
        SlangItem(english: "So basic", korean: "기본템", category: .insults, description: "Basic/Common"),
        SlangItem(english: "Old school", korean: "꼰대", category: .insults, description: "Old-fashioned person"),
        
        // General Slang
        SlangItem(english: "Let's go!", korean: "가즈아!", category: .general, description: "Let's go! (enthusiastic)"),
        SlangItem(english: "Fighting!", korean: "화이팅!", category: .general, description: "You can do it!"),
        SlangItem(english: "Respect", korean: "리스펙", category: .general, description: "Respect"),
        SlangItem(english: "Chill", korean: "힐링", category: .general, description: "Healing/Relaxing"),
        SlangItem(english: "YOLO", korean: "욜로", category: .general, description: "You only live once"),
        SlangItem(english: "Flex", korean: "플렉스", category: .general, description: "Showing off"),
        SlangItem(english: "Vibe", korean: "바이브", category: .general, description: "Vibe/Atmosphere"),
        SlangItem(english: "Work-life balance", korean: "워라밸", category: .general, description: "Work-life balance"),
        SlangItem(english: "Small but certain happiness", korean: "소확행", category: .general, description: "Small certain happiness"),
        SlangItem(english: "I'm out", korean: "나 간다", category: .general, description: "I'm leaving"),
        SlangItem(english: "BRB", korean: "잠만", category: .general, description: "Wait a moment"),
        SlangItem(english: "Same here", korean: "나도", category: .general, description: "Me too"),
        SlangItem(english: "What's up", korean: "뭐해", category: .general, description: "What are you doing"),
        SlangItem(english: "See ya", korean: "빠이", category: .general, description: "Bye"),
        SlangItem(english: "Thanks", korean: "ㄱㅅ", category: .general, description: "Thanks abbreviation"),
        SlangItem(english: "Sorry", korean: "ㅈㅅ", category: .general, description: "Sorry abbreviation"),
        SlangItem(english: "Congrats", korean: "ㅊㅋ", category: .general, description: "Congrats abbreviation"),
        SlangItem(english: "Good job", korean: "ㄱㅇㄷ", category: .general, description: "Good job abbreviation"),
        SlangItem(english: "No problem", korean: "ㄴㅇㅂ", category: .general, description: "No problem abbreviation"),
        SlangItem(english: "Understood", korean: "ㅇㅇ", category: .general, description: "Yes/OK abbreviation"),
        SlangItem(english: "Popular person", korean: "인싸", category: .general, description: "Social insider"),
        SlangItem(english: "Loner", korean: "아싸", category: .general, description: "Social outsider"),
        SlangItem(english: "Respect taste", korean: "취존", category: .general, description: "Respect personal preferences"),
        SlangItem(english: "Person by person", korean: "사바사", category: .general, description: "Depends on the person"),
        SlangItem(english: "Case by case", korean: "케바케", category: .general, description: "Case by case"),
        SlangItem(english: "Casual but styled", korean: "꾸안꾸", category: .general, description: "Looks casual but styled"),
        SlangItem(english: "Do it well yourself", korean: "알잘딱깔센", category: .general, description: "Figure it out well"),
        SlangItem(english: "National rule", korean: "국룰", category: .general, description: "Unwritten rule everyone follows"),
        SlangItem(english: "Real life", korean: "현생", category: .general, description: "Real life duties"),
        SlangItem(english: "Empty wallet", korean: "텅장", category: .general, description: "Empty bank account"),
        SlangItem(english: "Sudden appearance", korean: "갑툭튀", category: .general, description: "Sudden pop up"),
        SlangItem(english: "Endure", korean: "존버", category: .general, description: "Hold on and endure"),
        SlangItem(english: "Solo karaoke", korean: "혼코노", category: .general, description: "Karaoke alone"),
        SlangItem(english: "Necessary evil", korean: "불소", category: .general, description: "Unfortunate but necessary"),
        SlangItem(english: "Story/Narrative", korean: "서사", category: .general, description: "Background story"),
        SlangItem(english: "Copying someone", korean: "손민수", category: .general, description: "Imitating others"),
        SlangItem(english: "Body technique", korean: "몸테크", category: .general, description: "Body improvement"),
        SlangItem(english: "Film camera vibe", korean: "필카감성", category: .general, description: "Film camera aesthetic"),
        SlangItem(english: "Expert/Old timer", korean: "고인물", category: .general, description: "Stagnant water/Expert"),
        SlangItem(english: "Slipper zone", korean: "슬세권", category: .general, description: "Close enough for slippers"),
        SlangItem(english: "Tomorrow work again", korean: "내또출", category: .general, description: "Work again tomorrow"),
        SlangItem(english: "Aesthetic pursuit", korean: "추구미", category: .general, description: "Pursued aesthetic"),
        SlangItem(english: "Work immersion", korean: "일며든다", category: .general, description: "Deeply into work"),
        SlangItem(english: "On same wavelength", korean: "뉴런공유", category: .general, description: "Sharing neurons/thoughts"),
        SlangItem(english: "Age mileage", korean: "나일리지", category: .general, description: "Age + mileage"),
        SlangItem(english: "Fun story", korean: "잼얘", category: .general, description: "Interesting story"),
        SlangItem(english: "Happy Friday", korean: "불금", category: .general, description: "Burning Friday"),
        SlangItem(english: "Finished workout", korean: "오운완", category: .general, description: "Today's workout done"),
        SlangItem(english: "Fall in love quickly", korean: "금사빠", category: .general, description: "Quick to fall in love"),
    ]
    
    static func slangs(for category: SlangCategory) -> [SlangItem] {
        return allSlangs.filter { $0.category == category }
    }

    static func search(_ query: String) -> [SlangItem] {
        guard !query.isEmpty else { return allSlangs }
        let lowercased = query.lowercased()
        return allSlangs.filter {
            $0.english.lowercased().contains(lowercased) ||
            $0.korean.contains(query) ||
            $0.description.lowercased().contains(lowercased)
        }
    }
}

// MARK: - Sentence Data
struct SentenceData {
    static let allSentences: [SentenceItem] = [
        // Greetings
        SentenceItem(english: "Hi!", korean: "안녕!", category: .greetings),
        SentenceItem(english: "How are you?", korean: "잘 지내?", category: .greetings),
        SentenceItem(english: "Good morning!", korean: "좋은 아침!", category: .greetings),
        SentenceItem(english: "Good night!", korean: "잘 자!", category: .greetings),
        SentenceItem(english: "See you later!", korean: "나중에 봐!", category: .greetings),
        SentenceItem(english: "Long time no see!", korean: "오랜만이야!", category: .greetings),
        SentenceItem(english: "Nice to meet you!", korean: "반가워!", category: .greetings),
        SentenceItem(english: "Thanks!", korean: "고마워!", category: .greetings),
        SentenceItem(english: "You're welcome!", korean: "천만에!", category: .greetings),
        SentenceItem(english: "I'm sorry", korean: "미안해", category: .greetings),

        // Daily Life
        SentenceItem(english: "What are you doing?", korean: "뭐해?", category: .daily),
        SentenceItem(english: "Did you eat?", korean: "밥 먹었어?", category: .daily),
        SentenceItem(english: "I'm at home", korean: "지금 집이야", category: .daily),
        SentenceItem(english: "I'm tired", korean: "나 피곤해", category: .daily),
        SentenceItem(english: "I'm bored", korean: "심심해", category: .daily),
        SentenceItem(english: "I'm hungry", korean: "배고파", category: .daily),
        SentenceItem(english: "I'm busy", korean: "바빠", category: .daily),
        SentenceItem(english: "Just woke up", korean: "방금 일어났어", category: .daily),
        SentenceItem(english: "Going to sleep", korean: "자러 간다", category: .daily),
        SentenceItem(english: "On my way", korean: "가는 중이야", category: .daily),
        SentenceItem(english: "Just arrived", korean: "도착했어", category: .daily),
        SentenceItem(english: "Almost there", korean: "거의 다 왔어", category: .daily),
        SentenceItem(english: "Running late", korean: "늦을 것 같아", category: .daily),
        SentenceItem(english: "Wait a sec", korean: "잠깐만", category: .daily),

        // Questions
        SentenceItem(english: "When do we meet?", korean: "언제 만나?", category: .questions),
        SentenceItem(english: "Where are you?", korean: "어디야?", category: .questions),
        SentenceItem(english: "What do you want to eat?", korean: "뭐 먹을래?", category: .questions),
        SentenceItem(english: "Wanna go together?", korean: "같이 갈래?", category: .questions),
        SentenceItem(english: "Are you free?", korean: "시간 돼?", category: .questions),
        SentenceItem(english: "Is it fun?", korean: "재밌어?", category: .questions),
        SentenceItem(english: "Really?", korean: "진짜?", category: .questions),
        SentenceItem(english: "For real?", korean: "레알?", category: .questions),
        SentenceItem(english: "Why?", korean: "왜?", category: .questions),
        SentenceItem(english: "How much is it?", korean: "얼마야?", category: .questions),
        SentenceItem(english: "Did you see it?", korean: "봤어?", category: .questions),
        SentenceItem(english: "You know right?", korean: "알지?", category: .questions),

        // Reactions
        SentenceItem(english: "OMG really?!", korean: "헐 진짜?", category: .reactions),
        SentenceItem(english: "That's amazing!", korean: "대박이다!", category: .reactions),
        SentenceItem(english: "So funny lol", korean: "너무 웃겨 ㅋㅋㅋ", category: .reactions),
        SentenceItem(english: "I know right!", korean: "그러니까!", category: .reactions),
        SentenceItem(english: "I agree!", korean: "인정!", category: .reactions),
        SentenceItem(english: "No way!", korean: "말도 안 돼!", category: .reactions),
        SentenceItem(english: "That's crazy!", korean: "미쳤다!", category: .reactions),
        SentenceItem(english: "Legendary!", korean: "레전드다!", category: .reactions),
        SentenceItem(english: "So annoying!", korean: "킹받네 진짜!", category: .reactions),
        SentenceItem(english: "This is it!", korean: "이거다!", category: .reactions),
        SentenceItem(english: "That's facts", korean: "팩트", category: .reactions),
        SentenceItem(english: "Obviously", korean: "당연하지", category: .reactions),
        SentenceItem(english: "Sad ㅠㅠ", korean: "슬퍼 ㅠㅠ", category: .reactions),
        SentenceItem(english: "So happy!", korean: "너무 행복해!", category: .reactions),

        // K-pop
        SentenceItem(english: "I love this song", korean: "이 노래 좋아", category: .kpop),
        SentenceItem(english: "The stage was insane", korean: "무대 미쳤다", category: .kpop),
        SentenceItem(english: "Did you watch the MV?", korean: "뮤비 봤어?", category: .kpop),
        SentenceItem(english: "Comeback is amazing", korean: "컴백 대박", category: .kpop),
        SentenceItem(english: "This is a masterpiece", korean: "띵작이다", category: .kpop),
        SentenceItem(english: "On repeat all day", korean: "하루종일 듣는 중", category: .kpop),
        SentenceItem(english: "The vocals are insane", korean: "라이브 미쳤다", category: .kpop),
        SentenceItem(english: "Who's your bias?", korean: "최애가 누구야?", category: .kpop),
        SentenceItem(english: "I'm watching the comeback stage", korean: "컴백 무대 보는 중", category: .kpop),
        SentenceItem(english: "This choreo is sick", korean: "안무 진짜 좋다", category: .kpop),
        SentenceItem(english: "When's the comeback?", korean: "컴백 언제야?", category: .kpop),
        SentenceItem(english: "Did you get tickets?", korean: "티켓팅 했어?", category: .kpop),

        // Feelings/Emotions
        SentenceItem(english: "I miss you", korean: "보고 싶어", category: .emotions),
        SentenceItem(english: "I like you", korean: "좋아해", category: .emotions),
        SentenceItem(english: "I love you", korean: "사랑해", category: .emotions),
        SentenceItem(english: "I'm so excited!", korean: "너무 설렌다!", category: .emotions),
        SentenceItem(english: "I'm nervous", korean: "떨려", category: .emotions),
        SentenceItem(english: "I'm worried", korean: "걱정돼", category: .emotions),
        SentenceItem(english: "I'm touched", korean: "감동이야", category: .emotions),
        SentenceItem(english: "I'm disappointed", korean: "실망이야", category: .emotions),
        SentenceItem(english: "I'm proud of you", korean: "자랑스러워", category: .emotions),
        SentenceItem(english: "Fighting!", korean: "화이팅!", category: .emotions),
        SentenceItem(english: "You can do it!", korean: "할 수 있어!", category: .emotions),
        SentenceItem(english: "Cheer up!", korean: "힘내!", category: .emotions),
    ]

    static func sentences(for category: SentenceCategory) -> [SentenceItem] {
        return allSentences.filter { $0.category == category }
    }
}
