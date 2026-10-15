import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';

Map<String, dynamic> bowlnroll = {
  "label": "Catalogue par defaut",
  "menus": null,
  "createdBy": "super",
  "createdAt": "2024-10-21",
  "categories": {
    "cuisine": {
      "nam": "CUISINE",
      "sub": {
        "salades": 0,
        "plats": 1,
        "pates": 2,
        "tapas": 3,
        "pizza": 4,
        "fastfood": 5,
      },
      "pos": {
        "img":
            "https://t3.ftcdn.net/jpg/05/72/03/52/360_F_572035221_EI00SR8vWYzN077WBFm3PGHC1T3tYSSF.jpg",
      }
    },
    "comptoire": {
      "nam": "COMPTOIRE",
      "sub": {
        "desserts": 0,
        "glaces": 1,
        "cafes": 2,
        "nespresso": 3,
        "cocktails": 4,
        "soft-drinks": 5,
        "hot-drinks": 6,
      },
      "pos": {
        "img":
            "https://t3.ftcdn.net/jpg/02/05/87/60/360_F_205876015_hYYs7ugqoU8QAobSS3TbnGQ92qyS5gEc.jpg",
      }
    },
    "promos": {
      "nam": "PROMOS",
      "sub": {
        "holiday-02-23": 0,
        "ramadan-23": 1,
        "happy-monday": 2,
        "ladies-thursday": 3,
      },
      "pos": {
        "img":
            "https://www.fire.qld.gov.au/sites/default/files/2021-05/Fire%20outdoors%20resized.png",
      }
    },
    "holiday-02-23": {
      "nam": "Holiday Promo",
      "itm": {
        "pack-holiday": 0,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
      }
    },
    "ramadan-23": {
      "nam": "Menu Ramadan",
      "itm": {
        "ram-pack": 0,
        "ram-turc": 1,
        "ram-bouza": 2,
        "ram-creme": 3,
        "ram-jwejem": 4,
        "ram-chicha": 5,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
      }
    },
    "happy-monday": {
      "nam": "Happy Monday !",
      "itm": {
        "monday-promo": 0,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
      }
    },
    "ladies-thursday": {
      "nam": "Special Ladies",
      "itm": {"thursday-ladies": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
      }
    },
    "salades": {
      "nam": "Salades",
      "itm": {
        "sld-caprese": 0,
        "sld-cesar": 1,
        "sld-burrata": 2,
        "sld-rosbeef": 3,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_salads.webp?alt=media&token=685e3c13-ee9c-46d7-93c8-d2feeaf9dddf",
      }
    },
    "plats": {
      "nam": "Plats",
      "itm": {
        "plat-escalope-chev": 0,
        "plat-escalope-ricotta": 1,
        "plat-escalope-grille": 2,
        "plat-escalope-champ": 3,
        "plat-escalope-pané": 4,
        "plat-cordon-bleu": 5,
        "plat-filet-champ": 6,
        "plat-mille-feuille-veau": 7,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_plats.webp?alt=media&token=f8a4ef4c-1e22-47d7-b18a-da256b2967ee",
      }
    },
    "pates": {
      "nam": "Pates",
      "itm": {
        "pates-bianca": 0,
        "pates-gambretti": 1,
        "pates-cheese": 2,
        "pates-putanesca": 3,
        "pates-bolognese": 4,
        "pates-fruits-mer": 5,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_pastas.webp?alt=media&token=e8499465-1efe-4964-b040-df0b501521f2",
      }
    },
    "tapas": {
      "nam": "Tapas",
      "itm": {
        "tps-frites": 0,
        "tps-potatoes-tartare": 1,
        "tps-crispy-tender": 2,
        "tps-wings": 3,
        "tps-bacon": 4,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
      }
    },
    "pizza": {
      "nam": "Pizzas",
      "itm": {
        "pzz-mini": 0,
        "pzz-margherita": 1,
        "pzz-regina": 2,
        "pzz-vegetariana": 3,
        "pzz-spinacia": 4,
        "pzz-tonno": 5,
        "pzz-funghi": 6,
        "pzz-indian": 7,
        "pzz-pepperoni": 8,
        "pzz-cheese": 9,
        "pzz-tunisienne": 10,
        "pzz-trois-jambons": 11,
        "pzz-burrata": 12,
        "pzz-fruits-mer": 13,
        "pzz-bowl": 14,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_pizzas.webp?alt=media&token=ec0832ed-86c4-4eaf-88d8-9de3432cee2c",
      }
    },
    "fastfood": {
      "nam": "Fast Food",
      "itm": {
        "menu-enfant": 0,
        "tacos": 1,
        "omelette": 2,
        "burger": 3,
        "sandwich": 4,
        "panini": 5,
        "crepe-salee": 6,
        "gaufre-salee": 7,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_fastfood.webp?alt=media&token=7844cc7c-1d99-42d8-9a1c-350b9aca0c2e",
      }
    },
    "desserts": {
      "nam": "Desserts",
      "itm": {
        "dsr-cookiepie": 0,
        "dsr-fondant": 1,
        "dsr-fondant-pis": 2,
        "dsr-tiramisu": 3,
        "dsr-cheesecake": 4,
        "dsr-san-sebastian": 5,
        "crepe-sucree": 6,
        "gaufre": 7,
        "pancake": 8,
        "dsr-yaourt-glc": 9,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_desserts.webp?alt=media&token=a66cda39-a4aa-47df-bd00-c50f8b71451c",
      }
    },
    "glaces": {
      "nam": "Glaces",
      "itm": {
        "glc-iced-strike": 0,
        "glc-gourmanbowl": 1,
        "glc-banana-split": 2,
        "glc-kids-spare": 3,
        "glc-bowlnroll": 4,
        "glc-boule": 5
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fice_creams_bnr.webp?alt=media&token=1ef0d564-68e4-4050-99cd-137887a76b7b",
      }
    },
    "cafes": {
      "nam": "Cafés",
      "itm": {
        "cafe-espresso": 0,
        "cafe-cappucin": 1,
        "cafe-latte": 2,
        "cafe-americano": 3,
        "cafe-cappucino": 4,
        "cktl-macchiato": 5,
        "cafe-turc": 6,
        "cafe-verre-lait": 7,
        "cafe-litchi": 8,
        "cafe-liegois": 9,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_coffee.webp?alt=media&token=65918a5b-3773-40e9-9b28-18886cd2ae6b",
      }
    },
    "nespresso": {
      "nam": "Nespresso",
      "itm": {
        "nespresso-espresso": 0,
        "nespresso-capucin": 1,
        "nespresso-americano": 2,
        "nespresso-creme": 3,
        "nespresso-cappuccino": 4
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_nespresso.webp?alt=media&token=3c80e6c5-2c6a-4c62-bab3-3532f65dfb8e",
      }
    },
    "cocktails": {
      "nam": "Cocktails",
      "itm": {
        "cktl-highshakes": 0,
        "cktl-smoothies": 1,
        "cktl-mojito": 2,
        "cktl-frappuccino": 3
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
      }
    },
    "soft-drinks": {
      "nam": "Boissons froides",
      "itm": {
        "soft-citronnade": 0,
        "soft-jus": 1,
        "soft-soda": 2,
        "soft-eau-0l5": 3,
        "soft-eau-1l": 4,
        "soft-garci": 5,
        "soft-energy": 6,
        "soft-iced-tea": 7,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_soft.webp?alt=media&token=d195d4af-1b22-477d-9550-964405c79bf4",
      }
    },
    "hot-drinks": {
      "nam": "Boissons Chaudes",
      "itm": {
        "hot-choco": 0,
        "hot-choco-milk": 1,
        "the-infusion": 2,
        "tea": 3,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_hot_drinks.webp?alt=media&token=9430674d-aee3-4be2-b77f-736bab69fe4f",
      }
    },
    "archive": {
      "nam": "Archive",
      "avl": false,
      "itm": {
        "the-menthe": 0,
        "the-amandes": 1,
        "the-pignons": 2,
        "the-bowlnroll": 3,
        "oml-vegetarienne": 4,
        "oml-thon": 5,
        "oml-jambon": 6
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_hot_drinks.webp?alt=media&token=9430674d-aee3-4be2-b77f-736bab69fe4f",
      }
    }
  },
  "items": {
    "ram-pack": {
      "nam": "Pack spécial ramadan",
      "pri": {"v": 20},
      "dsc":
          "Une partie de bowling, café turc, Hlou tunisien, crème dessert ! (Contactez votre serveur)",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpack_ramadan.webp?alt=media&token=5c61834e-7899-4c10-bc02-da17899993a3",
      },
    },
    "ram-turc": {
      "nam": "Café Turc",
      "pri": {"v": 7},
      "dsc": "avec Hlou tunisien",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_turc.webp?alt=media&token=5d800456-0f13-45e4-b16b-19a527b7518e",
      },
    },
    "ram-bouza": {
      "nam": "Bouza",
      "dsc": "Noisette",
      "pri": {"v": 8.5},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fbouza.webp?alt=media&token=edd346f3-d4d1-4cae-96ce-8bd468f37774",
      },
    },
    "ram-creme": {
      "nam": "Crème dessert",
      "dsc": "Vanille",
      "pri": {"v": 6.5},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcreme_dessert.webp?alt=media&token=e2b77e4d-75bd-4334-873e-b239b1dbe6e2",
      },
    },
    "ram-jwejem": {
      "nam": "Jwejem",
      "dsc": "Yaourt traditionnel, fruits secs, fruits",
      "pri": {"v": 11},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fjwejem.webp?alt=media&token=4f6dfe8b-68a7-469b-bf38-8f69eb27d9c6",
      },
    },
    "ram-chicha": {
      "nam": "Chicha",
      "opt": {"chicha": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fchicha.webp?alt=media&token=2dac18c3-a6d8-406e-bdb6-b272aa9b6d0e",
      },
    },
    "monday-promo": {
      "nam": "Happy Monday !!",
      "dsc":
          "Une partie de bowling offerte pour chaque plât commandé à partir de 15DT! (Contactez votre serveur)",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fhappy_monday_v2.webp?alt=media&token=aa7ff39d-5705-4341-9abd-e6585ed00275",
      },
    },
    "thursday-ladies": {
      "nam": "Ladies Day!!",
      "dsc": "-50% sur le menu & parties de Bowling! (Contactez votre serveur)",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpromo_thursday_ladies.webp?alt=media&token=5e11b46e-5a96-4ce8-a8d8-246e7d0a8769",
      },
    },
    "pack-holiday": {
      "nam": "Pack Holiday",
      "pri": {"v": 20},
      "opt": {"soda-options": 0},
      "dsc": "Mini pizza Margherita, Soda, partie de bowling",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpack_holiday_fevrier2023.webp?alt=media&token=89e8764e-0141-4a82-a583-ae03e5566bfe",
      },
    },
    "sld-caprese": {
      "nam": "Salade Caprese",
      "pri": {"v": 16.5},
      "dsc": "Tomates, Mozzarella, Huilde d'olives, Basilic, Sauce pesto",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsld-caprese-chp6u38gphp0ftuq81d0.jpg?alt=media&token=346754b8-4c31-4c1e-b102-af540bd6e018",
      },
    },
    "sld-cesar": {
      "nam": "Salade César",
      "pri": {"v": 18.5},
      "dsc":
          "Escalope de poulet, tomate cerise, croquant, laitue, parmesan, noix, sauce césar",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsld-cesar-chefk4oaa9o3u61dtuv0.jpg?alt=media&token=e8bb8892-d432-4bfb-a99e-f1f5049f0938",
      },
    },
    "sld-burrata": {
      "nam": "Salade Burrata",
      "pri": {"v": 18.5},
      "dsc":
          "Burrata, tomate cerise, roquette, laitue, vinaigre balsamique, sauce pesto",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsalade_burrata.jpg?alt=media&token=4032b46a-ab33-474a-96c3-516fcca765a0",
      },
    },
    "sld-rosbeef": {
      "nam": "Salade Rosbeef",
      "pri": {"v": 25.5},
      "dsc":
          "Laitue, tomate cerise, bacon, camembert, noix, abricots séchés, figues séchées, parmesan, roquette, sauce moutarde ",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsalade_rosbeef.jpg?alt=media&token=3e695267-629e-4198-ba96-0598f8046325",
      },
    },
    "pzz-mini": {
      "nam": "Mini pizza",
      "pri": {"v": 10.5},
      "opt": {"mini-pzz": 0},
      "dsc": "Composez votre pizza",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-mini-chp7b98oo0ggkk1rgdgg.jpg?alt=media&token=55a6d91d-ebac-4fd1-addb-cec8bf94979b",
      },
    },
    "pzz-margherita": {
      "nam": "Margherita",
      "pri": {"v": 16.5},
      "dsc": "Sauce tomate, mozzarella, basilic",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-margherita-chutocp09pp54t3qs370.jpg?alt=media&token=649544d2-4d80-4603-a920-d6bbeafa741a",
      },
    },
    "pzz-regina": {
      "nam": "Regina",
      "pri": {"v": 18.5},
      "dsc": "Sauce tomate, mozzarella, jambon de dinde",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_regina.webp?alt=media&token=e84ae7cc-98c9-4add-824b-bd308f056e52",
      },
    },
    "pzz-vegetariana": {
      "nam": "Vegetariana",
      "pri": {"v": 19.5},
      "dsc":
          "Sauce tomate, mozzarella, aubergine, courgette, poivrons, champignons, tomate cerise, roquette, oignon sauté",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_veggie.webp?alt=media&token=eba2a5d5-6764-48cf-a0c8-3f506b86e476",
      },
    },
    "pzz-spinacia": {
      "nam": "Spinacina",
      "pri": {"v": 17.5},
      "dsc": "Sauce blanche, mozzarella, ricotta, epinard, pesto, noix",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_spinacia.webp?alt=media&token=ce144b60-03a5-4b3c-b8f1-e6bb55005139",
      },
    },
    "pzz-tonno": {
      "nam": "Tonno",
      "pri": {"v": 20.5},
      "dsc": "Sauce tomate, mozzarella, thon, olive, piment de cayenne",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_tonno-1.webp?alt=media&token=909b9ab3-f17b-4f26-b813-b0f983ca2e8f",
      },
    },
    "pzz-funghi": {
      "nam": "Funghi",
      "pri": {"v": 20.5},
      "dsc": "Sauce tomate, champignons sautés, mozzarella, roquette",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-funghi-chvqjjoo2a846q4udb60.jpg?alt=media&token=8e2aec67-74e4-4e4d-8480-632ccec794eb",
      },
    },
    "pzz-indian": {
      "nam": "Indienne",
      "pri": {"v": 23.5},
      "dsc": "Sauce blanche, poulet, curry, champignons",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_indienne.webp?alt=media&token=10db07a0-9822-4dfc-98b8-ccc3cba9343a",
      },
    },
    "pzz-pepperoni": {
      "nam": "Pepperoni",
      "pri": {"v": 24.5},
      "dsc": "Sauce tomate, mozzarella, pepperoni",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpizza_pepperoni.jpg?alt=media&token=8174f43d-884d-4cfa-a7d6-3a185ee89cd7",
      },
    },
    "pzz-cheese": {
      "nam": "Quatre fromages",
      "pri": {"v": 25.5},
      "dsc": "Sauce au choix, mozzarella, gorgonzola, gruyère, cheddar",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_cheese.webp?alt=media&token=b11953d0-aaed-4ec6-be4d-8dc9bb7b8feb",
      },
    },
    "pzz-tunisienne": {
      "nam": "Tunisienne",
      "pri": {"v": 24.5},
      "dsc":
          "Sauce tomate, mozzarella, poivron vert, oeuf, merguez, piment de cayenne, olives",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_tunisienne.webp?alt=media&token=c5834324-7db1-4f39-aa09-0c8883a2eec4",
      },
    },
    "pzz-trois-jambons": {
      "nam": "Trois jambons",
      "pri": {"v": 24.5},
      "dsc": "Sauce tomate, mozzarella, jambon fumé, jambon de dinde, bresaola",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-trois-jambons-chh84p08gg8i4k44pc6g.jpg?alt=media&token=e26c07b5-4289-479b-ba0b-9f9883f47df4",
      },
    },
    "pzz-burrata": {
      "nam": "Burrata",
      "pri": {"v": 28.5},
      "dsc":
          "Sauce tomate, burrata, mozzarella, basilic, roquette, tomate cerise",
    },
    "pzz-fruits-mer": {
      "nam": "Fruits de mer",
      "pri": {"v": 29.5},
      "dsc": "Sauce tomate, mozzarella, fruits de mer, crème",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-fruits-mer-cjqu150a9i95f2nst570.jpg?alt=media&token=3e9b7e0e-f574-42be-a2af-cac71c8fe1af",
      },
    },
    "pzz-bowl": {
      "nam": "Bowl'n'Roll",
      "pri": {"v": 29.5},
      "dsc":
          "Sauce tomate, mozzarella, sauce barbecue, viande hachée, champignons, bacon, tomate cerise, roquette",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-bowl-ci4qum8o1h03l6fiecsg.jpg?alt=media&token=ad9c161e-0a5d-4dc4-9072-a99f641e00c4",
      },
    },
    "plat-escalope-chev": {
      "nam": "Escalope chevrettes citronnées",
      "pri": {"v": 26.5},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat-escalope-chev-cme5738g9go3tgcjtf9g.jpg?alt=media&token=30fb10ab-46fd-4ad9-96c1-d5e34e43f52c",
      },
    },
    "plat-escalope-ricotta": {
      "nam": "Escalope ricotta epinards",
      "pri": {"v": 25.5},
    },
    "plat-escalope-grille": {
      "nam": "Escalope grillé",
      "pri": {"v": 22.5},
      "dsc":
          "Escalope grillé servi avec du riz, des legumes sautés et des frites",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat-escalope-grille-checru8a1224d50h8ct0.jpg?alt=media&token=88e49920-effd-4b0b-8892-728b45b2efcc",
      },
    },
    "plat-escalope-champ": {
      "nam": "Escalope sauce champignon",
      "pri": {"v": 24.5},
      "dsc":
          "Escalope de poulet, sauce blanche aux champignons servi avec du riz, des légumes sautés et des frites",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fescalope_champ.webp?alt=media&token=ee40683b-02be-4610-9826-afc53db01724",
      },
    },
    "plat-escalope-pané": {
      "nam": "Escalope pané",
      "pri": {"v": 23.5},
      "dsc":
          "Escalope pané, servi avec du riz, des légumes sautés et des frites",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fescalope_pane.webp?alt=media&token=7fff17cc-d412-4812-9de3-86afab67a458",
      },
    },
    "plat-cordon-bleu": {
      "nam": "Cordon bleu",
      "pri": {"v": 24},
      "dsc": "Cordon bleu servi avec du riz, des légumes sautés et des frites",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcordon_bleu.jpg?alt=media&token=b2299ff9-79f6-479b-8ad8-3fb4ca7eee36",
      },
    },
    "plat-filet-champ": {
      "nam": "Filet sauce champignon",
      "pri": {"v": 38.5},
      "dsc":
          "Filet de boeuf, crème aux champignons servi avec du riz, des légumes sautés et des frites",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat_filet_champignons.webp?alt=media&token=47ee8d2e-0fba-4b0d-96dc-b3056ac8e6c5",
      },
    },
    "plat-mille-feuille-veau": {
      "nam": "Mille-feuilles de veau au fromage",
      "pri": {"v": 41.5},
      "dsc":
          "Viande de boeuf dressée en étages garni de légumes sautés et de fromage fondu, servi avec du riz et des frites",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat-mille-feuille-veau-ch437goi91hhfq7o3qa0.jpg?alt=media&token=3a8c3905-f20b-4896-b02f-80cdd2fc5511",
      },
    },
    "tps-frites": {
      "nam": "Assiette de frites",
      "pri": {"v": 9.5},
      "dsc": "servie avec trois sauces",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftps-frites-chp6ts8gphp0ftuq81cg.jpg?alt=media&token=cfc4abd2-be9c-4f97-9ac7-77fa9195fc30",
      },
    },
    "tps-potatoes-tartare": {
      "nam": "Potatoes",
      "pri": {"v": 11.5},
      "dsc": "sauce tartare",
    },
    "tps-crispy-tender": {
      "nam": "Crispy tender",
      "pri": {"v": 17.5},
      "dsc": "8 pièces",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcrispy_tenders.webp?alt=media&token=37cdd7af-ec07-45c4-83bb-69347246b6cd",
      },
    },
    "tps-wings": {
      "nam": "Chicken wings",
      "pri": {"v": 17.5},
      "dsc": "8 pièces, sauce aigre douce",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftapas_chicken_wings.webp?alt=media&token=d32a6505-8396-4c7b-9d59-ec2afee1fd03",
      },
    },
    "tps-bacon": {
      "nam": "Bacon fries",
      "pri": {"v": 16.5},
      "dsc": "Frite, sauce cheddar, bacon",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2F04.webp?alt=media&token=2cbc933e-f2bc-48fc-b4ac-2f6faf80ef97",
      },
    },
    "pates-bianca": {
      "nam": "Bianca",
      "pri": {"v": 22.5},
      "dsc":
          "Sauce blanche, poulet, champignons, tomate cerise, tomate séchées, basilic frais",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpates-bianca-ch4a2sgq1pqa45keft7g.jpg?alt=media&token=e5a2e248-7c47-45cf-bd61-ff01864c3194",
      },
    },
    "pates-gambretti": {
      "nam": "Pesto Gambretti",
      "pri": {"v": 28.5},
      "dsc": "Sauce pesto, chevrettes, pignons",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpasta_gambretti.webp?alt=media&token=7b78b3f0-7435-479e-a0db-b20c23539c9f",
      },
    },
    "pates-cheese": {
      "nam": "Quatre fromages",
      "pri": {"v": 24.5},
      "dsc":
          "Sauce blanche, tomate cerise, tomate séchée, basilic frais, cheddar, gorgonzola, parmesan, gruyère",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpasta_cheese.webp?alt=media&token=4ff1c578-6999-4c6f-ada0-65cfb5da488d",
      },
    },
    "pates-putanesca": {
      "nam": "Putanesca",
      "pri": {"v": 21.5},
      "dsc":
          "Sauce tomate, tomate cerise, basilic frais, capres, piment de cayenne, thon, olive",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpates-putanesca-cht73gh1hp27gd94ps20.jpg?alt=media&token=7311be3b-6497-474c-aa72-919be14a0b95",
      },
    },
    "pates-bolognese": {
      "nam": "Bolognese",
      "pri": {"v": 23.5},
      "dsc":
          "Sauce tomate, tomate cerise, tomate séchée, basilic frais, viande hachée",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpate_bolognaise_lq.jpg?alt=media&token=d58a5fae-777c-4e37-8951-8fb4e113bd49",
      },
    },
    "pates-fruits-mer": {
      "nam": "Fruits de mer",
      "pri": {"v": 32.5},
      "dsc": "Sauce tomate, fruits de mer",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpates_fruits_mer.jpg?alt=media&token=9eda7406-81c0-4696-a9b7-9ed106f40b7c",
      },
    },
    "menu-enfant": {
      "nam": "Menu enfant",
      "pri": {"v": 20},
      "opt": {"soda-options": 0},
      "dsc":
          "1 Cheese burger (chicken, mayo, ketchup, laitue, tomate, fromage), 1 portion frites, 1 boisson gazeuse, pochette surprise",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fmenu_enfant.webp?alt=media&token=01cc42a8-537b-40a3-9db7-dc2d0f7ba53e",
      },
    },
    "tacos": {
      "nam": "🆕 Tacos",
      "dsc":
          "Tous nos tacos auront une sauce fromagère et frittes à l'interieur",
      "opt": {"tacos": 0, "tacos-sauce": 1},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftacos-cme6ab8pa0hprloe0r9g.jpg?alt=media&token=8cb91153-961c-4e38-8812-7823be0db079",
      },
    },
    "omelette": {
      "nam": "Omelette",
      "dsc": "Vegetarienne / Thon / jambon",
      "opt": {"omelette": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fomelette-checs48a1224d50h8ctg.jpg?alt=media&token=dd8a198f-0ea7-4e7d-8b8b-8c1acc12870b",
      },
    },
    "burger": {
      "nam": "Burger",
      "opt": {"burger": 0, "brg-veggies": 1, "brg-sauces": 2},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fburger_double_strike.webp?alt=media&token=8eb18b2d-03d9-4689-bb69-9c8d1c1073da",
      },
    },
    "sandwich": {
      "nam": "Sandwich",
      "opt": {"sandwich": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsandwich-ch9qpv1110pds1oo9igg.jpg?alt=media&token=bcb364a1-b6df-4f82-8089-eb879a14cfef",
      },
    },
    "panini": {
      "nam": "Panini",
      "opt": {"panini": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpanini-chh87mg8gg8i4k44pc7g.jpg?alt=media&token=ae86cd13-b519-4748-b58b-e2feab61ba4b",
      },
    },
    "crepe-salee": {
      "nam": "Crèpe salée",
      "opt": {"crepe-salee": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcrepe_anglaise.jpg?alt=media&token=b3d9b2b3-cd3d-4591-84c1-82d8268a8877",
      },
    },
    "gaufre-salee": {
      "nam": "Gaufre salée",
      "opt": {"gaufre-salee": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fgaufre_salee.webp?alt=media&token=13689622-4e34-478d-a880-823e2fd90f0a",
      },
    },
    "crepe-sucree": {
      "nam": "Crèpe sucrée",
      "opt": {"crepe-sucree": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcrepe_snickers.jpg?alt=media&token=0d34bcdd-a99f-47b4-942d-ee6feb017d71",
      },
    },
    "gaufre": {
      "nam": "Gaufre",
      "opt": {"gaufre": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_gaufre.webp?alt=media&token=88d63f73-d2bc-461f-876a-39fd6a921ed6",
      },
    },
    "pancake": {
      "nam": "Pancake",
      "opt": {"pancake": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_pancake.webp?alt=media&token=5b5c82b2-252b-4f5c-b239-864670f5582a",
      },
    },
    "dsr-fondant": {
      "nam": "Fondant au chocolat",
      "pri": {"v": 10.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_fondant.jpg?alt=media&token=3faf9995-2287-445f-923f-781791935859",
      },
    },
    "dsr-fondant-pis": {
      "nam": "Fondant pistache",
      "pri": {"v": 12.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr-fondant-pis-cmfg4vgp0a8kqnmgp0v0.jpg?alt=media&token=a932402a-0535-4d5f-8a57-2dbb95bb559d",
      },
    },
    "dsr-cookiepie": {
      "nam": "Cookie Pie",
      "pri": {"v": 9.6},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcookie_pie.webp?alt=media&token=f875b20c-5bf0-4048-9ba8-be0a455b5e5e",
      },
    },
    "dsr-tiramisu": {
      "nam": "Tiramisu",
      "pri": {"v": 11.5},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_tiramisu.jpg?alt=media&token=fea356a7-cd20-4b6b-8e1b-f10c98abfebd",
      },
    },
    "dsr-yaourt-glc": {
      "nam": "Yaourt glacé",
      "pri": {"v": 13.8},
      "opt": {"yaourt-glace": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr-yaourt-glc-chket610q21dkt0qjfpg.jpg?alt=media&token=63235dca-ce02-4140-a5b6-35efb621d2ba",
      },
    },
    "dsr-cheesecake": {
      "nam": "Cheesecake",
      "pri": {"v": 11.5},
      "opt": {"cheesecake": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_cheesecake.webp?alt=media&token=087c825d-6212-4904-81f8-280387ea3335",
      },
    },
    "dsr-san-sebastian": {
      "nam": "Saint Sebastien",
      "pri": {"v": 16.2},
      "opt": {"sansebastian": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_san_sebastian.webp?alt=media&token=b603f81d-a570-44c0-aa5e-767a7a5fe828",
      },
    },
    "glc-iced-strike": {
      "nam": "Iced strike",
      "dsc":
          "1 Boule chocolat au lait, 1 boule kinder, 1 boule oreo, sauce chocolat blanc, chantilly",
      "pri": {"v": 14.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-iced-strike-ciu20j8oo98cgacc44ng.jpg?alt=media&token=eba58a2a-b91d-4128-bd42-f1b10d45b664",
      },
    },
    "glc-gourmanbowl": {
      "nam": "Gourman Bowl",
      "dsc":
          "2 boules pistache, 1 boule fraise, sauce chocolat blanc, pistache concassés, chantilly",
      "pri": {"v": 15.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-gourmanbowl-ciu20v8oo98cgacc44o0.jpg?alt=media&token=c1030fe4-4a11-4b97-8f67-b9f79db48105",
      },
    },
    "glc-banana-split": {
      "nam": "Banana Split",
      "dsc":
          "1 boule vanille, 1 boule fraise, 1 boule chocolat, banane, nappage chocolat, chantilly",
      "pri": {"v": 15.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-banana-split-ciu214goo98cgacc44og.jpg?alt=media&token=c154c05d-d6f8-4938-8b78-aedb3f598ea0",
      },
    },
    "glc-kids-spare": {
      "nam": "Kid's Spare",
      "dsc": "1 boule chewing gum, 1 boule chocolat, chantilly, bonbons",
      "pri": {"v": 11.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-kids-spare-ciu2188oo98cgacc44p0.jpg?alt=media&token=7494f8a2-7bab-4bd5-ba71-c1af373e590b",
      },
    },
    "glc-bowlnroll": {
      "nam": "L'incontournable Bowl'n'Roll",
      "dsc":
          "1 boules noisette, 1 boule snikers, 1 boule caramel, beurre salé, caramel, noisettes concassées, chantilly",
      "pri": {"v": 16.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-bowlnroll-ciu21c0oo98cgacc44pg.jpg?alt=media&token=02086633-27c3-4d84-addc-9e44086fd719",
      },
    },
    "glc-boule": {
      "nam": "1 Boule de glace",
      "dsc":
          "Kinder / Vanille / Pistache / Chewing-gum / Chocolat / Fraise / Nouga",
      "opt": {"ice-cream": 0},
      "pri": {"v": 4.5},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fboule_glace.webp?alt=media&token=58262400-9396-4724-a117-30e681cef9f0",
      },
    },
    "cafe-espresso": {
      "nam": "Espresso",
      "pri": {"v": 3.8},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe-espresso-chut65pp0129ccifbko0.jpg?alt=media&token=9c495839-885d-4008-b8aa-498a9f9e9b0c",
      },
    },
    "cafe-cappucin": {
      "nam": "Cappucin",
      "pri": {"v": 4.1},
      "opt": {"capuccin": 0, "sirop-cafe": 1},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_capucin.webp?alt=media&token=a55b2301-8d83-4264-b1b0-24e554e686ee",
      },
    },
    "cafe-latte": {
      "nam": "Café Latte",
      "pri": {"v": 4.6},
      "opt": {"latte": 0, "sirop-cafe": 1},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_latte.webp?alt=media&token=fe55eeb6-49fd-4477-be6a-87e7d63f2c71",
      },
    },
    "cafe-americano": {
      "nam": "Americano",
      "pri": {"v": 4},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe-americano-chh5o6gh1h2douthgl70.jpg?alt=media&token=6f16eccc-2202-42b1-a73e-9080290b122a",
      },
    },
    "cafe-cappucino": {
      "nam": "Cappuccino",
      "pri": {"v": 5.5},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcaf_cappuccino.webp?alt=media&token=3eb6f1a4-976d-4d80-bcd7-71a336c627a7",
      },
    },
    "cktl-macchiato": {
      "nam": "Latte Macchiato",
      "opt": {"macchiato": 1, "sirop-cafe": 1},
    },
    "cafe-turc": {
      "nam": "Turc",
      "avl": false,
      "vis": false,
      "pri": {"v": 7},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_turc.webp?alt=media&token=5d800456-0f13-45e4-b16b-19a527b7518e",
      },
    },
    "cafe-liegois": {
      "nam": "Café Liégois",
      "pri": {"v": 12.8},
    },
    "cafe-verre-lait": {
      "nam": "Verre de lait",
      "pri": {"v": 1.5},
    },
    "cafe-litchi": {
      "nam": "Litchi",
      "pri": {"v": 9.5},
      "opt": {"litchi": 1},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe-litchi-chketf90q21dkt0qjfq0.jpg?alt=media&token=488112a4-54cb-4dde-933b-ef0ab2b866e8",
      },
    },
    "nespresso-espresso": {
      "nam": "Nespresso Espresso",
      "pri": {"v": 6.2},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
      },
    },
    "nespresso-capucin": {
      "nam": "Nespresso Cappucin",
      "pri": {"v": 6.5},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
      },
    },
    "nespresso-americano": {
      "nam": "Nespresso Americano",
      "pri": {"v": 6.8},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
      },
    },
    "nespresso-creme": {
      "nam": "Nespresso café crème",
      "pri": {"v": 7},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
      },
    },
    "nespresso-cappuccino": {
      "nam": "Nespresso Cappuccino",
      "pri": {"v": 7.5},
      "opt": {"sirop-cafe": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
      },
    },
    "cktl-highshakes": {
      "nam": "HighShake",
      "opt": {"highshake": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fhighshake_choco.jpg?alt=media&token=fd1e6dfe-80ed-40dc-987a-0feeca7beed4",
      },
    },
    "cktl-smoothies": {
      "nam": "Smoothie",
      "opt": {"smoothie": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcktl_smoothie.webp?alt=media&token=427f8aaf-8291-4871-8ac4-2e6e1cc725d2",
      },
    },
    "cktl-mojito": {
      "nam": "Mojito",
      "opt": {"mojito": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcktl_mojito_2.webp?alt=media&token=04229026-b3af-424b-aace-080df35aee8f",
      },
    },
    "cktl-frappuccino": {
      "nam": "Frappuccino",
      "opt": {"frappuccino": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ffrappuccino.webp?alt=media&token=a4bab529-abe0-43b4-b83b-c56b952f8edf",
      },
    },
    "soft-soda": {
      "nam": "Soda",
      "pri": {"v": 4.3},
      "opt": {"soda-options": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGAS-GolfBrauSousse%2FmenuImages%2Fsoda.webp?alt=media&token=83954988-d499-4468-a590-21773de28682",
      },
    },
    "soft-citronnade": {
      "nam": "Citronnade",
      "pri": {"v": 7},
      "opt": {"citronnade": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsoft-citronnade-checs90a1224d50h8cu0.jpg?alt=media&token=5bf77b4e-0b70-42c0-bd08-6b24a4a9dfab",
      },
    },
    "soft-jus": {
      "nam": "Jus",
      "opt": {"jus": 0, "sirop-jus": 1},
      "dsc":
          "Fraise / Orange / Banane / Banane & Fraise / Full Power / Bowl'n'Roll",
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fjus_bnr.webp?alt=media&token=77eafae8-cf16-450a-a4cc-00496f2d06ed",
      },
    },
    "soft-eau-0l5": {
      "nam": "Eau 0.5L",
      "pri": {"v": 2.3},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsoft-eau-0l5-chut771p0129ccifbkog.jpg?alt=media&token=99abd13f-c245-4b6d-849c-3aff3860d8b6",
      },
    },
    "soft-eau-1l": {
      "nam": "Eau 1L",
      "pri": {"v": 3.5},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2Fgeneric-assets%2FmenuImages%2Feau_mira.webp?alt=media&token=63b42a63-6184-4854-8dc7-b3028a6025eb",
      },
    },
    "soft-garci": {
      "nam": "Eau gazifiée",
      "pri": {"v": 3.8},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2Fgeneric-assets%2FmenuImages%2Feau_garci.webp?alt=media&token=3140d6e6-7360-464d-8436-e89e9a2c532c",
      },
    },
    "soft-energy": {
      "nam": "Energy drink",
      "pri": {"v": 8},
      "opt": {"energy-options": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2Fgeneric-assets%2FmenuImages%2Fshark_redbull.webp?alt=media&token=c2b6a3c6-cfe2-49b0-a509-9461c0712d73",
      },
    },
    "soft-iced-tea": {
      "nam": "Lipton Iced Tea",
      "pri": {"v": 9.8},
      "opt": {"lipton-iced-tea": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Flipton-ice-tea.webp?alt=media&token=5612bed0-eb44-40f4-b51e-5209b2120996",
      },
    },
    "hot-choco": {
      "nam": "Chocolat Chaud",
      "opt": {"hot-choco": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fhot-choco-cme57qog9go3tgcjtfa0.jpg?alt=media&token=b1dae334-455b-48f9-8e05-3263cea2e807",
      },
    },
    "hot-choco-milk": {
      "nam": "Chocolat au lait",
      "pri": {"v": 4.6},
    },
    "the-infusion": {
      "nam": "Thé infusion",
      "pri": {"v": 4.7},
      "opt": {"infusion-gout": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fthe-infusion-chg1p5h1990bnhn428k0.jpg?alt=media&token=27b5c31d-ac6c-40a9-91d8-5a46d4f9acdb",
      },
    },
    "tea": {
      "nam": "Thé",
      "opt": {"tea": 0},
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftea.webp?alt=media&token=812fe249-184a-4c99-bed9-1c502a1cff7e",
      },
    },
    "the-menthe": {
      "nam": "Thé à la menthe",
      "pri": {
        "v": 3.5,
      },
    },
    "the-amandes": {
      "nam": "Thé aux amandes",
      "pri": {
        "v": 8.8,
      },
      "pos": {
        "img":
            "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftea.webp?alt=media&token=812fe249-184a-4c99-bed9-1c502a1cff7e",
      },
    },
    "the-pignons": {
      "nam": "Thé aux pignons",
      "pri": {
        "v": 10.5,
      },
    },
    "the-bowlnroll": {
      "nam": "Thé Bowl'n'Roll",
      "pri": {"v": 17.5},
      "dsc": "Amandes, pignons, noisettes",
    },
    "oml-vegetarienne": {
      "nam": "Omelette végétarienne",
      "pri": {"v": 13.5},
      "dsc":
          "Oignon, champignon, poivron rouge, poivron vert, tomate, fromage, servie avec une salade et des frites",
    },
    "oml-thon": {
      "nam": "Omelette Thon",
      "pri": {"v": 14.5},
      "dsc": "Thon, fromage, servie avec une salade et des frites",
    },
    "oml-jambon": {
      "nam": "Omelette jambon",
      "pri": {"v": 14.5},
      "dsc": "Jambon, fromage, servie avec une salade et des frites",
    }
  },
  "options": {
    "cui-viande": {
      "nam": "Cuisson viande",
      "def": ["vnd-a-point"],
      "chs": {
        "vnd-bleu": 0,
        "vnd-saignant": 1,
        "vnd-a-point": 2,
        "vnd-cuit": 3,
        "vnd-bien-cuit": 4
      }
    },
    "soda-options": {
      "nam": "Choix Soda",
      "def": ["soda-cola"],
      "chs": {
        "soda-cola": 0,
        "soda-zero": 1,
        "soda-fanta": 2,
        "soda-orangina": 3,
        "soda-boga": 4,
        "soda-apla": 5,
        "soda-boga-m": 6,
        "soda-boga-l": 7,
        "soda-tonic": 8,
        "soda-pepsi": 9,
        "soda-schweppes-agr": 10,
        "soda-schweppes-gold": 11,
        "soda-schweppes-pomegranate": 12,
        "soda-schweppes-peach": 13,
        "soda-schweppes-lemon-mint": 14,
        "soda-7up": 15,
        "soda-sprite": 16,
      }
    },
    "soda-BACKUP-options": {
      "nam": "Choix Soda",
      "def": ["soda-cola"],
      "chs": {
        "soda-cola": 0,
        "soda-zero": 1,
        "soda-fanta": 2,
        "soda-orangina": 3,
        "soda-boga": 4,
        "soda-boga-m": 5,
        "soda-boga-l": 6,
        "soda-cidre": 7,
        "soda-apla": 8,
        "soda-tonic": 9,
        "soda-pepsi": 10,
        "soda-schweppes-lemon": 11,
        "soda-schweppes-agr": 12,
        "soda-schweppes-gold": 13,
        "soda-schweppes-pomegranate": 14,
        "soda-schweppes-peach": 15,
        "soda-schweppes-lemon-mint": 16,
        "soda-7up": 17,
      }
    },
    "energy-options": {
      "nam": "Choix Energy drink",
      "def": ["energy-shark"],
      "chs": {
        "energy-shark": 0,
        "energy-bull": 1,
      }
    },
    "brg-veggies": {
      "nam": "Préférence legumes",
      "max": 4,
      "chs": {
        "veggie-cornichons": 0,
        "veggie-oignons-caramelises": 1,
        "veggie-laitue": 1,
        "veggie-tomates": 3
      }
    },
    "brg-sauces": {
      "nam": "Préférence sauces",
      "max": 3,
      "chs": {
        "sauce-mayo": 0,
        "sauce-ketchup": 1,
        "sauce-bbq": 2,
        "sauce-tartare": 3,
        "sauce-chili": 4,
      }
    },
    "macchiato": {
      "nam": "Choix Latte Macchiato",
      "def": ["macchiato-vanilla"],
      "chs": {
        "macchiato-vanilla": 0,
        "macchiato-caramel": 1,
        "macchiato-noisette": 02,
        "macchiato-choco": 03
      }
    },
    "highshake": {
      "nam": "Choix HighShake",
      "def": ["highshake-vanille"],
      "chs": {
        "highshake-vanille": 0,
        "highshake-popcorn": 01,
        "highshake-fraise": 02,
        "highshake-banane": 03,
        "highshake-cookies": 04,
        "highshake-oreo": 05,
        "highshake-caramel": 06,
        "highshake-kinder": 07,
        "highshake-speculoos": 08,
        "highshake-rainbow": 09,
        "highshake-bowlnroll": 10,
      }
    },
    "smoothie": {
      "nam": "Choix Smoothie",
      "def": ["smoothie-green"],
      "chs": {
        "smoothie-green": 0,
        "smoothie-paradise": 01,
        "smoothie-pink": 02,
        "smoothie-coco": 03
      }
    },
    "mojito": {
      "nam": "Choix Mojito",
      "def": ["mojito-virgin"],
      "chs": {
        "mojito-virgin": 0,
        "mojito-kiwi": 01,
        "mojito-red": 02,
        "mojito-blue": 03,
        "mojito-galaxy": 04,
        "mojito-energy": 05,
        "mojito-granite": 06,
        "mojito-healthy": 07,
      }
    },
    "frappuccino": {
      "nam": "Choix Frappuccino",
      "def": ["frappuccino-caramel"],
      "chs": {
        "frappuccino-caramel": 0,
        "frappuccino-vanille": 01,
        "frappuccino-nutella": 02,
      }
    },
    "burger": {
      "nam": "Choix Burger",
      "def": ["brg-classic"],
      "chs": {
        "brg-chicken-cheese": 0,
        "brg-classic": 01,
        "brg-bowlnroll": 02,
        "brg-bacon": 03,
        "brg-strike": 04,
        "brg-double-strike": 05
      }
    },
    "sandwich": {
      "nam": "Choix Sandwich",
      "def": ["sdw-simple"],
      "chs": {
        "sdw-simple": 0,
        "sdw-tunisien": 01,
        "sdw-pollo": 02,
        "sdw-mexicain": 03,
        "sdw-crunchy": 04,
      }
    },
    "panini": {
      "nam": "Choix Panini",
      "def": ["pnn-thon"],
      "chs": {
        "pnn-thon": 0,
        "pnn-jambon": 01,
        "pnn-bowlnroll": 02,
      }
    },
    "crepe-salee": {
      "nam": "Choix Crèpe salée",
      "def": ["crp-classique"],
      "chs": {
        "crp-classique": 0,
        "crp-tunisienne": 01,
        "crp-sicilienne": 02,
        "crp-anglaise": 03,
        "crp-bowlnroll": 04,
      }
    },
    "gaufre-salee": {
      "nam": "Choix Gaufre salée",
      "def": ["gfr-escalope"],
      "chs": {
        "gfr-escalope": 0,
        "gfr-thon": 01,
        "gfr-jambon": 02,
      }
    },
    "crepe-sucree": {
      "nam": "Choix Crèpe surcrée",
      "def": ["crp-nutella"],
      "chs": {
        "crp-nutella": 0,
        "crp-amandine": 01,
        "crp-speculoos": 02,
        "crp-snickers": 03,
        "crp-banana": 04,
        "crp-ferrero": 05,
        "crp-oreo": 06,
        "crp-kinder": 07,
        "crp-bnr": 08
      }
    },
    "gaufre": {
      "nam": "Choix Gaufre",
      "def": ["gfr-nutella"],
      "chs": {
        "gfr-nutella": 0,
        "gfr-liegeoise": 01,
        "gfr-belge": 02,
        "gfr-speculoos": 03,
      }
    },
    "pancake": {
      "nam": "Choix Pancake",
      "def": ["pnck-choco"],
      "chs": {
        "pnck-choco": 0,
        "pnck-caramel": 01,
        "pnck-bowlnroll": 02,
      }
    },
    "latte": {
      "nam": "Choix crème",
      "min": 0,
      "chs": {"grand-latte": 0}
    },
    "capuccin": {
      "nam": "Choix cappucin",
      "min": 0,
      "chs": {"grand-tasse": 0}
    },
    "hot-choco": {
      "nam": "Choix chocolat chaud",
      "def": ["hotchoc-simpl"],
      "chs": {
        "hotchoc-simpl": 0,
        "chantilly-fruits": 01,
        "chantilly": 02,
        "fruits-secs": 03,
        "hc-kinder": 04,
        "hc-oreo": 05,
      }
    },
    "citronnade": {
      "nam": "Suppléments",
      "min": 0,
      "chs": {"cit-amandes": 0}
    },
    "jus": {
      "nam": "Choix jus",
      "def": ["jus-fraise"],
      "chs": {
        "jus-fraise": 0,
        "jus-orange": 01,
        "jus-banane": 02,
        "jus-fraise-banane": 03,
        "jus-full-power": 04,
        "jus-bowlnroll": 05,
      }
    },
    "lipton-iced-tea": {
      "nam": "Choix arôme",
      "def": ["lipton-peche"],
      "chs": {
        "lipton-menthe": 0,
        "lipton-peche": 01,
        "lipton-citron": 02,
        "lipton-lemonty": 03,
        "lipton-watermelon": 04,
        "lipton-framboise": 05,
      }
    },
    "cheesecake": {
      "nam": "Choix garniture",
      "def": ["cheesecake-speculoos"],
      "chs": {
        "cheesecake-oreo": 0,
        "cheesecake-speculoos": 01,
        "sansebastian-nutella": 02,
      }
    },
    "sansebastian": {
      "nam": "Choix garniture",
      "def": ["sansebastian-nutella"],
      "chs": {
        "sansebastian-fraise": 0,
        "sansebastian-nutella": 01,
        "sansebastian-nutella-fruits-secs": 02
      }
    },
    "sirop-cafe": {
      "nam": "Supplément sirop",
      "min": 0,
      "chs": {
        "sirop-noisette": 0,
        "sirop-caramel": 01,
        "sirop-vanille": 02,
        "sirop-white-choco": 03,
        "sirop-speculoos": 04,
        "sirop-cookies": 05
      }
    },
    "sirop-jus": {
      "nam": "Supplément sirop",
      "min": 0,
      "chs": {
        "sirop-menthe": 0,
        "sirop-grenadine": 01,
        "sirop-framboise": 02,
        "sirop-citron-vert": 03,
        "sirop-curacao": 04,
      }
    },
    "infusion-gout": {
      "nam": "Choix arôme",
      "def": ["infusion-vert"],
      "chs": {
        "infusion-citron": 0,
        "infusion-vert": 01,
        "infusion-rouge": 02,
        "infusion-noir": 03,
        "infusion-verveine": 04,
      }
    },
    "mini-pzz": {
      "nam": "Suppléments",
      "min": 0,
      "max": 3,
      "chs": {
        "pzz-mini-thon": 0,
        "pzz-mini-champ": 01,
        "pzz-mini-legumes": 02,
        "pzz-mini-escalope": 03,
        "pzz-mini-jambon": 04,
        "pzz-mini-pepperoni": 05
      }
    },
    "chicha": {
      "nam": "Choix chicha",
      "def": ["chicha-raisin"],
      "chs": {
        "chicha-raisin": 0,
        "chicha-pomme": 01,
        "chicha-menthe": 02,
        "chicha-love": 03,
        "chicha-monkey": 04,
        "chicha-speciale": 05,
        "chicha-bowl": 06,
      }
    },
    "tea": {
      "nam": "Choix thé",
      "def": ["tea-menthe"],
      "chs": {
        "tea-menthe": 0,
        "tea-amandes": 01,
        "tea-pignons": 02,
        "tea-bowl": 03,
      }
    },
    "omelette": {
      "nam": "Choix omelette",
      "def": ["oml-thon"],
      "chs": {
        "oml-vegetarienne": 0,
        "oml-thon": 01,
        "oml-jambon": 02,
      }
    },
    "yaourt-glace": {
      "nam": "Choix parfum",
      "def": ["yg-fraise"],
      "chs": {
        "yg-peche": 0,
        "yg-fraise": 01,
        "yg-ananas": 02,
      }
    },
    "litchi": {
      "nam": "Supplément",
      "min": 0,
      "chs": {"ltch-cafe": 0}
    },
    "ice-cream": {
      "nam": "Choix parfum",
      "def": ["ic-vanille"],
      "chs": {
        "ic-kinder": 0,
        "ic-vanille": 01,
        "ic-pistache": 02,
        "ic-chewinggum": 03,
        "ic-chocolat": 04,
        "ic-fraise": 05,
        "ic-nouga": 06,
      }
    },
    "tacos": {
      "nam": "Choix Tacos",
      "def": ["tcs-escalope"],
      "chs": {
        "tcs-escalope": 0,
        "tcs-escalope-p": 01,
        "tcs-cordon": 02,
        "tcs-mrgz": 03,
        "tcs-viande": 04,
      }
    },
    "tacos-sauce": {
      "nam": "Choix sauce",
      "min": 0,
      "max": 3,
      "chs": {
        "tcs-s-alg": 0,
        "tcs-s-haris": 01,
        "tcs-s-mayo": 02,
        "tcs-s-ktch": 03,
        "tcs-s-bbq": 04,
        "tcs-s-sam": 05,
        "tcs-s-pesto": 06,
        "tcs-s-ail": 07,
      }
    }
  },
  "choices": {
    "tcs-escalope": {
      "nam": "Escalope grillé",
      "pri": {"v": 15.5}
    },
    "tcs-escalope-p": {
      "nam": "Escalope panée",
      "pri": {"v": 15.9}
    },
    "tcs-cordon": {
      "nam": "Cordon bleu",
      "pri": {"v": 16.3}
    },
    "tcs-mrgz": {
      "nam": "Merguez",
      "pri": {"v": 16.6}
    },
    "tcs-viande": {
      "nam": "Viande hachée",
      "pri": {"v": 19.9}
    },
    "tcs-s-alg": {"nam": "Sauce algérienne"},
    "tcs-s-haris": {"nam": "Harissa"},
    "tcs-s-mayo": {"nam": "Mayonnaise"},
    "tcs-s-ktch": {"nam": "Ketchup"},
    "tcs-s-bbq": {"nam": "Sauce Barbeque"},
    "tcs-s-sam": {"nam": "Sauce samurai"},
    "tcs-s-pesto": {"nam": "Sauce pesto"},
    "tcs-s-ail": {"nam": "Sauce à l'ail"},
    "ic-kinder": {"nam": "Kinder"},
    "ic-vanille": {"nam": "Vanille"},
    "ic-pistache": {"nam": "Pistache"},
    "ic-chewinggum": {"nam": "Chewing-Gum"},
    "ic-chocolat": {"nam": "Chocolat"},
    "ic-fraise": {"nam": "Fraise"},
    "ic-nouga": {"nam": "Nouga"},
    "gfr-escalope": {
      "nam": "Gaufre Escalope",
      "pri": {"v": 17},
      "dsc": "Escalope, fromage, harissa, pesto"
    },
    "gfr-thon": {
      "nam": "Gaufre thon",
      "pri": {"v": 14},
      "dsc": "Thon, fromage, harissa"
    },
    "gfr-jambon": {
      "nam": "Gaufre jambon",
      "pri": {"v": 14.5},
      "dsc": "Jambon fumé, fromage, harissa"
    },
    "ltch-cafe": {
      "nam": "Café express",
      "pri": {"v": 3.8}
    },
    "yg-peche": {"nam": "Pêche"},
    "yg-fraise": {"nam": "Fraise"},
    "yg-ananas": {"nam": "Ananas"},
    "oml-vegetarienne": {
      "nam": "Omelette végétarienne",
      "pri": {"v": 13.5},
      "dsc":
          "Oignon, champignon, poivron rouge, poivron vert, tomate, fromage, servie avec une salade et des frites"
    },
    "oml-thon": {
      "nam": "Omelette Thon",
      "pri": {"v": 14.5},
      "dsc": "Thon, fromage, servie avec une salade et des frites"
    },
    "oml-jambon": {
      "nam": "Omelette jambon",
      "pri": {"v": 14.5},
      "dsc": "Jambon, fromage, servie avec une salade et des frites"
    },
    "tea-menthe": {
      "nam": "Thé à la menthe",
      "pri": {"v": 3.5}
    },
    "tea-amandes": {
      "nam": "Thé aux amandes",
      "pri": {"v": 8.8}
    },
    "tea-pignons": {
      "nam": "Thé aux pignons",
      "pri": {"v": 10.5}
    },
    "tea-bowl": {
      "nam": "Thé Bowl'n'Roll",
      "dsc": "Amandes, pignons, noisettes",
      "pri": {"v": 17.5}
    },
    "chicha-raisin": {
      "nam": "Fakher raisin",
      "pri": {"v": 16.5}
    },
    "chicha-pomme": {
      "nam": "Fakher pomme",
      "pri": {"v": 16.5}
    },
    "chicha-menthe": {
      "nam": "Fakher menthe",
      "pri": {"v": 16.5}
    },
    "chicha-love": {
      "nam": "Love",
      "pri": {"v": 18.5}
    },
    "chicha-monkey": {
      "nam": "Sheikh Monkey",
      "pri": {"v": 18.5}
    },
    "chicha-speciale": {
      "nam": "Spéciale",
      "dsc": "avec glaçons",
      "pri": {"v": 20.5}
    },
    "chicha-bowl": {
      "nam": "Bowl'n'Roll",
      "dsc": "avec glaçons + assiette de fruits",
      "pri": {"v": 24.5}
    },
    "pzz-mini-thon": {
      "nam": "Thon",
      "pri": {"v": 4}
    },
    "pzz-mini-champ": {
      "nam": "Champignons",
      "pri": {"v": 4}
    },
    "pzz-mini-legumes": {
      "nam": "Légumes",
      "pri": {"v": 3}
    },
    "pzz-mini-escalope": {
      "nam": "Escalope",
      "pri": {"v": 6}
    },
    "pzz-mini-jambon": {
      "nam": "Jambon",
      "pri": {"v": 4}
    },
    "pzz-mini-pepperoni": {
      "nam": "Pepperoni",
      "pri": {"v": 6}
    },
    "infusion-citron": {"nam": "Citron"},
    "infusion-vert": {"nam": "Vert à la menthe"},
    "infusion-rouge": {"nam": "Fruits rouges"},
    "infusion-noir": {"nam": "Black Tea"},
    "infusion-verveine": {"nam": "Verveine"},
    "sirop-none": {"nam": "Aucun sirop"},
    "sirop-noisette": {
      "nam": "Sirop Noisette",
      "pri": {"v": 4}
    },
    "sirop-caramel": {
      "nam": "Sirop Caramel",
      "pri": {"v": 4}
    },
    "sirop-vanille": {
      "nam": "Sirop Vanille",
      "pri": {"v": 4}
    },
    "sirop-white-choco": {
      "nam": "Sirop Chocolat blanc",
      "pri": {"v": 4}
    },
    "sirop-speculoos": {
      "nam": "Sirop Speculoos",
      "pri": {"v": 4}
    },
    "sirop-cookies": {
      "nam": "Sirop Cookies",
      "pri": {"v": 4}
    },
    "sirop-menthe": {
      "nam": "Sirop Menthe",
      "pri": {"v": 3}
    },
    "sirop-grenadine": {
      "nam": "Sirop Grenadine",
      "pri": {"v": 3}
    },
    "sirop-framboise": {
      "nam": "Sirop Framboise",
      "pri": {"v": 4}
    },
    "sirop-citron-vert": {
      "nam": "Sirop Citron vert",
      "pri": {"v": 4}
    },
    "sirop-curacao": {
      "nam": "Sirop Curaçao blue",
      "pri": {"v": 4}
    },
    "sansebastian-rouge": {"nam": "Fruits rouges"},
    "sansebastian-fraise": {"nam": "Coulie de fraise"},
    "sansebastian-nutella": {"nam": "Nutella"},
    "sansebastian-nutella-fruits-secs": {
      "nam": "Nutella & Fruits secs",
      "pri": {"v": 3.4}
    },
    "cheesecake-oreo": {"nam": "Oreo"},
    "cheesecake-speculoos": {"nam": "Speculoos"},
    "lipton-menthe": {"nam": "Menthe"},
    "lipton-peche": {"nam": "Pêche"},
    "lipton-lemonty": {"nam": "Citron vert menthe"},
    "lipton-watermelon": {"nam": "Pastèque menthe"},
    "lipton-framboise": {"nam": "Framboise"},
    "lipton-citron": {"nam": "Citron"},
    "no-supp": {"nam": "Sans supplément"},
    "jus-fraise": {
      "nam": "Fraise",
      "pri": {"v": 8.3}
    },
    "jus-orange": {
      "nam": "Orange",
      "pri": {"v": 8.5}
    },
    "jus-banane": {
      "nam": "Banane",
      "pri": {"v": 9.3}
    },
    "jus-fraise-banane": {
      "nam": "Fraise & Banane",
      "pri": {"v": 9.3}
    },
    "jus-full-power": {
      "nam": "Full Power",
      "dsc": "Dattes, Banane",
      "pri": {"v": 10.2}
    },
    "jus-bowlnroll": {
      "nam": "Bowl'n'Roll",
      "dsc": "Dattes, Banane, fruits secs",
      "pri": {"v": 15.2}
    },
    "cit-amandes": {
      "nam": "Amandes",
      "pri": {"v": 2.3}
    },
    "hotchoc-simpl": {
      "nam": "Simple",
      "pri": {"v": 7.5}
    },
    "chantilly-fruits": {
      "nam": "Chantilly & fruits secs",
      "pri": {"v": 15.5}
    },
    "chantilly": {
      "nam": "Chantilly",
      "pri": {"v": 9.5}
    },
    "fruits-secs": {
      "nam": "Fruits secs",
      "pri": {"v": 13.5}
    },
    "hc-kinder": {
      "nam": "Kinder",
      "pri": {"v": 11.2}
    },
    "hc-oreo": {
      "nam": "Oreo",
      "pri": {"v": 11.2}
    },
    "grand-latte": {
      "nam": "Grand crème",
      "pri": {"v": 0.5}
    },
    "grand-tasse": {
      "nam": "Grand tasse",
      "pri": {"v": 0.5}
    },
    "soda-cola": {"nam": "Coca cola"},
    "soda-cola-33": {
      "nam": "Coca cola 33cl",
      "pri": {"v": 1}
    },
    "soda-zero": {"nam": "Coca zero"},
    "soda-fanta": {"nam": "Fanta"},
    "soda-boga": {"nam": "Boga lemon"},
    "soda-boga-m": {"nam": "Boga Menthe"},
    "soda-boga-l": {"nam": "Boga Light"},
    "soda-cidre": {"nam": "Boga Cidre"},
    "soda-apla": {"nam": "Apla"},
    "soda-sprite": {"nam": "Sprite"},
    "soda-orangina": {"nam": "Orangina"},
    "soda-tonic": {"nam": "Schweppes Tonic"},
    "soda-schweppes-lemon": {"nam": "Schweppes Lemon"},
    "soda-schweppes-agr": {"nam": "Schweppes Agrumes"},
    "soda-schweppes-gold": {
      "nam": "Schweppes Gold",
      "dsc": "Pineapple",
      "pri": {"v": 0.5}
    },
    "soda-schweppes-pomegranate": {
      "nam": "Schweppes Pomegranate",
      "pri": {"v": 0.5}
    },
    "soda-schweppes-peach": {
      "nam": "Schweppes Peach",
      "pri": {"v": 0.5}
    },
    "soda-schweppes-lemon-mint": {
      "nam": "Schweppes Lemon Mint",
      "pri": {"v": 0.5}
    },
    "soda-7up": {
      "nam": "7 UP",
      "pri": {"v": 0.5}
    },
    "soda-fanta-lemon": {"nam": "Fanta Lemon"},
    "soda-pepsi": {
      "nam": "Pepsi",
      "pri": {"v": 0.7}
    },
    "energy-shark": {"nam": "Shark"},
    "energy-bull": {"nam": "Red bull"},
    "vnd-bleu": {"nam": "Bleu"},
    "vnd-saignant": {"nam": "Saignant"},
    "vnd-a-point": {"nam": "A point"},
    "vnd-cuit": {"nam": "Cuit"},
    "vnd-bien-cuit": {"nam": "Bien cuit"},
    "veggie-cornichons": {"nam": "Sans Cornichons"},
    "veggie-oignons-caramelises": {"nam": "Sans Oignons caramélisés"},
    "veggie-laitue": {"nam": "Sans Laitue"},
    "veggie-tomates": {"nam": "Sans Tomate"},
    "sauce-mayo": {"nam": "Mayonnaise"},
    "sauce-ketchup": {"nam": "Ketchup"},
    "sauce-bbq": {"nam": "Barbecue"},
    "sauce-tartare": {"nam": "Sauce Tartare"},
    "sauce-chili": {"nam": "Sauce Chili"},
    "macchiato-vanilla": {
      "nam": "Vanille",
      "pri": {"v": 9.5}
    },
    "macchiato-caramel": {
      "nam": "Caramel",
      "pri": {"v": 9.5}
    },
    "macchiato-noisette": {
      "nam": "Noisette",
      "pri": {"v": 9.5}
    },
    "macchiato-choco": {
      "nam": "Chocolat blanc",
      "pri": {"v": 10.5}
    },
    "highshake-vanille": {
      "nam": "Vanille",
      "pri": {"v": 12.5}
    },
    "highshake-fraise": {
      "nam": "Fraise",
      "pri": {"v": 12.5}
    },
    "highshake-banane": {
      "nam": "Banane",
      "pri": {"v": 12.5}
    },
    "highshake-cookies": {
      "nam": "Cookies",
      "pri": {"v": 14.5}
    },
    "highshake-popcorn": {
      "nam": "Popcorn",
      "dsc": "Caramel, popcorn",
      "pri": {"v": 14.5}
    },
    "highshake-oreo": {
      "nam": "Oreo",
      "pri": {"v": 14.5}
    },
    "highshake-caramel": {
      "nam": "Caramel",
      "pri": {"v": 14.5}
    },
    "highshake-kinder": {
      "nam": "Kinder",
      "pri": {"v": 14.8}
    },
    "highshake-speculoos": {
      "nam": "Speculoos",
      "pri": {"v": 14.8}
    },
    "highshake-rainbow": {
      "nam": "Rainbow",
      "pri": {"v": 14.8}
    },
    "highshake-bowlnroll": {
      "nam": "Bowl'N'Roll",
      "pri": {"v": 17.5},
      "dsc": "Highshake caramel servi avec un morceau de cheesecake"
    },
    "smoothie-green": {
      "nam": "Green moon Smoothie",
      "pri": {"v": 11.5},
      "dsc": "Pomme, Concombre, Citron, Menthe"
    },
    "smoothie-paradise": {
      "nam": "Paradise Smoothie",
      "pri": {"v": 11.5},
      "dsc": "Mangue, pêche, ananas"
    },
    "smoothie-pink": {
      "nam": "Pink Smoothie",
      "pri": {"v": 11.5},
      "dsc": "Fraise, banane"
    },
    "smoothie-coco": {
      "nam": "Coco Smoothie",
      "pri": {"v": 11.5},
      "dsc": "Ananas, Noix de coco"
    },
    "mojito-granite": {
      "nam": "Mojito granite",
      "pri": {"v": 13.5},
      "dsc": "Schweppes tonic, pêche, menthe"
    },
    "mojito-healthy": {
      "nam": "Mojito Healthy",
      "pri": {"v": 12},
      "dsc": "Basilic, canelle, gingembre, menthe"
    },
    "mojito-virgin": {
      "nam": "Virgin Mojito",
      "pri": {"v": 10.5}
    },
    "mojito-kiwi": {
      "nam": "Kiwi Mojito",
      "pri": {"v": 13}
    },
    "mojito-red": {
      "nam": "Red Mojito",
      "pri": {"v": 11.5}
    },
    "mojito-blue": {
      "nam": "Blue Mojito",
      "pri": {"v": 11.5}
    },
    "mojito-galaxy": {
      "nam": "Galaxy Mojito",
      "pri": {"v": 12.5}
    },
    "mojito-energy": {
      "nam": "Energetic Mojito",
      "pri": {"v": 16.8}
    },
    "frappuccino-caramel": {
      "nam": "Caramel",
      "pri": {"v": 11.5}
    },
    "frappuccino-vanille": {
      "nam": "Vanille",
      "pri": {"v": 11.5}
    },
    "frappuccino-nutella": {
      "nam": "Nutella",
      "pri": {"v": 12.5}
    },
    "brg-chicken-cheese": {
      "nam": "Le Chicken Cheese",
      "pri": {"v": 18},
      "dsc":
          "Poulet pané, laitue, oignon caramélisé, cheddar, mayonnaise, tomate, cornichons, frites"
    },
    "brg-classic": {
      "nam": "Le Classique",
      "pri": {"v": 19},
      "dsc":
          "Viande hachée, laitue, oignon caramélisé, cheddar, mayonnaise, tomate, cornichons, frites"
    },
    "brg-bowlnroll": {
      "nam": "Le Bowl'n'Roll",
      "pri": {"v": 20},
      "dsc":
          "Viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, oeuf, frites"
    },
    "brg-bacon": {
      "nam": "Le Bacon Burger",
      "pri": {"v": 24},
      "dsc":
          "Viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, bacon, frites"
    },
    "brg-strike": {
      "nam": "Le Strike",
      "pri": {"v": 27},
      "dsc":
          "Viande hachée, poulet pané, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, frites"
    },
    "brg-double-strike": {
      "nam": "Le Double Strike",
      "pri": {"v": 28},
      "dsc":
          "Double viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, frites"
    },
    "brg-crispy-ball": {
      "nam": "Le Crispy ball Burger",
      "pri": {"v": 28.5},
      "dsc":
          "Burger pané, viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, frites"
    },
    "sdw-simple": {
      "nam": "Le Simple",
      "pri": {"v": 11.5},
      "dsc":
          "Mayonnaise, harissa, laitue, tomate, jambon, fromage, aubergine sautée"
    },
    "sdw-tunisien": {
      "nam": "Le Tunisien",
      "pri": {"v": 12.5},
      "dsc":
          "Mayonnaise, harissa, laitue, tomate, thon, oeuf, fromage, aubergine sautée"
    },
    "sdw-pollo": {
      "nam": "Al Pollo",
      "pri": {"v": 14.5},
      "dsc":
          "Escalope de poulet, mayo, pesto, tomate, champignons sautés, laitue, fromage, aubergine sautée"
    },
    "sdw-mexicain": {
      "nam": "Le Mexicain",
      "pri": {"v": 15.5},
      "dsc": "Poulet, poivrons, oignons sautés, fromage, sauce chili"
    },
    "sdw-crunchy": {
      "nam": "Le Crunchy",
      "pri": {"v": 16.5},
      "dsc":
          "Poulet pané, tomate, fromage, pesto, champignons sautés, aubergine sautée"
    },
    "pnn-thon": {
      "nam": "Thon",
      "pri": {"v": 11.5},
      "dsc": "Thon, fromage, mayo, frites"
    },
    "pnn-jambon": {
      "nam": "Jambon",
      "pri": {"v": 11.5},
      "dsc": "Jambon, fromage, mayo, frite"
    },
    "pnn-bowlnroll": {
      "nam": "Bowl'n'Roll",
      "pri": {"v": 13.5},
      "dsc": "Thon, jambon fumé, mayo, frites"
    },
    "crp-nutella": {
      "nam": "Nutella",
      "pri": {"v": 11.5},
      "dsc": "Nutella"
    },
    "crp-amandine": {
      "nam": "Amandine",
      "pri": {"v": 12.5},
      "dsc": "Nutella, amande"
    },
    "crp-speculoos": {
      "nam": "Speculoos",
      "pri": {"v": 14.5},
      "dsc": "Nutella, speculoos, caramel beurre salé"
    },
    "crp-snickers": {
      "nam": "Snickers",
      "pri": {"v": 15.5},
      "dsc":
          "Nutella, beurre de cacahuète, caramel beurre salé, snickers, cacahuètes"
    },
    "crp-banana": {
      "nam": "Banana split",
      "pri": {"v": 16.5},
      "dsc": "Nutella, banane, chantilly, boule de glace vanille"
    },
    "crp-ferrero": {
      "nam": "Ferrero Rocher",
      "pri": {"v": 16.5},
      "dsc": "Nutella, Ferrero, noisette, boule de glace chocolat"
    },
    "crp-oreo": {
      "nam": "Oreo",
      "pri": {"v": 16.5},
      "dsc": "Oreo"
    },
    "crp-kinder": {
      "nam": "Kinder",
      "pri": {"v": 17.2},
      "dsc": ""
    },
    "crp-bnr": {
      "nam": "Bowl'N'Roll",
      "pri": {"v": 20.5},
      "dsc": "Kinder, oreo, speculos, nutella et fruits secs"
    },
    "crp-classique": {
      "nam": "Classique",
      "pri": {"v": 11.5},
      "dsc": "Thon fromage"
    },
    "crp-tunisienne": {
      "nam": "Tunisienne",
      "pri": {"v": 12.5},
      "dsc": "Thon, fromage, oeuf"
    },
    "crp-sicilienne": {
      "nam": "Sicilienne",
      "pri": {"v": 13.5},
      "dsc": "Jambon de dinde fumé, fromage, sauce blanche, oignon caramélisé"
    },
    "crp-anglaise": {
      "nam": "Anglaise",
      "pri": {"v": 15.5},
      "dsc": "Bresaola, roquette, fromage, sauce blanche, oignon caramélisé"
    },
    "crp-bowlnroll": {
      "nam": "Bowl'n'Roll",
      "pri": {"v": 16.5},
      "dsc":
          "Poulet curry, fromage, champignons sautés, poivron grillé, oignon caramélisé, sauce blanche"
    },
    "gfr-nutella": {
      "nam": "Nutella",
      "pri": {"v": 12.5},
      "dsc": "Nutella"
    },
    "gfr-liegeoise": {
      "nam": "Liegeoise",
      "pri": {"v": 13.5},
      "dsc": "Nutella"
    },
    "gfr-belge": {
      "nam": "La Belge",
      "pri": {"v": 14.8},
      "dsc": "Nutella, fruits secs, banane"
    },
    "gfr-speculoos": {
      "nam": "Speculoos",
      "pri": {"v": 16.5},
      "dsc": "Nutella, speculoos, pepites de chocolat blanc"
    },
    "pnck-choco": {
      "nam": "Le Choco",
      "pri": {"v": 16.5},
      "dsc": "Nutella, fruit, pepite de chocolat"
    },
    "pnck-caramel": {
      "nam": "Le Choco-Caramel",
      "pri": {"v": 18.5},
      "dsc": "Caramel beurre salé, Nutella"
    },
    "pnck-bowlnroll": {
      "nam": "The Bowl'n'Roll Pancake",
      "pri": {"v": 20.5},
      "dsc":
          "Nutella, speculoos, beurre de cacahuète, pépite de chocolat, boule de glace"
    }
  },
  "rootCategories": {
    "cuisine": 0,
    "comptoire": 1,
    "promos": 2,
  },
};

var bnrCat = POSCatalogue.fromMapEntry(MapEntry('cat-0', bowlnroll));

Map<String, dynamic> bowlnroll_menu = {
  "id": "main-menu-24-fr",
  "location": "Galleria-BowlNRoll",
  "language": "fr",
  "linked_catalogue": "cat-0",
  "type": "dine_in",
  "pages": {
    "cold-drinks": {
      "nam": "Cold Drinks",
      "cat": {
        "cocktails": 0,
        "soft-drinks": 1,
      },
      "ind": 10
    },
    "deserts": {
      "nam": "Desserts",
      "cat": {"desserts": 0, "glaces": 1},
      "ind": 5
    },
    "food": {
      "nam": "Food",
      "cat": {"salades": 0, "plats": 1, "pates": 2},
      "ind": 1
    },
    "foodies": {
      "nam": "Foodies",
      "cat": {
        "student-pack": 0,
        "date-night": 1,
        "ramadan-23": 2,
        "holiday-02-23": 3,
        "happy-monday": 4,
        "ladies-thursday": 5,
        "pizza": 6,
        "tapas": 7,
        "fastfood": 8
      },
      "ind": 1
    },
    "hot-drinks": {
      "nam": "Hot Drinks",
      "cat": {"cafes": 0, "nespresso": 1, "hot-drinks": 2},
      "ind": 15
    },
  },
  "categories": {
    "holiday-02-23": {
      "nam": "Holiday Promo",
      "itm": {
        "pack-holiday": 0,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
    },
    "ramadan-23": {
      "nam": "Menu Ramadan",
      "itm": {
        "ram-pack": 0,
        "ram-turc": 1,
        "ram-bouza": 2,
        "ram-creme": 3,
        "ram-jwejem": 4,
        "ram-chicha": 5,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
    },
    "happy-monday": {
      "nam": "Happy Monday !",
      "itm": {
        "monday-promo": 0,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
    },
    "ladies-thursday": {
      "nam": "Special Ladies",
      "itm": {"thursday-ladies": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
    },
    "salades": {
      "nam": "Salades",
      "itm": {
        "sld-caprese": 0,
        "sld-cesar": 1,
        "sld-burrata": 2,
        "sld-rosbeef": 3,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_salads.webp?alt=media&token=685e3c13-ee9c-46d7-93c8-d2feeaf9dddf",
    },
    "plats": {
      "nam": "Plats",
      "itm": {
        "plat-escalope-chev": 0,
        "plat-escalope-ricotta": 1,
        "plat-escalope-grille": 2,
        "plat-escalope-champ": 3,
        "plat-escalope-pané": 4,
        "plat-cordon-bleu": 5,
        "plat-filet-champ": 6,
        "plat-mille-feuille-veau": 7,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_plats.webp?alt=media&token=f8a4ef4c-1e22-47d7-b18a-da256b2967ee",
    },
    "pates": {
      "nam": "Pates",
      "itm": {
        "pates-bianca": 0,
        "pates-gambretti": 1,
        "pates-cheese": 2,
        "pates-putanesca": 3,
        "pates-bolognese": 4,
        "pates-fruits-mer": 5,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_pastas.webp?alt=media&token=e8499465-1efe-4964-b040-df0b501521f2",
    },
    "tapas": {
      "nam": "Tapas",
      "itm": {
        "tps-frites": 0,
        "tps-potatoes-tartare": 1,
        "tps-crispy-tender": 2,
        "tps-wings": 3,
        "tps-bacon": 4,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
    },
    "pizza": {
      "nam": "Pizzas",
      "itm": {
        "pzz-mini": 0,
        "pzz-margherita": 1,
        "pzz-regina": 2,
        "pzz-vegetariana": 3,
        "pzz-spinacia": 4,
        "pzz-tonno": 5,
        "pzz-funghi": 6,
        "pzz-indian": 7,
        "pzz-pepperoni": 8,
        "pzz-cheese": 9,
        "pzz-tunisienne": 10,
        "pzz-trois-jambons": 11,
        "pzz-burrata": 12,
        "pzz-fruits-mer": 13,
        "pzz-bowl": 14,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_pizzas.webp?alt=media&token=ec0832ed-86c4-4eaf-88d8-9de3432cee2c",
    },
    "fastfood": {
      "nam": "Fast Food",
      "itm": {
        "menu-enfant": 0,
        "tacos": 1,
        "omelette": 2,
        "burger": 3,
        "sandwich": 4,
        "panini": 5,
        "crepe-salee": 6,
        "gaufre-salee": 7,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_fastfood.webp?alt=media&token=7844cc7c-1d99-42d8-9a1c-350b9aca0c2e",
    },
    "desserts": {
      "nam": "Desserts",
      "itm": {
        "dsr-cookiepie": 0,
        "dsr-fondant": 1,
        "dsr-fondant-pis": 2,
        "dsr-tiramisu": 3,
        "dsr-cheesecake": 4,
        "dsr-san-sebastian": 5,
        "crepe-sucree": 6,
        "gaufre": 7,
        "pancake": 8,
        "dsr-yaourt-glc": 9,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_desserts.webp?alt=media&token=a66cda39-a4aa-47df-bd00-c50f8b71451c",
    },
    "glaces": {
      "nam": "Glaces",
      "itm": {
        "glc-iced-strike": 0,
        "glc-gourmanbowl": 1,
        "glc-banana-split": 2,
        "glc-kids-spare": 3,
        "glc-bowlnroll": 4,
        "glc-boule": 5
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fice_creams_bnr.webp?alt=media&token=1ef0d564-68e4-4050-99cd-137887a76b7b",
    },
    "cafes": {
      "nam": "Cafés",
      "itm": {
        "cafe-espresso": 0,
        "cafe-cappucin": 1,
        "cafe-latte": 2,
        "cafe-americano": 3,
        "cafe-cappucino": 4,
        "cktl-macchiato": 5,
        "cafe-turc": 6,
        "cafe-verre-lait": 7,
        "cafe-litchi": 8,
        "cafe-liegois": 9,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_coffee.webp?alt=media&token=65918a5b-3773-40e9-9b28-18886cd2ae6b",
    },
    "nespresso": {
      "nam": "Nespresso",
      "itm": {
        "nespresso-espresso": 0,
        "nespresso-capucin": 1,
        "nespresso-americano": 2,
        "nespresso-creme": 3,
        "nespresso-cappuccino": 4
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_nespresso.webp?alt=media&token=3c80e6c5-2c6a-4c62-bab3-3532f65dfb8e",
    },
    "cocktails": {
      "nam": "Cocktails",
      "itm": {
        "cktl-highshakes": 0,
        "cktl-smoothies": 1,
        "cktl-mojito": 2,
        "cktl-frappuccino": 3
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_header.jpg?alt=media&token=6d42e2e1-5891-49bf-b0c9-bf75b008c78c",
    },
    "soft-drinks": {
      "nam": "Boissons froides",
      "itm": {
        "soft-citronnade": 0,
        "soft-jus": 1,
        "soft-soda": 2,
        "soft-eau-0l5": 3,
        "soft-eau-1l": 4,
        "soft-garci": 5,
        "soft-energy": 6,
        "soft-iced-tea": 7,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_soft.webp?alt=media&token=d195d4af-1b22-477d-9550-964405c79bf4",
    },
    "hot-drinks": {
      "nam": "Boissons Chaudes",
      "itm": {
        "hot-choco": 0,
        "hot-choco-milk": 1,
        "the-infusion": 2,
        "tea": 3,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_hot_drinks.webp?alt=media&token=9430674d-aee3-4be2-b77f-736bab69fe4f",
    },
    "archive": {
      "nam": "Archive",
      "avl": false,
      "itm": {
        "the-menthe": 0,
        "the-amandes": 1,
        "the-pignons": 2,
        "the-bowlnroll": 3,
        "oml-vegetarienne": 4,
        "oml-thon": 5,
        "oml-jambon": 6
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcat_hot_drinks.webp?alt=media&token=9430674d-aee3-4be2-b77f-736bab69fe4f",
    }
  },
  "items": {
    "ram-pack": {
      "nam": "Pack spécial ramadan",
      "prc": {"v": 20},
      "dsc":
          "Une partie de bowling, café turc, Hlou tunisien, crème dessert ! (Contactez votre serveur)",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpack_ramadan.webp?alt=media&token=5c61834e-7899-4c10-bc02-da17899993a3",
    },
    "ram-turc": {
      "nam": "Café Turc",
      "prc": {"v": 7},
      "dsc": "avec Hlou tunisien",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_turc.webp?alt=media&token=5d800456-0f13-45e4-b16b-19a527b7518e",
    },
    "ram-bouza": {
      "nam": "Bouza",
      "dsc": "Noisette",
      "prc": {"v": 8.5},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fbouza.webp?alt=media&token=edd346f3-d4d1-4cae-96ce-8bd468f37774",
    },
    "ram-creme": {
      "nam": "Crème dessert",
      "dsc": "Vanille",
      "prc": {"v": 6.5},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcreme_dessert.webp?alt=media&token=e2b77e4d-75bd-4334-873e-b239b1dbe6e2",
    },
    "ram-jwejem": {
      "nam": "Jwejem",
      "dsc": "Yaourt traditionnel, fruits secs, fruits",
      "prc": {"v": 11},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fjwejem.webp?alt=media&token=4f6dfe8b-68a7-469b-bf38-8f69eb27d9c6",
    },
    "ram-chicha": {
      "nam": "Chicha",
      "opt": {"chicha": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fchicha.webp?alt=media&token=2dac18c3-a6d8-406e-bdb6-b272aa9b6d0e",
    },
    "monday-promo": {
      "nam": "Happy Monday !!",
      "dsc":
          "Une partie de bowling offerte pour chaque plât commandé à partir de 15DT! (Contactez votre serveur)",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fhappy_monday_v2.webp?alt=media&token=aa7ff39d-5705-4341-9abd-e6585ed00275",
    },
    "thursday-ladies": {
      "nam": "Ladies Day!!",
      "dsc": "-50% sur le menu & parties de Bowling! (Contactez votre serveur)",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpromo_thursday_ladies.webp?alt=media&token=5e11b46e-5a96-4ce8-a8d8-246e7d0a8769",
    },
    "pack-holiday": {
      "nam": "Pack Holiday",
      "prc": {"v": 20},
      "opt": {"soda-options": 0},
      "dsc": "Mini pizza Margherita, Soda, partie de bowling",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpack_holiday_fevrier2023.webp?alt=media&token=89e8764e-0141-4a82-a583-ae03e5566bfe",
    },
    "sld-caprese": {
      "nam": "Salade Caprese",
      "prc": {"v": 16.5},
      "dsc": "Tomates, Mozzarella, Huilde d'olives, Basilic, Sauce pesto",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsld-caprese-chp6u38gphp0ftuq81d0.jpg?alt=media&token=346754b8-4c31-4c1e-b102-af540bd6e018",
    },
    "sld-cesar": {
      "nam": "Salade César",
      "prc": {"v": 18.5},
      "dsc":
          "Escalope de poulet, tomate cerise, croquant, laitue, parmesan, noix, sauce césar",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsld-cesar-chefk4oaa9o3u61dtuv0.jpg?alt=media&token=e8bb8892-d432-4bfb-a99e-f1f5049f0938",
    },
    "sld-burrata": {
      "nam": "Salade Burrata",
      "prc": {"v": 18.5},
      "dsc":
          "Burrata, tomate cerise, roquette, laitue, vinaigre balsamique, sauce pesto",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsalade_burrata.jpg?alt=media&token=4032b46a-ab33-474a-96c3-516fcca765a0",
    },
    "sld-rosbeef": {
      "nam": "Salade Rosbeef",
      "prc": {"v": 25.5},
      "dsc":
          "Laitue, tomate cerise, bacon, camembert, noix, abricots séchés, figues séchées, parmesan, roquette, sauce moutarde ",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsalade_rosbeef.jpg?alt=media&token=3e695267-629e-4198-ba96-0598f8046325",
    },
    "pzz-mini": {
      "nam": "Mini pizza",
      "prc": {"v": 10.5},
      "opt": {"mini-pzz": 0},
      "dsc": "Composez votre pizza",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-mini-chp7b98oo0ggkk1rgdgg.jpg?alt=media&token=55a6d91d-ebac-4fd1-addb-cec8bf94979b",
    },
    "pzz-margherita": {
      "nam": "Margherita",
      "prc": {"v": 16.5},
      "dsc": "Sauce tomate, mozzarella, basilic",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-margherita-chutocp09pp54t3qs370.jpg?alt=media&token=649544d2-4d80-4603-a920-d6bbeafa741a",
    },
    "pzz-regina": {
      "nam": "Regina",
      "prc": {"v": 18.5},
      "dsc": "Sauce tomate, mozzarella, jambon de dinde",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_regina.webp?alt=media&token=e84ae7cc-98c9-4add-824b-bd308f056e52",
    },
    "pzz-vegetariana": {
      "nam": "Vegetariana",
      "prc": {"v": 19.5},
      "dsc":
          "Sauce tomate, mozzarella, aubergine, courgette, poivrons, champignons, tomate cerise, roquette, oignon sauté",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_veggie.webp?alt=media&token=eba2a5d5-6764-48cf-a0c8-3f506b86e476",
    },
    "pzz-spinacia": {
      "nam": "Spinacina",
      "prc": {"v": 17.5},
      "dsc": "Sauce blanche, mozzarella, ricotta, epinard, pesto, noix",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_spinacia.webp?alt=media&token=ce144b60-03a5-4b3c-b8f1-e6bb55005139",
    },
    "pzz-tonno": {
      "nam": "Tonno",
      "prc": {"v": 20.5},
      "dsc": "Sauce tomate, mozzarella, thon, olive, piment de cayenne",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_tonno-1.webp?alt=media&token=909b9ab3-f17b-4f26-b813-b0f983ca2e8f",
    },
    "pzz-funghi": {
      "nam": "Funghi",
      "prc": {"v": 20.5},
      "dsc": "Sauce tomate, champignons sautés, mozzarella, roquette",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-funghi-chvqjjoo2a846q4udb60.jpg?alt=media&token=8e2aec67-74e4-4e4d-8480-632ccec794eb",
    },
    "pzz-indian": {
      "nam": "Indienne",
      "prc": {"v": 23.5},
      "dsc": "Sauce blanche, poulet, curry, champignons",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_indienne.webp?alt=media&token=10db07a0-9822-4dfc-98b8-ccc3cba9343a",
    },
    "pzz-pepperoni": {
      "nam": "Pepperoni",
      "prc": {"v": 24.5},
      "dsc": "Sauce tomate, mozzarella, pepperoni",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpizza_pepperoni.jpg?alt=media&token=8174f43d-884d-4cfa-a7d6-3a185ee89cd7",
    },
    "pzz-cheese": {
      "nam": "Quatre fromages",
      "prc": {"v": 25.5},
      "dsc": "Sauce au choix, mozzarella, gorgonzola, gruyère, cheddar",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_cheese.webp?alt=media&token=b11953d0-aaed-4ec6-be4d-8dc9bb7b8feb",
    },
    "pzz-tunisienne": {
      "nam": "Tunisienne",
      "prc": {"v": 24.5},
      "dsc":
          "Sauce tomate, mozzarella, poivron vert, oeuf, merguez, piment de cayenne, olives",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz_tunisienne.webp?alt=media&token=c5834324-7db1-4f39-aa09-0c8883a2eec4",
    },
    "pzz-trois-jambons": {
      "nam": "Trois jambons",
      "prc": {"v": 24.5},
      "dsc": "Sauce tomate, mozzarella, jambon fumé, jambon de dinde, bresaola",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-trois-jambons-chh84p08gg8i4k44pc6g.jpg?alt=media&token=e26c07b5-4289-479b-ba0b-9f9883f47df4",
    },
    "pzz-burrata": {
      "nam": "Burrata",
      "prc": {"v": 28.5},
      "dsc":
          "Sauce tomate, burrata, mozzarella, basilic, roquette, tomate cerise",
    },
    "pzz-fruits-mer": {
      "nam": "Fruits de mer",
      "prc": {"v": 29.5},
      "dsc": "Sauce tomate, mozzarella, fruits de mer, crème",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-fruits-mer-cjqu150a9i95f2nst570.jpg?alt=media&token=3e9b7e0e-f574-42be-a2af-cac71c8fe1af",
    },
    "pzz-bowl": {
      "nam": "Bowl'n'Roll",
      "prc": {"v": 29.5},
      "dsc":
          "Sauce tomate, mozzarella, sauce barbecue, viande hachée, champignons, bacon, tomate cerise, roquette",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpzz-bowl-ci4qum8o1h03l6fiecsg.jpg?alt=media&token=ad9c161e-0a5d-4dc4-9072-a99f641e00c4",
    },
    "plat-escalope-chev": {
      "nam": "Escalope chevrettes citronnées",
      "prc": {"v": 26.5},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat-escalope-chev-cme5738g9go3tgcjtf9g.jpg?alt=media&token=30fb10ab-46fd-4ad9-96c1-d5e34e43f52c",
    },
    "plat-escalope-ricotta": {
      "nam": "Escalope ricotta epinards",
      "prc": {"v": 25.5},
    },
    "plat-escalope-grille": {
      "nam": "Escalope grillé",
      "prc": {"v": 22.5},
      "dsc":
          "Escalope grillé servi avec du riz, des legumes sautés et des frites",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat-escalope-grille-checru8a1224d50h8ct0.jpg?alt=media&token=88e49920-effd-4b0b-8892-728b45b2efcc",
    },
    "plat-escalope-champ": {
      "nam": "Escalope sauce champignon",
      "prc": {"v": 24.5},
      "dsc":
          "Escalope de poulet, sauce blanche aux champignons servi avec du riz, des légumes sautés et des frites",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fescalope_champ.webp?alt=media&token=ee40683b-02be-4610-9826-afc53db01724",
    },
    "plat-escalope-pané": {
      "nam": "Escalope pané",
      "prc": {"v": 23.5},
      "dsc":
          "Escalope pané, servi avec du riz, des légumes sautés et des frites",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fescalope_pane.webp?alt=media&token=7fff17cc-d412-4812-9de3-86afab67a458",
    },
    "plat-cordon-bleu": {
      "nam": "Cordon bleu",
      "prc": {"v": 24},
      "dsc": "Cordon bleu servi avec du riz, des légumes sautés et des frites",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcordon_bleu.jpg?alt=media&token=b2299ff9-79f6-479b-8ad8-3fb4ca7eee36",
    },
    "plat-filet-champ": {
      "nam": "Filet sauce champignon",
      "prc": {"v": 38.5},
      "dsc":
          "Filet de boeuf, crème aux champignons servi avec du riz, des légumes sautés et des frites",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat_filet_champignons.webp?alt=media&token=47ee8d2e-0fba-4b0d-96dc-b3056ac8e6c5",
    },
    "plat-mille-feuille-veau": {
      "nam": "Mille-feuilles de veau au fromage",
      "prc": {"v": 41.5},
      "dsc":
          "Viande de boeuf dressée en étages garni de légumes sautés et de fromage fondu, servi avec du riz et des frites",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fplat-mille-feuille-veau-ch437goi91hhfq7o3qa0.jpg?alt=media&token=3a8c3905-f20b-4896-b02f-80cdd2fc5511",
    },
    "tps-frites": {
      "nam": "Assiette de frites",
      "prc": {"v": 9.5},
      "dsc": "servie avec trois sauces",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftps-frites-chp6ts8gphp0ftuq81cg.jpg?alt=media&token=cfc4abd2-be9c-4f97-9ac7-77fa9195fc30",
    },
    "tps-potatoes-tartare": {
      "nam": "Potatoes",
      "prc": {"v": 11.5},
      "dsc": "sauce tartare",
    },
    "tps-crispy-tender": {
      "nam": "Crispy tender",
      "prc": {"v": 17.5},
      "dsc": "8 pièces",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcrispy_tenders.webp?alt=media&token=37cdd7af-ec07-45c4-83bb-69347246b6cd",
    },
    "tps-wings": {
      "nam": "Chicken wings",
      "prc": {"v": 17.5},
      "dsc": "8 pièces, sauce aigre douce",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftapas_chicken_wings.webp?alt=media&token=d32a6505-8396-4c7b-9d59-ec2afee1fd03",
    },
    "tps-bacon": {
      "nam": "Bacon fries",
      "prc": {"v": 16.5},
      "dsc": "Frite, sauce cheddar, bacon",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2F04.webp?alt=media&token=2cbc933e-f2bc-48fc-b4ac-2f6faf80ef97",
    },
    "pates-bianca": {
      "nam": "Bianca",
      "prc": {"v": 22.5},
      "dsc":
          "Sauce blanche, poulet, champignons, tomate cerise, tomate séchées, basilic frais",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpates-bianca-ch4a2sgq1pqa45keft7g.jpg?alt=media&token=e5a2e248-7c47-45cf-bd61-ff01864c3194",
    },
    "pates-gambretti": {
      "nam": "Pesto Gambretti",
      "prc": {"v": 28.5},
      "dsc": "Sauce pesto, chevrettes, pignons",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpasta_gambretti.webp?alt=media&token=7b78b3f0-7435-479e-a0db-b20c23539c9f",
    },
    "pates-cheese": {
      "nam": "Quatre fromages",
      "prc": {"v": 24.5},
      "dsc":
          "Sauce blanche, tomate cerise, tomate séchée, basilic frais, cheddar, gorgonzola, parmesan, gruyère",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpasta_cheese.webp?alt=media&token=4ff1c578-6999-4c6f-ada0-65cfb5da488d",
    },
    "pates-putanesca": {
      "nam": "Putanesca",
      "prc": {"v": 21.5},
      "dsc":
          "Sauce tomate, tomate cerise, basilic frais, capres, piment de cayenne, thon, olive",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpates-putanesca-cht73gh1hp27gd94ps20.jpg?alt=media&token=7311be3b-6497-474c-aa72-919be14a0b95",
    },
    "pates-bolognese": {
      "nam": "Bolognese",
      "prc": {"v": 23.5},
      "dsc":
          "Sauce tomate, tomate cerise, tomate séchée, basilic frais, viande hachée",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpate_bolognaise_lq.jpg?alt=media&token=d58a5fae-777c-4e37-8951-8fb4e113bd49",
    },
    "pates-fruits-mer": {
      "nam": "Fruits de mer",
      "prc": {"v": 32.5},
      "dsc": "Sauce tomate, fruits de mer",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpates_fruits_mer.jpg?alt=media&token=9eda7406-81c0-4696-a9b7-9ed106f40b7c",
    },
    "menu-enfant": {
      "nam": "Menu enfant",
      "prc": {"v": 20},
      "opt": {"soda-options": 0},
      "dsc":
          "1 Cheese burger (chicken, mayo, ketchup, laitue, tomate, fromage), 1 portion frites, 1 boisson gazeuse, pochette surprise",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fmenu_enfant.webp?alt=media&token=01cc42a8-537b-40a3-9db7-dc2d0f7ba53e",
    },
    "tacos": {
      "nam": "🆕 Tacos",
      "dsc":
          "Tous nos tacos auront une sauce fromagère et frittes à l'interieur",
      "opt": {"tacos": 0, "tacos-sauce": 1},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftacos-cme6ab8pa0hprloe0r9g.jpg?alt=media&token=8cb91153-961c-4e38-8812-7823be0db079",
    },
    "omelette": {
      "nam": "Omelette",
      "dsc": "Vegetarienne / Thon / jambon",
      "opt": {"omelette": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fomelette-checs48a1224d50h8ctg.jpg?alt=media&token=dd8a198f-0ea7-4e7d-8b8b-8c1acc12870b",
    },
    "burger": {
      "nam": "Burger",
      "opt": {"burger": 0, "brg-veggies": 1, "brg-sauces": 2},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fburger_double_strike.webp?alt=media&token=8eb18b2d-03d9-4689-bb69-9c8d1c1073da",
    },
    "sandwich": {
      "nam": "Sandwich",
      "opt": {"sandwich": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsandwich-ch9qpv1110pds1oo9igg.jpg?alt=media&token=bcb364a1-b6df-4f82-8089-eb879a14cfef",
    },
    "panini": {
      "nam": "Panini",
      "opt": {"panini": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fpanini-chh87mg8gg8i4k44pc7g.jpg?alt=media&token=ae86cd13-b519-4748-b58b-e2feab61ba4b",
    },
    "crepe-salee": {
      "nam": "Crèpe salée",
      "opt": {"crepe-salee": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcrepe_anglaise.jpg?alt=media&token=b3d9b2b3-cd3d-4591-84c1-82d8268a8877",
    },
    "gaufre-salee": {
      "nam": "Gaufre salée",
      "opt": {"gaufre-salee": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fgaufre_salee.webp?alt=media&token=13689622-4e34-478d-a880-823e2fd90f0a",
    },
    "crepe-sucree": {
      "nam": "Crèpe sucrée",
      "opt": {"crepe-sucree": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcrepe_snickers.jpg?alt=media&token=0d34bcdd-a99f-47b4-942d-ee6feb017d71",
    },
    "gaufre": {
      "nam": "Gaufre",
      "opt": {"gaufre": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_gaufre.webp?alt=media&token=88d63f73-d2bc-461f-876a-39fd6a921ed6",
    },
    "pancake": {
      "nam": "Pancake",
      "opt": {"pancake": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_pancake.webp?alt=media&token=5b5c82b2-252b-4f5c-b239-864670f5582a",
    },
    "dsr-fondant": {
      "nam": "Fondant au chocolat",
      "prc": {"v": 10.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_fondant.jpg?alt=media&token=3faf9995-2287-445f-923f-781791935859",
    },
    "dsr-fondant-pis": {
      "nam": "Fondant pistache",
      "prc": {"v": 12.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr-fondant-pis-cmfg4vgp0a8kqnmgp0v0.jpg?alt=media&token=a932402a-0535-4d5f-8a57-2dbb95bb559d",
    },
    "dsr-cookiepie": {
      "nam": "Cookie Pie",
      "prc": {"v": 9.6},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcookie_pie.webp?alt=media&token=f875b20c-5bf0-4048-9ba8-be0a455b5e5e",
    },
    "dsr-tiramisu": {
      "nam": "Tiramisu",
      "prc": {"v": 11.5},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_tiramisu.jpg?alt=media&token=fea356a7-cd20-4b6b-8e1b-f10c98abfebd",
    },
    "dsr-yaourt-glc": {
      "nam": "Yaourt glacé",
      "prc": {"v": 13.8},
      "opt": {"yaourt-glace": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr-yaourt-glc-chket610q21dkt0qjfpg.jpg?alt=media&token=63235dca-ce02-4140-a5b6-35efb621d2ba",
    },
    "dsr-cheesecake": {
      "nam": "Cheesecake",
      "prc": {"v": 11.5},
      "opt": {"cheesecake": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_cheesecake.webp?alt=media&token=087c825d-6212-4904-81f8-280387ea3335",
    },
    "dsr-san-sebastian": {
      "nam": "Saint Sebastien",
      "prc": {"v": 16.2},
      "opt": {"sansebastian": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fdsr_san_sebastian.webp?alt=media&token=b603f81d-a570-44c0-aa5e-767a7a5fe828",
    },
    "glc-iced-strike": {
      "nam": "Iced strike",
      "dsc":
          "1 Boule chocolat au lait, 1 boule kinder, 1 boule oreo, sauce chocolat blanc, chantilly",
      "prc": {"v": 14.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-iced-strike-ciu20j8oo98cgacc44ng.jpg?alt=media&token=eba58a2a-b91d-4128-bd42-f1b10d45b664",
    },
    "glc-gourmanbowl": {
      "nam": "Gourman Bowl",
      "dsc":
          "2 boules pistache, 1 boule fraise, sauce chocolat blanc, pistache concassés, chantilly",
      "prc": {"v": 15.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-gourmanbowl-ciu20v8oo98cgacc44o0.jpg?alt=media&token=c1030fe4-4a11-4b97-8f67-b9f79db48105",
    },
    "glc-banana-split": {
      "nam": "Banana Split",
      "dsc":
          "1 boule vanille, 1 boule fraise, 1 boule chocolat, banane, nappage chocolat, chantilly",
      "prc": {"v": 15.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-banana-split-ciu214goo98cgacc44og.jpg?alt=media&token=c154c05d-d6f8-4938-8b78-aedb3f598ea0",
    },
    "glc-kids-spare": {
      "nam": "Kid's Spare",
      "dsc": "1 boule chewing gum, 1 boule chocolat, chantilly, bonbons",
      "prc": {"v": 11.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-kids-spare-ciu2188oo98cgacc44p0.jpg?alt=media&token=7494f8a2-7bab-4bd5-ba71-c1af373e590b",
    },
    "glc-bowlnroll": {
      "nam": "L'incontournable Bowl'n'Roll",
      "dsc":
          "1 boules noisette, 1 boule snikers, 1 boule caramel, beurre salé, caramel, noisettes concassées, chantilly",
      "prc": {"v": 16.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fglc-bowlnroll-ciu21c0oo98cgacc44pg.jpg?alt=media&token=02086633-27c3-4d84-addc-9e44086fd719",
    },
    "glc-boule": {
      "nam": "1 Boule de glace",
      "dsc":
          "Kinder / Vanille / Pistache / Chewing-gum / Chocolat / Fraise / Nouga",
      "opt": {"ice-cream": 0},
      "prc": {"v": 4.5},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fboule_glace.webp?alt=media&token=58262400-9396-4724-a117-30e681cef9f0",
    },
    "cafe-espresso": {
      "nam": "Espresso",
      "prc": {"v": 3.8},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe-espresso-chut65pp0129ccifbko0.jpg?alt=media&token=9c495839-885d-4008-b8aa-498a9f9e9b0c",
    },
    "cafe-cappucin": {
      "nam": "Cappucin",
      "prc": {"v": 4.1},
      "opt": {"capuccin": 0, "sirop-cafe": 1},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_capucin.webp?alt=media&token=a55b2301-8d83-4264-b1b0-24e554e686ee",
    },
    "cafe-latte": {
      "nam": "Café Latte",
      "prc": {"v": 4.6},
      "opt": {"latte": 0, "sirop-cafe": 1},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_latte.webp?alt=media&token=fe55eeb6-49fd-4477-be6a-87e7d63f2c71",
    },
    "cafe-americano": {
      "nam": "Americano",
      "prc": {"v": 4},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe-americano-chh5o6gh1h2douthgl70.jpg?alt=media&token=6f16eccc-2202-42b1-a73e-9080290b122a",
    },
    "cafe-cappucino": {
      "nam": "Cappuccino",
      "prc": {"v": 5.5},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcaf_cappuccino.webp?alt=media&token=3eb6f1a4-976d-4d80-bcd7-71a336c627a7",
    },
    "cktl-macchiato": {
      "nam": "Latte Macchiato",
      "opt": {"macchiato": 1, "sirop-cafe": 1},
    },
    "cafe-turc": {
      "nam": "Turc",
      "avl": false,
      "vis": false,
      "prc": {"v": 7},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe_turc.webp?alt=media&token=5d800456-0f13-45e4-b16b-19a527b7518e",
    },
    "cafe-liegois": {
      "nam": "Café Liégois",
      "prc": {"v": 12.8},
    },
    "cafe-verre-lait": {
      "nam": "Verre de lait",
      "prc": {"v": 1.5},
    },
    "cafe-litchi": {
      "nam": "Litchi",
      "prc": {"v": 9.5},
      "opt": {"litchi": 1},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcafe-litchi-chketf90q21dkt0qjfq0.jpg?alt=media&token=488112a4-54cb-4dde-933b-ef0ab2b866e8",
    },
    "nespresso-espresso": {
      "nam": "Nespresso Espresso",
      "prc": {"v": 6.2},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
    },
    "nespresso-capucin": {
      "nam": "Nespresso Cappucin",
      "prc": {"v": 6.5},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
    },
    "nespresso-americano": {
      "nam": "Nespresso Americano",
      "prc": {"v": 6.8},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
    },
    "nespresso-creme": {
      "nam": "Nespresso café crème",
      "prc": {"v": 7},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
    },
    "nespresso-cappuccino": {
      "nam": "Nespresso Cappuccino",
      "prc": {"v": 7.5},
      "opt": {"sirop-cafe": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fnespresso-cappuccino-ch43eegi91hhfq7o3qcg.jpg?alt=media&token=607073c7-277c-4fb7-9c7e-4f62aedb7d0d",
    },
    "cktl-highshakes": {
      "nam": "HighShake",
      "opt": {"highshake": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fhighshake_choco.jpg?alt=media&token=fd1e6dfe-80ed-40dc-987a-0feeca7beed4",
    },
    "cktl-smoothies": {
      "nam": "Smoothie",
      "opt": {"smoothie": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcktl_smoothie.webp?alt=media&token=427f8aaf-8291-4871-8ac4-2e6e1cc725d2",
    },
    "cktl-mojito": {
      "nam": "Mojito",
      "opt": {"mojito": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fcktl_mojito_2.webp?alt=media&token=04229026-b3af-424b-aace-080df35aee8f",
    },
    "cktl-frappuccino": {
      "nam": "Frappuccino",
      "opt": {"frappuccino": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ffrappuccino.webp?alt=media&token=a4bab529-abe0-43b4-b83b-c56b952f8edf",
    },
    "soft-soda": {
      "nam": "Soda",
      "prc": {"v": 4.3},
      "opt": {"soda-options": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGAS-GolfBrauSousse%2FmenuImages%2Fsoda.webp?alt=media&token=83954988-d499-4468-a590-21773de28682",
    },
    "soft-citronnade": {
      "nam": "Citronnade",
      "prc": {"v": 7},
      "opt": {"citronnade": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsoft-citronnade-checs90a1224d50h8cu0.jpg?alt=media&token=5bf77b4e-0b70-42c0-bd08-6b24a4a9dfab",
    },
    "soft-jus": {
      "nam": "Jus",
      "opt": {"jus": 0, "sirop-jus": 1},
      "dsc":
          "Fraise / Orange / Banane / Banane & Fraise / Full Power / Bowl'n'Roll",
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fjus_bnr.webp?alt=media&token=77eafae8-cf16-450a-a4cc-00496f2d06ed",
    },
    "soft-eau-0l5": {
      "nam": "Eau 0.5L",
      "prc": {"v": 2.3},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fsoft-eau-0l5-chut771p0129ccifbkog.jpg?alt=media&token=99abd13f-c245-4b6d-849c-3aff3860d8b6",
    },
    "soft-eau-1l": {
      "nam": "Eau 1L",
      "prc": {"v": 3.5},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2Fgeneric-assets%2FmenuImages%2Feau_mira.webp?alt=media&token=63b42a63-6184-4854-8dc7-b3028a6025eb",
    },
    "soft-garci": {
      "nam": "Eau gazifiée",
      "prc": {"v": 3.8},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2Fgeneric-assets%2FmenuImages%2Feau_garci.webp?alt=media&token=3140d6e6-7360-464d-8436-e89e9a2c532c",
    },
    "soft-energy": {
      "nam": "Energy drink",
      "prc": {"v": 8},
      "opt": {"energy-options": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2Fgeneric-assets%2FmenuImages%2Fshark_redbull.webp?alt=media&token=c2b6a3c6-cfe2-49b0-a509-9461c0712d73",
    },
    "soft-iced-tea": {
      "nam": "Lipton Iced Tea",
      "prc": {"v": 9.8},
      "opt": {"lipton-iced-tea": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Flipton-ice-tea.webp?alt=media&token=5612bed0-eb44-40f4-b51e-5209b2120996",
    },
    "hot-choco": {
      "nam": "Chocolat Chaud",
      "opt": {"hot-choco": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fhot-choco-cme57qog9go3tgcjtfa0.jpg?alt=media&token=b1dae334-455b-48f9-8e05-3263cea2e807",
    },
    "hot-choco-milk": {
      "nam": "Chocolat au lait",
      "prc": {"v": 4.6},
    },
    "the-infusion": {
      "nam": "Thé infusion",
      "prc": {"v": 4.7},
      "opt": {"infusion-gout": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Fthe-infusion-chg1p5h1990bnhn428k0.jpg?alt=media&token=27b5c31d-ac6c-40a9-91d8-5a46d4f9acdb",
    },
    "tea": {
      "nam": "Thé",
      "opt": {"tea": 0},
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftea.webp?alt=media&token=812fe249-184a-4c99-bed9-1c502a1cff7e",
    },
    "the-menthe": {
      "nam": "Thé à la menthe",
      "prc": {
        "v": 3.5,
      },
    },
    "the-amandes": {
      "nam": "Thé aux amandes",
      "prc": {
        "v": 8.8,
      },
      "img":
          "https://firebasestorage.googleapis.com/v0/b/servini-sol.appspot.com/o/businessAssets%2FGalleria-BowlNRoll%2FmenuImages%2Ftea.webp?alt=media&token=812fe249-184a-4c99-bed9-1c502a1cff7e",
    },
    "the-pignons": {
      "nam": "Thé aux pignons",
      "prc": {
        "v": 10.5,
      },
    },
    "the-bowlnroll": {
      "nam": "Thé Bowl'n'Roll",
      "prc": {"v": 17.5},
      "dsc": "Amandes, pignons, noisettes",
    },
    "oml-vegetarienne": {
      "nam": "Omelette végétarienne",
      "prc": {"v": 13.5},
      "dsc":
          "Oignon, champignon, poivron rouge, poivron vert, tomate, fromage, servie avec une salade et des frites",
    },
    "oml-thon": {
      "nam": "Omelette Thon",
      "prc": {"v": 14.5},
      "dsc": "Thon, fromage, servie avec une salade et des frites",
    },
    "oml-jambon": {
      "nam": "Omelette jambon",
      "prc": {"v": 14.5},
      "dsc": "Jambon, fromage, servie avec une salade et des frites",
    }
  },
  "options": {
    "cui-viande": {
      "nam": "Cuisson viande",
      "def": ["vnd-a-point"],
      "chs": {
        "vnd-bleu": 0,
        "vnd-saignant": 1,
        "vnd-a-point": 2,
        "vnd-cuit": 3,
        "vnd-bien-cuit": 4
      }
    },
    "soda-options": {
      "nam": "Choix Soda",
      "def": ["soda-cola"],
      "chs": {
        "soda-cola": 0,
        "soda-zero": 1,
        "soda-fanta": 2,
        "soda-orangina": 3,
        "soda-boga": 4,
        "soda-apla": 5,
        "soda-boga-m": 6,
        "soda-boga-l": 7,
        "soda-tonic": 8,
        "soda-pepsi": 9,
        "soda-schweppes-agr": 10,
        "soda-schweppes-gold": 11,
        "soda-schweppes-pomegranate": 12,
        "soda-schweppes-peach": 13,
        "soda-schweppes-lemon-mint": 14,
        "soda-7up": 15,
        "soda-sprite": 16,
      }
    },
    "soda-BACKUP-options": {
      "nam": "Choix Soda",
      "def": ["soda-cola"],
      "chs": {
        "soda-cola": 0,
        "soda-zero": 1,
        "soda-fanta": 2,
        "soda-orangina": 3,
        "soda-boga": 4,
        "soda-boga-m": 5,
        "soda-boga-l": 6,
        "soda-cidre": 7,
        "soda-apla": 8,
        "soda-tonic": 9,
        "soda-pepsi": 10,
        "soda-schweppes-lemon": 11,
        "soda-schweppes-agr": 12,
        "soda-schweppes-gold": 13,
        "soda-schweppes-pomegranate": 14,
        "soda-schweppes-peach": 15,
        "soda-schweppes-lemon-mint": 16,
        "soda-7up": 17,
      }
    },
    "energy-options": {
      "nam": "Choix Energy drink",
      "def": ["energy-shark"],
      "chs": {
        "energy-shark": 0,
        "energy-bull": 1,
      }
    },
    "brg-veggies": {
      "nam": "Préférence legumes",
      "max": 4,
      "chs": {
        "veggie-cornichons": 0,
        "veggie-oignons-caramelises": 1,
        "veggie-laitue": 1,
        "veggie-tomates": 3
      }
    },
    "brg-sauces": {
      "nam": "Préférence sauces",
      "max": 3,
      "chs": {
        "sauce-mayo": 0,
        "sauce-ketchup": 1,
        "sauce-bbq": 2,
        "sauce-tartare": 3,
        "sauce-chili": 4,
      }
    },
    "macchiato": {
      "nam": "Choix Latte Macchiato",
      "def": ["macchiato-vanilla"],
      "chs": {
        "macchiato-vanilla": 0,
        "macchiato-caramel": 1,
        "macchiato-noisette": 02,
        "macchiato-choco": 03
      }
    },
    "highshake": {
      "nam": "Choix HighShake",
      "def": ["highshake-vanille"],
      "chs": {
        "highshake-vanille": 0,
        "highshake-popcorn": 01,
        "highshake-fraise": 02,
        "highshake-banane": 03,
        "highshake-cookies": 04,
        "highshake-oreo": 05,
        "highshake-caramel": 06,
        "highshake-kinder": 07,
        "highshake-speculoos": 08,
        "highshake-rainbow": 09,
        "highshake-bowlnroll": 10,
      }
    },
    "smoothie": {
      "nam": "Choix Smoothie",
      "def": ["smoothie-green"],
      "chs": {
        "smoothie-green": 0,
        "smoothie-paradise": 01,
        "smoothie-pink": 02,
        "smoothie-coco": 03
      }
    },
    "mojito": {
      "nam": "Choix Mojito",
      "def": ["mojito-virgin"],
      "chs": {
        "mojito-virgin": 0,
        "mojito-kiwi": 01,
        "mojito-red": 02,
        "mojito-blue": 03,
        "mojito-galaxy": 04,
        "mojito-energy": 05,
        "mojito-granite": 06,
        "mojito-healthy": 07,
      }
    },
    "frappuccino": {
      "nam": "Choix Frappuccino",
      "def": ["frappuccino-caramel"],
      "chs": {
        "frappuccino-caramel": 0,
        "frappuccino-vanille": 01,
        "frappuccino-nutella": 02,
      }
    },
    "burger": {
      "nam": "Choix Burger",
      "def": ["brg-classic"],
      "chs": {
        "brg-chicken-cheese": 0,
        "brg-classic": 01,
        "brg-bowlnroll": 02,
        "brg-bacon": 03,
        "brg-strike": 04,
        "brg-double-strike": 05
      }
    },
    "sandwich": {
      "nam": "Choix Sandwich",
      "def": ["sdw-simple"],
      "chs": {
        "sdw-simple": 0,
        "sdw-tunisien": 01,
        "sdw-pollo": 02,
        "sdw-mexicain": 03,
        "sdw-crunchy": 04,
      }
    },
    "panini": {
      "nam": "Choix Panini",
      "def": ["pnn-thon"],
      "chs": {
        "pnn-thon": 0,
        "pnn-jambon": 01,
        "pnn-bowlnroll": 02,
      }
    },
    "crepe-salee": {
      "nam": "Choix Crèpe salée",
      "def": ["crp-classique"],
      "chs": {
        "crp-classique": 0,
        "crp-tunisienne": 01,
        "crp-sicilienne": 02,
        "crp-anglaise": 03,
        "crp-bowlnroll": 04,
      }
    },
    "gaufre-salee": {
      "nam": "Choix Gaufre salée",
      "def": ["gfr-escalope"],
      "chs": {
        "gfr-escalope": 0,
        "gfr-thon": 01,
        "gfr-jambon": 02,
      }
    },
    "crepe-sucree": {
      "nam": "Choix Crèpe surcrée",
      "def": ["crp-nutella"],
      "chs": {
        "crp-nutella": 0,
        "crp-amandine": 01,
        "crp-speculoos": 02,
        "crp-snickers": 03,
        "crp-banana": 04,
        "crp-ferrero": 05,
        "crp-oreo": 06,
        "crp-kinder": 07,
        "crp-bnr": 08
      }
    },
    "gaufre": {
      "nam": "Choix Gaufre",
      "def": ["gfr-nutella"],
      "chs": {
        "gfr-nutella": 0,
        "gfr-liegeoise": 01,
        "gfr-belge": 02,
        "gfr-speculoos": 03,
      }
    },
    "pancake": {
      "nam": "Choix Pancake",
      "def": ["pnck-choco"],
      "chs": {
        "pnck-choco": 0,
        "pnck-caramel": 01,
        "pnck-bowlnroll": 02,
      }
    },
    "latte": {
      "nam": "Choix crème",
      "min": 0,
      "chs": {"grand-latte": 0}
    },
    "capuccin": {
      "nam": "Choix cappucin",
      "min": 0,
      "chs": {"grand-tasse": 0}
    },
    "hot-choco": {
      "nam": "Choix chocolat chaud",
      "def": ["hotchoc-simpl"],
      "chs": {
        "hotchoc-simpl": 0,
        "chantilly-fruits": 01,
        "chantilly": 02,
        "fruits-secs": 03,
        "hc-kinder": 04,
        "hc-oreo": 05,
      }
    },
    "citronnade": {
      "nam": "Suppléments",
      "min": 0,
      "chs": {"cit-amandes": 0}
    },
    "jus": {
      "nam": "Choix jus",
      "def": ["jus-fraise"],
      "chs": {
        "jus-fraise": 0,
        "jus-orange": 01,
        "jus-banane": 02,
        "jus-fraise-banane": 03,
        "jus-full-power": 04,
        "jus-bowlnroll": 05,
      }
    },
    "lipton-iced-tea": {
      "nam": "Choix arôme",
      "def": ["lipton-peche"],
      "chs": {
        "lipton-menthe": 0,
        "lipton-peche": 01,
        "lipton-citron": 02,
        "lipton-lemonty": 03,
        "lipton-watermelon": 04,
        "lipton-framboise": 05,
      }
    },
    "cheesecake": {
      "nam": "Choix garniture",
      "def": ["cheesecake-speculoos"],
      "chs": {
        "cheesecake-oreo": 0,
        "cheesecake-speculoos": 01,
        "sansebastian-nutella": 02,
      }
    },
    "sansebastian": {
      "nam": "Choix garniture",
      "def": ["sansebastian-nutella"],
      "chs": {
        "sansebastian-fraise": 0,
        "sansebastian-nutella": 01,
        "sansebastian-nutella-fruits-secs": 02
      }
    },
    "sirop-cafe": {
      "nam": "Supplément sirop",
      "min": 0,
      "chs": {
        "sirop-noisette": 0,
        "sirop-caramel": 01,
        "sirop-vanille": 02,
        "sirop-white-choco": 03,
        "sirop-speculoos": 04,
        "sirop-cookies": 05
      }
    },
    "sirop-jus": {
      "nam": "Supplément sirop",
      "min": 0,
      "chs": {
        "sirop-menthe": 0,
        "sirop-grenadine": 01,
        "sirop-framboise": 02,
        "sirop-citron-vert": 03,
        "sirop-curacao": 04,
      }
    },
    "infusion-gout": {
      "nam": "Choix arôme",
      "def": ["infusion-vert"],
      "chs": {
        "infusion-citron": 0,
        "infusion-vert": 01,
        "infusion-rouge": 02,
        "infusion-noir": 03,
        "infusion-verveine": 04,
      }
    },
    "mini-pzz": {
      "nam": "Suppléments",
      "min": 0,
      "max": 3,
      "chs": {
        "pzz-mini-thon": 0,
        "pzz-mini-champ": 01,
        "pzz-mini-legumes": 02,
        "pzz-mini-escalope": 03,
        "pzz-mini-jambon": 04,
        "pzz-mini-pepperoni": 05
      }
    },
    "chicha": {
      "nam": "Choix chicha",
      "def": ["chicha-raisin"],
      "chs": {
        "chicha-raisin": 0,
        "chicha-pomme": 01,
        "chicha-menthe": 02,
        "chicha-love": 03,
        "chicha-monkey": 04,
        "chicha-speciale": 05,
        "chicha-bowl": 06,
      }
    },
    "tea": {
      "nam": "Choix thé",
      "def": ["tea-menthe"],
      "chs": {
        "tea-menthe": 0,
        "tea-amandes": 01,
        "tea-pignons": 02,
        "tea-bowl": 03,
      }
    },
    "omelette": {
      "nam": "Choix omelette",
      "def": ["oml-thon"],
      "chs": {
        "oml-vegetarienne": 0,
        "oml-thon": 01,
        "oml-jambon": 02,
      }
    },
    "yaourt-glace": {
      "nam": "Choix parfum",
      "def": ["yg-fraise"],
      "chs": {
        "yg-peche": 0,
        "yg-fraise": 01,
        "yg-ananas": 02,
      }
    },
    "litchi": {
      "nam": "Supplément",
      "min": 0,
      "chs": {"ltch-cafe": 0}
    },
    "ice-cream": {
      "nam": "Choix parfum",
      "def": ["ic-vanille"],
      "chs": {
        "ic-kinder": 0,
        "ic-vanille": 01,
        "ic-pistache": 02,
        "ic-chewinggum": 03,
        "ic-chocolat": 04,
        "ic-fraise": 05,
        "ic-nouga": 06,
      }
    },
    "tacos": {
      "nam": "Choix Tacos",
      "def": ["tcs-escalope"],
      "chs": {
        "tcs-escalope": 0,
        "tcs-escalope-p": 01,
        "tcs-cordon": 02,
        "tcs-mrgz": 03,
        "tcs-viande": 04,
      }
    },
    "tacos-sauce": {
      "nam": "Choix sauce",
      "min": 0,
      "max": 3,
      "chs": {
        "tcs-s-alg": 0,
        "tcs-s-haris": 01,
        "tcs-s-mayo": 02,
        "tcs-s-ktch": 03,
        "tcs-s-bbq": 04,
        "tcs-s-sam": 05,
        "tcs-s-pesto": 06,
        "tcs-s-ail": 07,
      }
    }
  },
  "choices": {
    "tcs-escalope": {
      "nam": "Escalope grillé",
      "prc": {"v": 15.5}
    },
    "tcs-escalope-p": {
      "nam": "Escalope panée",
      "prc": {"v": 15.9}
    },
    "tcs-cordon": {
      "nam": "Cordon bleu",
      "prc": {"v": 16.3}
    },
    "tcs-mrgz": {
      "nam": "Merguez",
      "prc": {"v": 16.6}
    },
    "tcs-viande": {
      "nam": "Viande hachée",
      "prc": {"v": 19.9}
    },
    "tcs-s-alg": {"nam": "Sauce algérienne"},
    "tcs-s-haris": {"nam": "Harissa"},
    "tcs-s-mayo": {"nam": "Mayonnaise"},
    "tcs-s-ktch": {"nam": "Ketchup"},
    "tcs-s-bbq": {"nam": "Sauce Barbeque"},
    "tcs-s-sam": {"nam": "Sauce samurai"},
    "tcs-s-pesto": {"nam": "Sauce pesto"},
    "tcs-s-ail": {"nam": "Sauce à l'ail"},
    "ic-kinder": {"nam": "Kinder"},
    "ic-vanille": {"nam": "Vanille"},
    "ic-pistache": {"nam": "Pistache"},
    "ic-chewinggum": {"nam": "Chewing-Gum"},
    "ic-chocolat": {"nam": "Chocolat"},
    "ic-fraise": {"nam": "Fraise"},
    "ic-nouga": {"nam": "Nouga"},
    "gfr-escalope": {
      "nam": "Gaufre Escalope",
      "prc": {"v": 17},
      "dsc": "Escalope, fromage, harissa, pesto"
    },
    "gfr-thon": {
      "nam": "Gaufre thon",
      "prc": {"v": 14},
      "dsc": "Thon, fromage, harissa"
    },
    "gfr-jambon": {
      "nam": "Gaufre jambon",
      "prc": {"v": 14.5},
      "dsc": "Jambon fumé, fromage, harissa"
    },
    "ltch-cafe": {
      "nam": "Café express",
      "prc": {"v": 3.8}
    },
    "yg-peche": {"nam": "Pêche"},
    "yg-fraise": {"nam": "Fraise"},
    "yg-ananas": {"nam": "Ananas"},
    "oml-vegetarienne": {
      "nam": "Omelette végétarienne",
      "prc": {"v": 13.5},
      "dsc":
          "Oignon, champignon, poivron rouge, poivron vert, tomate, fromage, servie avec une salade et des frites"
    },
    "oml-thon": {
      "nam": "Omelette Thon",
      "prc": {"v": 14.5},
      "dsc": "Thon, fromage, servie avec une salade et des frites"
    },
    "oml-jambon": {
      "nam": "Omelette jambon",
      "prc": {"v": 14.5},
      "dsc": "Jambon, fromage, servie avec une salade et des frites"
    },
    "tea-menthe": {
      "nam": "Thé à la menthe",
      "prc": {"v": 3.5}
    },
    "tea-amandes": {
      "nam": "Thé aux amandes",
      "prc": {"v": 8.8}
    },
    "tea-pignons": {
      "nam": "Thé aux pignons",
      "prc": {"v": 10.5}
    },
    "tea-bowl": {
      "nam": "Thé Bowl'n'Roll",
      "dsc": "Amandes, pignons, noisettes",
      "prc": {"v": 17.5}
    },
    "chicha-raisin": {
      "nam": "Fakher raisin",
      "prc": {"v": 16.5}
    },
    "chicha-pomme": {
      "nam": "Fakher pomme",
      "prc": {"v": 16.5}
    },
    "chicha-menthe": {
      "nam": "Fakher menthe",
      "prc": {"v": 16.5}
    },
    "chicha-love": {
      "nam": "Love",
      "prc": {"v": 18.5}
    },
    "chicha-monkey": {
      "nam": "Sheikh Monkey",
      "prc": {"v": 18.5}
    },
    "chicha-speciale": {
      "nam": "Spéciale",
      "dsc": "avec glaçons",
      "prc": {"v": 20.5}
    },
    "chicha-bowl": {
      "nam": "Bowl'n'Roll",
      "dsc": "avec glaçons + assiette de fruits",
      "prc": {"v": 24.5}
    },
    "pzz-mini-thon": {
      "nam": "Thon",
      "prc": {"v": 4}
    },
    "pzz-mini-champ": {
      "nam": "Champignons",
      "prc": {"v": 4}
    },
    "pzz-mini-legumes": {
      "nam": "Légumes",
      "prc": {"v": 3}
    },
    "pzz-mini-escalope": {
      "nam": "Escalope",
      "prc": {"v": 6}
    },
    "pzz-mini-jambon": {
      "nam": "Jambon",
      "prc": {"v": 4}
    },
    "pzz-mini-pepperoni": {
      "nam": "Pepperoni",
      "prc": {"v": 6}
    },
    "infusion-citron": {"nam": "Citron"},
    "infusion-vert": {"nam": "Vert à la menthe"},
    "infusion-rouge": {"nam": "Fruits rouges"},
    "infusion-noir": {"nam": "Black Tea"},
    "infusion-verveine": {"nam": "Verveine"},
    "sirop-none": {"nam": "Aucun sirop"},
    "sirop-noisette": {
      "nam": "Sirop Noisette",
      "prc": {"v": 4}
    },
    "sirop-caramel": {
      "nam": "Sirop Caramel",
      "prc": {"v": 4}
    },
    "sirop-vanille": {
      "nam": "Sirop Vanille",
      "prc": {"v": 4}
    },
    "sirop-white-choco": {
      "nam": "Sirop Chocolat blanc",
      "prc": {"v": 4}
    },
    "sirop-speculoos": {
      "nam": "Sirop Speculoos",
      "prc": {"v": 4}
    },
    "sirop-cookies": {
      "nam": "Sirop Cookies",
      "prc": {"v": 4}
    },
    "sirop-menthe": {
      "nam": "Sirop Menthe",
      "prc": {"v": 3}
    },
    "sirop-grenadine": {
      "nam": "Sirop Grenadine",
      "prc": {"v": 3}
    },
    "sirop-framboise": {
      "nam": "Sirop Framboise",
      "prc": {"v": 4}
    },
    "sirop-citron-vert": {
      "nam": "Sirop Citron vert",
      "prc": {"v": 4}
    },
    "sirop-curacao": {
      "nam": "Sirop Curaçao blue",
      "prc": {"v": 4}
    },
    "sansebastian-rouge": {"nam": "Fruits rouges"},
    "sansebastian-fraise": {"nam": "Coulie de fraise"},
    "sansebastian-nutella": {"nam": "Nutella"},
    "sansebastian-nutella-fruits-secs": {
      "nam": "Nutella & Fruits secs",
      "prc": {"v": 3.4}
    },
    "cheesecake-oreo": {"nam": "Oreo"},
    "cheesecake-speculoos": {"nam": "Speculoos"},
    "lipton-menthe": {"nam": "Menthe"},
    "lipton-peche": {"nam": "Pêche"},
    "lipton-lemonty": {"nam": "Citron vert menthe"},
    "lipton-watermelon": {"nam": "Pastèque menthe"},
    "lipton-framboise": {"nam": "Framboise"},
    "lipton-citron": {"nam": "Citron"},
    "no-supp": {"nam": "Sans supplément"},
    "jus-fraise": {
      "nam": "Fraise",
      "prc": {"v": 8.3}
    },
    "jus-orange": {
      "nam": "Orange",
      "prc": {"v": 8.5}
    },
    "jus-banane": {
      "nam": "Banane",
      "prc": {"v": 9.3}
    },
    "jus-fraise-banane": {
      "nam": "Fraise & Banane",
      "prc": {"v": 9.3}
    },
    "jus-full-power": {
      "nam": "Full Power",
      "dsc": "Dattes, Banane",
      "prc": {"v": 10.2}
    },
    "jus-bowlnroll": {
      "nam": "Bowl'n'Roll",
      "dsc": "Dattes, Banane, fruits secs",
      "prc": {"v": 15.2}
    },
    "cit-amandes": {
      "nam": "Amandes",
      "prc": {"v": 2.3}
    },
    "hotchoc-simpl": {
      "nam": "Simple",
      "prc": {"v": 7.5}
    },
    "chantilly-fruits": {
      "nam": "Chantilly & fruits secs",
      "prc": {"v": 15.5}
    },
    "chantilly": {
      "nam": "Chantilly",
      "prc": {"v": 9.5}
    },
    "fruits-secs": {
      "nam": "Fruits secs",
      "prc": {"v": 13.5}
    },
    "hc-kinder": {
      "nam": "Kinder",
      "prc": {"v": 11.2}
    },
    "hc-oreo": {
      "nam": "Oreo",
      "prc": {"v": 11.2}
    },
    "grand-latte": {
      "nam": "Grand crème",
      "prc": {"v": 0.5}
    },
    "grand-tasse": {
      "nam": "Grand tasse",
      "prc": {"v": 0.5}
    },
    "soda-cola": {"nam": "Coca cola"},
    "soda-cola-33": {
      "nam": "Coca cola 33cl",
      "prc": {"v": 1}
    },
    "soda-zero": {"nam": "Coca zero"},
    "soda-fanta": {"nam": "Fanta"},
    "soda-boga": {"nam": "Boga lemon"},
    "soda-boga-m": {"nam": "Boga Menthe"},
    "soda-boga-l": {"nam": "Boga Light"},
    "soda-cidre": {"nam": "Boga Cidre"},
    "soda-apla": {"nam": "Apla"},
    "soda-sprite": {"nam": "Sprite"},
    "soda-orangina": {"nam": "Orangina"},
    "soda-tonic": {"nam": "Schweppes Tonic"},
    "soda-schweppes-lemon": {"nam": "Schweppes Lemon"},
    "soda-schweppes-agr": {"nam": "Schweppes Agrumes"},
    "soda-schweppes-gold": {
      "nam": "Schweppes Gold",
      "dsc": "Pineapple",
      "prc": {"v": 0.5}
    },
    "soda-schweppes-pomegranate": {
      "nam": "Schweppes Pomegranate",
      "prc": {"v": 0.5}
    },
    "soda-schweppes-peach": {
      "nam": "Schweppes Peach",
      "prc": {"v": 0.5}
    },
    "soda-schweppes-lemon-mint": {
      "nam": "Schweppes Lemon Mint",
      "prc": {"v": 0.5}
    },
    "soda-7up": {
      "nam": "7 UP",
      "prc": {"v": 0.5}
    },
    "soda-fanta-lemon": {"nam": "Fanta Lemon"},
    "soda-pepsi": {
      "nam": "Pepsi",
      "prc": {"v": 0.7}
    },
    "energy-shark": {"nam": "Shark"},
    "energy-bull": {"nam": "Red bull"},
    "vnd-bleu": {"nam": "Bleu"},
    "vnd-saignant": {"nam": "Saignant"},
    "vnd-a-point": {"nam": "A point"},
    "vnd-cuit": {"nam": "Cuit"},
    "vnd-bien-cuit": {"nam": "Bien cuit"},
    "veggie-cornichons": {"nam": "Sans Cornichons"},
    "veggie-oignons-caramelises": {"nam": "Sans Oignons caramélisés"},
    "veggie-laitue": {"nam": "Sans Laitue"},
    "veggie-tomates": {"nam": "Sans Tomate"},
    "sauce-mayo": {"nam": "Mayonnaise"},
    "sauce-ketchup": {"nam": "Ketchup"},
    "sauce-bbq": {"nam": "Barbecue"},
    "sauce-tartare": {"nam": "Sauce Tartare"},
    "sauce-chili": {"nam": "Sauce Chili"},
    "macchiato-vanilla": {
      "nam": "Vanille",
      "prc": {"v": 9.5}
    },
    "macchiato-caramel": {
      "nam": "Caramel",
      "prc": {"v": 9.5}
    },
    "macchiato-noisette": {
      "nam": "Noisette",
      "prc": {"v": 9.5}
    },
    "macchiato-choco": {
      "nam": "Chocolat blanc",
      "prc": {"v": 10.5}
    },
    "highshake-vanille": {
      "nam": "Vanille",
      "prc": {"v": 12.5}
    },
    "highshake-fraise": {
      "nam": "Fraise",
      "prc": {"v": 12.5}
    },
    "highshake-banane": {
      "nam": "Banane",
      "prc": {"v": 12.5}
    },
    "highshake-cookies": {
      "nam": "Cookies",
      "prc": {"v": 14.5}
    },
    "highshake-popcorn": {
      "nam": "Popcorn",
      "dsc": "Caramel, popcorn",
      "prc": {"v": 14.5}
    },
    "highshake-oreo": {
      "nam": "Oreo",
      "prc": {"v": 14.5}
    },
    "highshake-caramel": {
      "nam": "Caramel",
      "prc": {"v": 14.5}
    },
    "highshake-kinder": {
      "nam": "Kinder",
      "prc": {"v": 14.8}
    },
    "highshake-speculoos": {
      "nam": "Speculoos",
      "prc": {"v": 14.8}
    },
    "highshake-rainbow": {
      "nam": "Rainbow",
      "prc": {"v": 14.8}
    },
    "highshake-bowlnroll": {
      "nam": "Bowl'N'Roll",
      "prc": {"v": 17.5},
      "dsc": "Highshake caramel servi avec un morceau de cheesecake"
    },
    "smoothie-green": {
      "nam": "Green moon Smoothie",
      "prc": {"v": 11.5},
      "dsc": "Pomme, Concombre, Citron, Menthe"
    },
    "smoothie-paradise": {
      "nam": "Paradise Smoothie",
      "prc": {"v": 11.5},
      "dsc": "Mangue, pêche, ananas"
    },
    "smoothie-pink": {
      "nam": "Pink Smoothie",
      "prc": {"v": 11.5},
      "dsc": "Fraise, banane"
    },
    "smoothie-coco": {
      "nam": "Coco Smoothie",
      "prc": {"v": 11.5},
      "dsc": "Ananas, Noix de coco"
    },
    "mojito-granite": {
      "nam": "Mojito granite",
      "prc": {"v": 13.5},
      "dsc": "Schweppes tonic, pêche, menthe"
    },
    "mojito-healthy": {
      "nam": "Mojito Healthy",
      "prc": {"v": 12},
      "dsc": "Basilic, canelle, gingembre, menthe"
    },
    "mojito-virgin": {
      "nam": "Virgin Mojito",
      "prc": {"v": 10.5}
    },
    "mojito-kiwi": {
      "nam": "Kiwi Mojito",
      "prc": {"v": 13}
    },
    "mojito-red": {
      "nam": "Red Mojito",
      "prc": {"v": 11.5}
    },
    "mojito-blue": {
      "nam": "Blue Mojito",
      "prc": {"v": 11.5}
    },
    "mojito-galaxy": {
      "nam": "Galaxy Mojito",
      "prc": {"v": 12.5}
    },
    "mojito-energy": {
      "nam": "Energetic Mojito",
      "prc": {"v": 16.8}
    },
    "frappuccino-caramel": {
      "nam": "Caramel",
      "prc": {"v": 11.5}
    },
    "frappuccino-vanille": {
      "nam": "Vanille",
      "prc": {"v": 11.5}
    },
    "frappuccino-nutella": {
      "nam": "Nutella",
      "prc": {"v": 12.5}
    },
    "brg-chicken-cheese": {
      "nam": "Le Chicken Cheese",
      "prc": {"v": 18},
      "dsc":
          "Poulet pané, laitue, oignon caramélisé, cheddar, mayonnaise, tomate, cornichons, frites"
    },
    "brg-classic": {
      "nam": "Le Classique",
      "prc": {"v": 19},
      "dsc":
          "Viande hachée, laitue, oignon caramélisé, cheddar, mayonnaise, tomate, cornichons, frites"
    },
    "brg-bowlnroll": {
      "nam": "Le Bowl'n'Roll",
      "prc": {"v": 20},
      "dsc":
          "Viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, oeuf, frites"
    },
    "brg-bacon": {
      "nam": "Le Bacon Burger",
      "prc": {"v": 24},
      "dsc":
          "Viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, bacon, frites"
    },
    "brg-strike": {
      "nam": "Le Strike",
      "prc": {"v": 27},
      "dsc":
          "Viande hachée, poulet pané, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, frites"
    },
    "brg-double-strike": {
      "nam": "Le Double Strike",
      "prc": {"v": 28},
      "dsc":
          "Double viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, frites"
    },
    "brg-crispy-ball": {
      "nam": "Le Crispy ball Burger",
      "prc": {"v": 28.5},
      "dsc":
          "Burger pané, viande hachée, laitue, oignon caramélisé, sauce barbecue, tomate séchée, cornichons, roquette, crème de fromage, frites"
    },
    "sdw-simple": {
      "nam": "Le Simple",
      "prc": {"v": 11.5},
      "dsc":
          "Mayonnaise, harissa, laitue, tomate, jambon, fromage, aubergine sautée"
    },
    "sdw-tunisien": {
      "nam": "Le Tunisien",
      "prc": {"v": 12.5},
      "dsc":
          "Mayonnaise, harissa, laitue, tomate, thon, oeuf, fromage, aubergine sautée"
    },
    "sdw-pollo": {
      "nam": "Al Pollo",
      "prc": {"v": 14.5},
      "dsc":
          "Escalope de poulet, mayo, pesto, tomate, champignons sautés, laitue, fromage, aubergine sautée"
    },
    "sdw-mexicain": {
      "nam": "Le Mexicain",
      "prc": {"v": 15.5},
      "dsc": "Poulet, poivrons, oignons sautés, fromage, sauce chili"
    },
    "sdw-crunchy": {
      "nam": "Le Crunchy",
      "prc": {"v": 16.5},
      "dsc":
          "Poulet pané, tomate, fromage, pesto, champignons sautés, aubergine sautée"
    },
    "pnn-thon": {
      "nam": "Thon",
      "prc": {"v": 11.5},
      "dsc": "Thon, fromage, mayo, frites"
    },
    "pnn-jambon": {
      "nam": "Jambon",
      "prc": {"v": 11.5},
      "dsc": "Jambon, fromage, mayo, frite"
    },
    "pnn-bowlnroll": {
      "nam": "Bowl'n'Roll",
      "prc": {"v": 13.5},
      "dsc": "Thon, jambon fumé, mayo, frites"
    },
    "crp-nutella": {
      "nam": "Nutella",
      "prc": {"v": 11.5},
      "dsc": "Nutella"
    },
    "crp-amandine": {
      "nam": "Amandine",
      "prc": {"v": 12.5},
      "dsc": "Nutella, amande"
    },
    "crp-speculoos": {
      "nam": "Speculoos",
      "prc": {"v": 14.5},
      "dsc": "Nutella, speculoos, caramel beurre salé"
    },
    "crp-snickers": {
      "nam": "Snickers",
      "prc": {"v": 15.5},
      "dsc":
          "Nutella, beurre de cacahuète, caramel beurre salé, snickers, cacahuètes"
    },
    "crp-banana": {
      "nam": "Banana split",
      "prc": {"v": 16.5},
      "dsc": "Nutella, banane, chantilly, boule de glace vanille"
    },
    "crp-ferrero": {
      "nam": "Ferrero Rocher",
      "prc": {"v": 16.5},
      "dsc": "Nutella, Ferrero, noisette, boule de glace chocolat"
    },
    "crp-oreo": {
      "nam": "Oreo",
      "prc": {"v": 16.5},
      "dsc": "Oreo"
    },
    "crp-kinder": {
      "nam": "Kinder",
      "prc": {"v": 17.2},
      "dsc": ""
    },
    "crp-bnr": {
      "nam": "Bowl'N'Roll",
      "prc": {"v": 20.5},
      "dsc": "Kinder, oreo, speculos, nutella et fruits secs"
    },
    "crp-classique": {
      "nam": "Classique",
      "prc": {"v": 11.5},
      "dsc": "Thon fromage"
    },
    "crp-tunisienne": {
      "nam": "Tunisienne",
      "prc": {"v": 12.5},
      "dsc": "Thon, fromage, oeuf"
    },
    "crp-sicilienne": {
      "nam": "Sicilienne",
      "prc": {"v": 13.5},
      "dsc": "Jambon de dinde fumé, fromage, sauce blanche, oignon caramélisé"
    },
    "crp-anglaise": {
      "nam": "Anglaise",
      "prc": {"v": 15.5},
      "dsc": "Bresaola, roquette, fromage, sauce blanche, oignon caramélisé"
    },
    "crp-bowlnroll": {
      "nam": "Bowl'n'Roll",
      "prc": {"v": 16.5},
      "dsc":
          "Poulet curry, fromage, champignons sautés, poivron grillé, oignon caramélisé, sauce blanche"
    },
    "gfr-nutella": {
      "nam": "Nutella",
      "prc": {"v": 12.5},
      "dsc": "Nutella"
    },
    "gfr-liegeoise": {
      "nam": "Liegeoise",
      "prc": {"v": 13.5},
      "dsc": "Nutella"
    },
    "gfr-belge": {
      "nam": "La Belge",
      "prc": {"v": 14.8},
      "dsc": "Nutella, fruits secs, banane"
    },
    "gfr-speculoos": {
      "nam": "Speculoos",
      "prc": {"v": 16.5},
      "dsc": "Nutella, speculoos, pepites de chocolat blanc"
    },
    "pnck-choco": {
      "nam": "Le Choco",
      "prc": {"v": 16.5},
      "dsc": "Nutella, fruit, pepite de chocolat"
    },
    "pnck-caramel": {
      "nam": "Le Choco-Caramel",
      "prc": {"v": 18.5},
      "dsc": "Caramel beurre salé, Nutella"
    },
    "pnck-bowlnroll": {
      "nam": "The Bowl'n'Roll Pancake",
      "prc": {"v": 20.5},
      "dsc":
          "Nutella, speculoos, beurre de cacahuète, pépite de chocolat, boule de glace"
    }
  },
};

OnlineMenu bnr_menu = OnlineMenu.fromMap(bowlnroll_menu);
