import '../models/cc_license.dart';
import '../models/legal_topic.dart';
import '../models/quiz_question.dart';
import '../utilities/constants.dart';

class ContentService {
  const ContentService();

  List<CcLicense> getLicenses() => const [
        CcLicense(
          id: 'cc0',
          code: 'CC0 1.0',
          name: 'Public Domain Dedication',
          tagline: 'No rights reserved — maximum reuse freedom.',
          summary:
              'Waives all copyright and related rights worldwide to the fullest extent allowed by law. Anyone can copy, modify, distribute, and perform the work, even for commercial purposes, without asking permission.',
          elements: ['CC0'],
          allowsCommercial: true,
          allowsDerivatives: true,
          requiresShareAlike: false,
          requiresAttribution: false,
          permissions: [
            'Commercial and non-commercial use',
            'Modify, remix, and build upon the work',
            'Share and redistribute in any medium or format',
          ],
          conditions: [
            'No attribution legally required (though good practice)',
          ],
          limitations: [
            'Does not waive patent or trademark rights',
            'No warranties or liability guarantees are provided',
          ],
          idealFor: [
            'Open datasets and scientific research tables',
            'Icons, templates, and public civic resources',
            'Educational materials meant for frictionless reuse',
          ],
          legalUrl: 'https://creativecommons.org/publicdomain/zero/1.0/',
        ),
        CcLicense(
          id: 'cc-by',
          code: 'CC BY',
          name: 'Attribution 4.0 International',
          tagline: 'Share and adapt freely with credit to the creator.',
          summary:
              'The most accommodating Creative Commons license. Others can distribute, remix, adapt, and build upon your work in any medium or format, even commercially, as long as attribution is given.',
          elements: ['BY'],
          allowsCommercial: true,
          allowsDerivatives: true,
          requiresShareAlike: false,
          requiresAttribution: true,
          permissions: [
            'Share, copy, and redistribute in any format',
            'Remix, transform, and build upon the material',
            'Use for commercial and academic purposes',
          ],
          conditions: [
            'Give appropriate credit (Title, Author, Source, License)',
            'Provide a link to the license and indicate if changes were made',
          ],
          limitations: [
            'May not imply the licensor endorses you or your use',
            'No additional legal or technological restrictions allowed',
          ],
          idealFor: [
            'Open textbooks and academic papers',
            'Public-interest journalism and photography',
            'Creative assets aimed at maximum reach',
          ],
          legalUrl: 'https://creativecommons.org/licenses/by/4.0/',
        ),
        CcLicense(
          id: 'cc-by-sa',
          code: 'CC BY-SA',
          name: 'Attribution-ShareAlike 4.0',
          tagline: 'Free to share and adapt — remixes must use the same license.',
          summary:
              'Allows others to remix, adapt, and build upon your work even for commercial purposes, provided they credit you and license their new creations under identical terms.',
          elements: ['BY', 'SA'],
          allowsCommercial: true,
          allowsDerivatives: true,
          requiresShareAlike: true,
          requiresAttribution: true,
          permissions: [
            'Commercial and non-commercial sharing',
            'Remix, translate, and build derivative works',
          ],
          conditions: [
            'Give appropriate credit and indicate changes',
            'Distribute adaptations under the same CC BY-SA license',
          ],
          limitations: [
            'Cannot re-license derivatives under closed proprietary terms',
            'No implied endorsement by the original author',
          ],
          idealFor: [
            'Community wikis (like Wikipedia)',
            'Collaborative open courseware',
            'Shared civic knowledge bases',
          ],
          legalUrl: 'https://creativecommons.org/licenses/by-sa/4.0/',
        ),
        CcLicense(
          id: 'cc-by-nc',
          code: 'CC BY-NC',
          name: 'Attribution-NonCommercial 4.0',
          tagline: 'Share and remix for non-commercial purposes with credit.',
          summary:
              'Lets others remix, adapt, and build upon your work non-commercially. New works must acknowledge you and be non-commercial, though derivatives do not have to carry the exact same license.',
          elements: ['BY', 'NC'],
          allowsCommercial: false,
          allowsDerivatives: true,
          requiresShareAlike: false,
          requiresAttribution: true,
          permissions: [
            'Share and redistribute for non-commercial purposes',
            'Remix and adapt for educational or personal projects',
          ],
          conditions: [
            'Give appropriate credit and indicate changes',
            'Use only for purposes not primarily intended for commercial advantage',
          ],
          limitations: [
            'No commercial exploitation without separate permission',
            'Incompatible with commercial open-culture platforms',
          ],
          idealFor: [
            'Independent art and music portfolios',
            'Non-profit awareness campaigns',
            'Student study guides',
          ],
          legalUrl: 'https://creativecommons.org/licenses/by-nc/4.0/',
        ),
        CcLicense(
          id: 'cc-by-nc-sa',
          code: 'CC BY-NC-SA',
          name: 'Attribution-NonCommercial-ShareAlike 4.0',
          tagline: 'Non-commercial remixes allowed if shared under the same terms.',
          summary:
              'Allows others to remix, adapt, and build upon your work non-commercially, as long as they credit you and license their new creations under the identical CC BY-NC-SA terms.',
          elements: ['BY', 'NC', 'SA'],
          allowsCommercial: false,
          allowsDerivatives: true,
          requiresShareAlike: true,
          requiresAttribution: true,
          permissions: [
            'Non-commercial sharing and redistribution',
            'Non-commercial remixing and translation',
          ],
          conditions: [
            'Give appropriate credit and note modifications',
            'Non-commercial use only',
            'Share derivatives under CC BY-NC-SA',
          ],
          limitations: [
            'No commercial use',
            'Cannot combine easily with CC BY-SA or commercial works',
          ],
          idealFor: [
            'MIT OpenCourseWare-style lecture notes',
            'Community art collectives',
            'Non-profit educational toolkits',
          ],
          legalUrl: 'https://creativecommons.org/licenses/by-nc-sa/4.0/',
        ),
        CcLicense(
          id: 'cc-by-nd',
          code: 'CC BY-ND',
          name: 'Attribution-NoDerivatives 4.0',
          tagline: 'Free to share verbatim (even commercially), no remixes shared.',
          summary:
              'Allows others to copy and distribute the material in any medium or format in unadapted form only, including for commercial purposes, as long as attribution is given.',
          elements: ['BY', 'ND'],
          allowsCommercial: true,
          allowsDerivatives: false,
          requiresShareAlike: false,
          requiresAttribution: true,
          permissions: [
            'Share and redistribute verbatim copies',
            'Commercial and non-commercial redistribution',
          ],
          conditions: [
            'Give appropriate attribution',
            'Do not distribute modified or adapted versions',
          ],
          limitations: [
            'No public distribution of translations, edits, or remixes',
            'Limits accessibility adaptations like format transformations',
          ],
          idealFor: [
            'Policy papers and legal opinions',
            'Editorial essays where wording must remain intact',
            'Official infographics and brand reports',
          ],
          legalUrl: 'https://creativecommons.org/licenses/by-nd/4.0/',
        ),
        CcLicense(
          id: 'cc-by-nc-nd',
          code: 'CC BY-NC-ND',
          name: 'Attribution-NonCommercial-NoDerivatives 4.0',
          tagline: 'Most restrictive CC license — view and share verbatim only.',
          summary:
              'Only allows others to download your works and share them verbatim for non-commercial purposes as long as they credit you. They cannot change the work in any way or use it commercially.',
          elements: ['BY', 'NC', 'ND'],
          allowsCommercial: false,
          allowsDerivatives: false,
          requiresShareAlike: false,
          requiresAttribution: true,
          permissions: [
            'Download and share unmodified copies non-commercially',
          ],
          conditions: [
            'Give appropriate attribution',
            'Non-commercial use only',
            'No distribution of derivative works',
          ],
          limitations: [
            'No commercial use',
            'No sharing of remixes, translations, or adaptations',
          ],
          idealFor: [
            'Published photography showcases',
            'Signed essays and personal memoirs',
            'Free-to-read reports with strict integrity rules',
          ],
          legalUrl: 'https://creativecommons.org/licenses/by-nc-nd/4.0/',
        ),
      ];

  List<LegalTopic> getTopics() => const [
        LegalTopic(
          id: 'copyright-basics',
          title: 'Copyright Fundamentals',
          subtitle: 'Automatic protection, exclusive rights, and what copyright does not cover.',
          category: AppConstants.categoryCopyright,
          readMinutes: 4,
          difficulty: 'Beginner',
          overview:
              'Copyright automatically protects original creative works the moment they are fixed in a tangible form — such as writing code, sketching an illustration, or recording audio.',
          sections: [
            TopicSection(
              heading: 'What Copyright Protects',
              body:
                  'Copyright covers original expressions including literature, software source code, music, photographs, films, and architectural designs. Registration is not required for protection in Berne Convention countries.',
            ),
            TopicSection(
              heading: 'Ideas vs. Expression',
              body:
                  'Copyright protects the specific expression of an idea, never the underlying idea, fact, formula, or procedure itself. Two authors can independently write textbooks explaining the same law without infringing each other.',
            ),
            TopicSection(
              heading: 'Exclusive Rights',
              body:
                  'Creators hold exclusive rights to reproduce, distribute, publicly display, perform, and create derivative works. Licensing is how creators grant specific permissions without giving up ownership.',
            ),
          ],
          keyTakeaways: [
            'Copyright exists automatically upon creation in tangible form.',
            'Facts, ideas, titles, and short phrases are generally not copyrightable.',
            'A license grants permission; it does not transfer copyright ownership.',
          ],
          scenario:
              'A student posts an original infographic on Instagram without a © symbol. A blog reposts it without permission. Even without the © mark, the infographic is still protected by copyright.',
          mythVsFact: MythVsFact(
            myth: 'If a photo online has no copyright symbol or watermark, it is free to use.',
            fact: 'Copyright is automatic. Unless a work is explicitly in the public domain or openly licensed (like Creative Commons), you need permission or a legal exception.',
          ),
        ),
        LegalTopic(
          id: 'cc-anatomy',
          title: 'Anatomy of Creative Commons Licenses',
          subtitle: 'Understand the 4 building blocks (BY, SA, NC, ND) and the 3-layer design.',
          category: AppConstants.categoryCreativeCommons,
          readMinutes: 5,
          difficulty: 'Beginner',
          overview:
              'Creative Commons (CC) licenses work on top of copyright — they shift the default from "All Rights Reserved" to "Some Rights Reserved" using four modular conditions.',
          sections: [
            TopicSection(
              heading: 'The Three-Layer Design',
              body:
                  'Every CC license has three layers: the Legal Code (lawyer-readable), the Commons Deed (human-readable summary), and Machine-Readable metadata so search engines can filter openly licensed works.',
            ),
            TopicSection(
              heading: 'The Four License Elements',
              body:
                  'BY (Attribution) requires crediting the creator. SA (ShareAlike) requires adaptations to carry the same license. NC (NonCommercial) restricts commercial exploitation. ND (NoDerivatives) prohibits sharing modified versions.',
            ),
            TopicSection(
              heading: 'Irrevocability',
              body:
                  'Once you publish a work under a CC license, anyone who received it under those terms can continue relying on the license even if you later stop distributing the work.',
            ),
          ],
          keyTakeaways: [
            'All 6 core CC licenses require attribution (BY).',
            'CC0 is a public domain dedication tool, not a traditional license.',
            'CC licenses cannot be retroactively revoked for existing users.',
          ],
          scenario:
              'An educator releases a slide deck under CC BY-SA 4.0. A university translates it into Tamil and publishes it online. Because of SA, the Tamil version must also be licensed under CC BY-SA 4.0.',
          mythVsFact: MythVsFact(
            myth: 'Using a Creative Commons license means giving up your copyright.',
            fact: 'Creators retain full copyright. A CC license simply pre-authorizes specific public uses under clear conditions.',
          ),
        ),
        LegalTopic(
          id: 'tasl-attribution',
          title: 'Proper Attribution with TASL',
          subtitle: 'Master the Title, Author, Source, License framework for legal credit.',
          category: AppConstants.categoryCreativeCommons,
          readMinutes: 3,
          difficulty: 'Beginner',
          overview:
              'Giving proper credit is the single most common requirement in open licensing. The TASL method ensures your attribution is legally compliant and respectful to creators.',
          sections: [
            TopicSection(
              heading: 'T — Title & A — Author',
              body:
                  'Include the title of the work (if supplied) and the creator’s name or pseudonym. When possible, link the author’s name to their profile page.',
            ),
            TopicSection(
              heading: 'S — Source & L — License',
              body:
                  'Link to where you found the original work and clearly state the exact CC license version (e.g., CC BY 4.0) with a link to the official license deed.',
            ),
            TopicSection(
              heading: 'Noting Modifications',
              body:
                  'Under CC 4.0, if you cropped an image, translated text, or remixed audio, you must indicate that changes were made — without suggesting the original author endorses your edit.',
            ),
          ],
          keyTakeaways: [
            'TASL stands for Title, Author, Source, and License.',
            'Always mention if you modified or adapted the original work.',
            'Never imply endorsement by the original licensor.',
          ],
          scenario:
              'You crop a CC BY 4.0 photograph for a college poster. Writing only "Photo from Google" violates the license. Using TASL with "(cropped from original)" satisfies CC BY 4.0.',
          mythVsFact: MythVsFact(
            myth: 'Writing "Credit to the original owner" counts as valid attribution.',
            fact: 'Generic disclaimers do not satisfy CC attribution rules. You must name the creator, source, and exact license.',
          ),
        ),
        LegalTopic(
          id: 'fair-use-dealing',
          title: 'Fair Use & Fair Dealing',
          subtitle: 'When limited copyrighted material can be used without permission.',
          category: AppConstants.categoryCopyright,
          readMinutes: 5,
          difficulty: 'Intermediate',
          overview:
              'Copyright laws include exceptions — called Fair Use (e.g., United States) or Fair Dealing (e.g., India, UK, Canada) — to protect education, criticism, news reporting, and research.',
          sections: [
            TopicSection(
              heading: 'The Four Fair Use Factors',
              body:
                  'Courts weigh: (1) purpose and character of use (transformative/educational vs. commercial), (2) nature of the copyrighted work, (3) amount and substantiality used, and (4) effect on the potential market.',
            ),
            TopicSection(
              heading: 'Fair Dealing in Commonwealth Jurisdictions',
              body:
                  'Fair Dealing applies to specific enumerated purposes such as private study, research, criticism, review, and reporting current events. Context and proportionality still matter.',
            ),
            TopicSection(
              heading: 'Why Open Licenses Still Matter',
              body:
                  'Fair use is a legal defense decided case-by-case, not a guaranteed shield. Relying on CC-licensed or public domain works removes legal ambiguity for global publishing.',
            ),
          ],
          keyTakeaways: [
            'Fair use / fair dealing depends on purpose, amount used, and market impact.',
            'Educational use alone does not automatically excuse copying an entire textbook.',
            'Creative Commons licenses complement — and never restrict — fair use rights.',
          ],
          scenario:
              'A film critic quotes 15 seconds of a movie trailer to analyze its editing style in a YouTube review. Because it is transformative commentary using a small excerpt, it strongly favors fair use.',
          mythVsFact: MythVsFact(
            myth: 'Using less than 10 seconds of a song or 10% of a book is automatically legal.',
            fact: 'There is no universal "10-second" or "10%" rule. Courts look at qualitative significance and market harm, not just duration.',
          ),
        ),
        LegalTopic(
          id: 'open-source-vs-cc',
          title: 'Open Source vs. Creative Commons',
          subtitle: 'Why software uses MIT/GPL/Apache while media & docs use CC licenses.',
          category: AppConstants.categoryOpenSource,
          readMinutes: 4,
          difficulty: 'Intermediate',
          overview:
              'Creative Commons recommends using dedicated open-source software licenses (like MIT, Apache 2.0, or GNU GPL) for code, while reserving CC licenses for documentation, art, and datasets.',
          sections: [
            TopicSection(
              heading: 'Why Not CC for Software?',
              body:
                  'Software raises specialized issues such as source vs. binary distribution, patent grants, and dependency linking. Open-source licenses address these explicitly; CC licenses do not include patent grants.',
            ),
            TopicSection(
              heading: 'Dual-Licensing a Project',
              body:
                  'Modern projects often use MIT or Apache 2.0 for source code in `src/`, and CC BY 4.0 for documentation, UI illustrations, and tutorials in `docs/`.',
            ),
            TopicSection(
              heading: 'Compatibility Note',
              body:
                  'CC BY-SA 4.0 has one-way compatibility with GNU GPLv3, allowing certain shared cultural and software documentation ecosystems to interoperate cleanly.',
            ),
          ],
          keyTakeaways: [
            'Use MIT, Apache 2.0, or GPL for software source code.',
            'Use CC licenses for documentation, images, videos, and educational content.',
            'CC0 can be used for small code snippets or public datasets when no patent issues exist.',
          ],
          scenario:
              'A Flutter developer builds an open educational app. They license the Dart code under MIT and the lesson illustrations under CC BY 4.0, clearly noting both in the README.',
          mythVsFact: MythVsFact(
            myth: 'Open-source software and Creative Commons licenses are interchangeable.',
            fact: 'Software licenses handle source code distribution and patents; CC licenses are designed for creative works, media, and open knowledge.',
          ),
        ),
        LegalTopic(
          id: 'digital-rights-ai',
          title: 'Digital Rights, Public Domain & AI Era',
          subtitle: 'Navigating public domain works, attribution ethics, and AI-assisted creation.',
          category: AppConstants.categoryDigitalRights,
          readMinutes: 5,
          difficulty: 'Advanced',
          overview:
              'As digital publishing and generative AI evolve, understanding human authorship, public domain boundaries, and transparent licensing protects both creators and communities.',
          sections: [
            TopicSection(
              heading: 'Entering the Public Domain',
              body:
                  'Works enter the public domain when copyright expires (typically life of the author plus 50–70 years depending on jurisdiction), when dedicated via CC0, or when ineligible for copyright (such as certain government works).',
            ),
            TopicSection(
              heading: 'Human Authorship & AI Outputs',
              body:
                  'In many jurisdictions, purely machine-generated outputs without meaningful human creative control may not qualify for copyright protection, though human-arranged compilations and edits can.',
            ),
            TopicSection(
              heading: 'Responsible Open Sharing',
              body:
                  'Respect privacy, personality rights, and cultural heritage norms even when a work is legally in the public domain or openly licensed.',
            ),
          ],
          keyTakeaways: [
            'Public domain works can be reused freely worldwide, subject to local expiration rules.',
            'Copyright generally centers on human creative authorship.',
            'Legal permission is the floor; ethical attribution and transparency build trust.',
          ],
          scenario:
              'A museum digitizes 19th-century paintings whose copyrights expired long ago. Faithful 2D scans of public domain artworks remain in the public domain for anyone to learn from and share.',
          mythVsFact: MythVsFact(
            myth: 'Scanning an old public domain painting creates a brand-new copyright over the painting.',
            fact: 'In most jurisdictions, faithful mechanical reproductions of 2D public domain works lack new originality and remain in the public domain.',
          ),
        ),
      ];

  List<QuizQuestion> getQuizQuestions() => const [
        QuizQuestion(
          id: 'q1',
          category: AppConstants.categoryCreativeCommons,
          question: 'Which Creative Commons element requires derivative works to be shared under the exact same license?',
          options: ['BY (Attribution)', 'SA (ShareAlike)', 'NC (NonCommercial)', 'ND (NoDerivatives)'],
          correctIndex: 1,
          explanation:
              'SA (ShareAlike) is a copyleft-style condition requiring any adapted or remixed work to be distributed under the identical license terms.',
        ),
        QuizQuestion(
          id: 'q2',
          category: AppConstants.categoryCreativeCommons,
          question: 'What does the acronym TASL stand for in Creative Commons attribution?',
          options: [
            'Terms, Access, Share, Legal',
            'Title, Author, Source, License',
            'Type, Agreement, Sign, Link',
            'Trademark, Author, Scope, Law',
          ],
          correctIndex: 1,
          explanation:
              'TASL stands for Title, Author, Source, and License — the gold-standard checklist for proper Creative Commons attribution.',
        ),
        QuizQuestion(
          id: 'q3',
          category: AppConstants.categoryCopyright,
          question: 'When does copyright protection begin for an original essay or photograph?',
          options: [
            'Only after paying a government registration fee',
            'Only when a © symbol is printed on it',
            'Automatically the moment it is fixed in a tangible form',
            'Only after it is published commercially',
          ],
          correctIndex: 2,
          explanation:
              'Under the Berne Convention, copyright is automatic the instant an original work is fixed in a tangible medium, with no registration or © symbol required.',
        ),
        QuizQuestion(
          id: 'q4',
          category: AppConstants.categoryCreativeCommons,
          question: 'Which license allows commercial reuse and remixing, requiring only attribution?',
          options: ['CC BY-NC', 'CC BY-ND', 'CC BY', 'CC BY-NC-ND'],
          correctIndex: 2,
          explanation:
              'CC BY (Attribution) is the most permissive standard CC license, allowing commercial use and adaptations as long as credit is given.',
        ),
        QuizQuestion(
          id: 'q5',
          category: AppConstants.categoryCreativeCommons,
          question: 'You want to translate a CC BY-ND 4.0 article into Spanish and publish it online. Is this permitted by the license?',
          options: [
            'Yes, translations are not derivative works',
            'No, ND (NoDerivatives) prohibits sharing adaptations such as translations',
            'Yes, as long as it is non-commercial',
            'Yes, if you use ShareAlike',
          ],
          correctIndex: 1,
          explanation:
              'A translation is a derivative work. Under a NoDerivatives (ND) license, you may not distribute adapted versions without separate permission from the author.',
        ),
        QuizQuestion(
          id: 'q6',
          category: AppConstants.categoryOpenSource,
          question: 'Why does Creative Commons advise against using CC licenses for software source code?',
          options: [
            'CC licenses expire after 5 years',
            'CC licenses do not address source/binary distribution or patent grants',
            'Software cannot be copyrighted',
            'CC licenses forbid commercial apps',
          ],
          correctIndex: 1,
          explanation:
              'Dedicated open-source licenses like MIT, Apache 2.0, and GPL specifically cover source code distribution, linking, and patent rights.',
        ),
        QuizQuestion(
          id: 'q7',
          category: AppConstants.categoryCreativeCommons,
          question: 'What is the key difference between CC0 and CC BY?',
          options: [
            'CC0 prohibits commercial use',
            'CC0 waives copyright to the public domain without legally requiring attribution',
            'CC0 only applies to music',
            'CC BY does not allow derivatives',
          ],
          correctIndex: 1,
          explanation:
              'CC0 is a Public Domain Dedication waiving copyright worldwide, whereas CC BY retains copyright and legally requires attribution.',
        ),
        QuizQuestion(
          id: 'q8',
          category: AppConstants.categoryCopyright,
          question: 'Which of the following is NOT protected by copyright?',
          options: [
            'An original mobile app codebase',
            'A factual list of historical dates and mathematical formulas',
            'An original podcast episode',
            'An architectural blueprint',
          ],
          correctIndex: 1,
          explanation:
              'Copyright protects original creative expression, not raw facts, discoveries, ideas, or mathematical formulas.',
        ),
        QuizQuestion(
          id: 'q9',
          category: AppConstants.categoryDigitalRights,
          question: 'Can a creator revoke a CC BY 4.0 license for people who already lawfully downloaded and used the work?',
          options: [
            'Yes, at any time with 30 days notice',
            'No, Creative Commons licenses are irrevocable once granted',
            'Yes, if the user earns revenue',
            'Only if the work is deleted from the internet',
          ],
          correctIndex: 1,
          explanation:
              'CC licenses are irrevocable. A creator can stop distributing the work under CC in the future, but existing recipients may continue using it under the license terms.',
        ),
        QuizQuestion(
          id: 'q10',
          category: AppConstants.categoryCopyright,
          question: 'If you modify a CC BY 4.0 photograph by cropping and recoloring it, what must you do?',
          options: [
            'Remove the original creator’s name',
            'Provide TASL attribution and clearly indicate that changes were made',
            'Switch the photo to CC0',
            'Ask the creator for a written notarized contract',
          ],
          correctIndex: 1,
          explanation:
              'CC 4.0 licenses require giving credit to the original creator, linking the license, and noting that modifications were made without implying endorsement.',
        ),
      ];
}
