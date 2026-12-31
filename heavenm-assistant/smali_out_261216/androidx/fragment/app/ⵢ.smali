.class public Landroidx/fragment/app/ⵢ;
.super Landroidx/fragment/app/ቸ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/fragment/app/ⵢ$ㅌ;,
        Landroidx/fragment/app/ⵢ$ॷ;,
        Landroidx/fragment/app/ⵢ$ڃ;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Landroidx/fragment/app/ቸ;-><init>(Landroid/view/ViewGroup;)V

    .line 2
    .line 3
    .line 4
    return-void
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method


# virtual methods
.method public ҝ(Ljava/util/List;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/\u1278$\u4291;",
            ">;Z)V"
        }
    .end annotation

    .line 1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    move-object v6, v1

    .line 7
    move-object v7, v6

    .line 8
    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v8, 0x1

    .line 13
    if-eqz v1, :cond_44

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Landroidx/fragment/app/ቸ$䊑;

    .line 20
    .line 21
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    .line 26
    .line 27
    invoke-static {v2}, Landroidx/fragment/app/ቸ$䊑$ⵢ;->䊑(Landroid/view/View;)Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    sget-object v3, Landroidx/fragment/app/ⵢ$ᝠ;->ᝠ:[I

    .line 32
    .line 33
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ$䊑;->䊑()Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    aget v3, v3, v4

    .line 42
    .line 43
    if-eq v3, v8, :cond_3c

    .line 44
    .line 45
    const/4 v4, 0x2

    .line 46
    if-eq v3, v4, :cond_3c

    .line 47
    .line 48
    const/4 v4, 0x3

    .line 49
    if-eq v3, v4, :cond_3c

    .line 50
    .line 51
    const/4 v4, 0x4

    .line 52
    if-eq v3, v4, :cond_36

    .line 53
    .line 54
    goto :goto_7

    .line 55
    :cond_36
    sget-object v3, Landroidx/fragment/app/ቸ$䊑$ⵢ;->ⵢ:Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 56
    .line 57
    if-eq v2, v3, :cond_7

    .line 58
    .line 59
    move-object v7, v1

    .line 60
    goto :goto_7

    .line 61
    :cond_3c
    sget-object v3, Landroidx/fragment/app/ቸ$䊑$ⵢ;->ⵢ:Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 62
    .line 63
    if-ne v2, v3, :cond_7

    .line 64
    .line 65
    if-nez v6, :cond_7

    .line 66
    .line 67
    move-object v6, v1

    .line 68
    goto :goto_7

    .line 69
    :cond_44
    new-instance v0, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 72
    .line 73
    .line 74
    new-instance v3, Ljava/util/ArrayList;

    .line 75
    .line 76
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 77
    .line 78
    .line 79
    new-instance v4, Ljava/util/ArrayList;

    .line 80
    .line 81
    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 82
    .line 83
    .line 84
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    :goto_57
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    const/4 v9, 0x0

    .line 93
    if-eqz v1, :cond_96

    .line 94
    .line 95
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    check-cast v1, Landroidx/fragment/app/ቸ$䊑;

    .line 100
    .line 101
    new-instance v2, Lቸ/ܟ;

    .line 102
    .line 103
    invoke-direct {v2}, Lቸ/ܟ;-><init>()V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1, v2}, Landroidx/fragment/app/ቸ$䊑;->ⵁ(Lቸ/ܟ;)V

    .line 107
    .line 108
    .line 109
    new-instance v5, Landroidx/fragment/app/ⵢ$ॷ;

    .line 110
    .line 111
    invoke-direct {v5, v1, v2, p2}, Landroidx/fragment/app/ⵢ$ॷ;-><init>(Landroidx/fragment/app/ቸ$䊑;Lቸ/ܟ;Z)V

    .line 112
    .line 113
    .line 114
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    new-instance v2, Lቸ/ܟ;

    .line 118
    .line 119
    invoke-direct {v2}, Lቸ/ܟ;-><init>()V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v1, v2}, Landroidx/fragment/app/ቸ$䊑;->ⵁ(Lቸ/ܟ;)V

    .line 123
    .line 124
    .line 125
    new-instance v5, Landroidx/fragment/app/ⵢ$ㅌ;

    .line 126
    .line 127
    if-eqz p2, :cond_84

    .line 128
    .line 129
    if-ne v1, v6, :cond_87

    .line 130
    .line 131
    :goto_82
    move v9, v8

    .line 132
    goto :goto_87

    .line 133
    :cond_84
    if-ne v1, v7, :cond_87

    .line 134
    .line 135
    goto :goto_82

    .line 136
    :cond_87
    :goto_87
    invoke-direct {v5, v1, v2, p2, v9}, Landroidx/fragment/app/ⵢ$ㅌ;-><init>(Landroidx/fragment/app/ቸ$䊑;Lቸ/ܟ;ZZ)V

    .line 137
    .line 138
    .line 139
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    new-instance v2, Landroidx/fragment/app/ⵢ$ܟ;

    .line 143
    .line 144
    invoke-direct {v2, p0, v4, v1}, Landroidx/fragment/app/ⵢ$ܟ;-><init>(Landroidx/fragment/app/ⵢ;Ljava/util/List;Landroidx/fragment/app/ቸ$䊑;)V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v1, v2}, Landroidx/fragment/app/ቸ$䊑;->ᝠ(Ljava/lang/Runnable;)V

    .line 148
    .line 149
    .line 150
    goto :goto_57

    .line 151
    :cond_96
    move-object v2, p0

    .line 152
    move v5, p2

    .line 153
    invoke-virtual/range {v2 .. v7}, Landroidx/fragment/app/ⵢ;->ᮄ(Ljava/util/List;Ljava/util/List;ZLandroidx/fragment/app/ቸ$䊑;Landroidx/fragment/app/ቸ$䊑;)Ljava/util/Map;

    .line 154
    .line 155
    .line 156
    move-result-object p1

    .line 157
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 158
    .line 159
    invoke-interface {p1, p2}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result p2

    .line 163
    invoke-virtual {p0, v0, v4, p2, p1}, Landroidx/fragment/app/ⵢ;->䈕(Ljava/util/List;Ljava/util/List;ZLjava/util/Map;)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 167
    .line 168
    .line 169
    move-result p1

    .line 170
    :goto_a9
    if-ge v9, p1, :cond_b7

    .line 171
    .line 172
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object p2

    .line 176
    add-int/lit8 v9, v9, 0x1

    .line 177
    .line 178
    check-cast p2, Landroidx/fragment/app/ቸ$䊑;

    .line 179
    .line 180
    invoke-virtual {p0, p2}, Landroidx/fragment/app/ⵢ;->㳰(Landroidx/fragment/app/ቸ$䊑;)V

    .line 181
    .line 182
    .line 183
    goto :goto_a9

    .line 184
    :cond_b7
    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 185
    .line 186
    .line 187
    return-void
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
.end method

.method public ي(Ljava/util/ArrayList;Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 1
    instance-of v0, p2, Landroid/view/ViewGroup;

    .line 2
    .line 3
    if-eqz v0, :cond_2e

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Landroid/view/ViewGroup;

    .line 7
    .line 8
    invoke-static {v0}, Lᤑ/ḵ;->ᝠ(Landroid/view/ViewGroup;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_17

    .line 13
    .line 14
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    if-nez p2, :cond_37

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_17
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    const/4 v1, 0x0

    .line 29
    :goto_1c
    if-ge v1, p2, :cond_37

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-nez v3, :cond_2b

    .line 40
    .line 41
    invoke-virtual {p0, p1, v2}, Landroidx/fragment/app/ⵢ;->ي(Ljava/util/ArrayList;Landroid/view/View;)V

    .line 42
    .line 43
    .line 44
    :cond_2b
    add-int/lit8 v1, v1, 0x1

    .line 45
    .line 46
    goto :goto_1c

    .line 47
    :cond_2e
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-nez v0, :cond_37

    .line 52
    .line 53
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    :cond_37
    return-void
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public final ᮄ(Ljava/util/List;Ljava/util/List;ZLandroidx/fragment/app/ቸ$䊑;Landroidx/fragment/app/ቸ$䊑;)Ljava/util/Map;
    .registers 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/\u2d62$\u314c;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/fragment/app/\u1278$\u4291;",
            ">;Z",
            "Landroidx/fragment/app/\u1278$\u4291;",
            "Landroidx/fragment/app/\u1278$\u4291;",
            ")",
            "Ljava/util/Map<",
            "Landroidx/fragment/app/\u1278$\u4291;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v4, p3

    .line 1
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v8, 0x0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/ⵢ$ㅌ;

    .line 3
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ڃ;->䀂()Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_e

    .line 4
    :cond_21
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ㅌ;->䊑()Landroidx/fragment/app/ძ;

    move-result-object v3

    if-nez v8, :cond_29

    move-object v8, v3

    goto :goto_e

    :cond_29
    if-eqz v3, :cond_e

    if-ne v8, v3, :cond_2e

    goto :goto_e

    .line 5
    :cond_2e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Mixing framework transitions and AndroidX transitions is not allowed. Fragment "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " returned Transition "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ㅌ;->ढ()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " which uses a different Transition  type than other Fragments."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5e
    if-nez v8, :cond_7d

    .line 8
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_64
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_402

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/ⵢ$ㅌ;

    .line 9
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v6, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    goto :goto_64

    .line 11
    :cond_7d
    new-instance v9, Landroid/view/View;

    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 12
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    .line 13
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 14
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 15
    new-instance v12, Lᢟ/ᝠ;

    invoke-direct {v12}, Lᢟ/ᝠ;-><init>()V

    .line 16
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/4 v0, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    :goto_a6
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_250

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/ⵢ$ㅌ;

    .line 17
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ㅌ;->Ȿ()Z

    move-result v5

    if-eqz v5, :cond_238

    if-eqz p4, :cond_238

    if-eqz p5, :cond_238

    .line 18
    invoke-virtual {v2}, Landroidx/fragment/app/ⵢ$ㅌ;->ᙝ()Ljava/lang/Object;

    move-result-object v0

    .line 19
    invoke-virtual {v8, v0}, Landroidx/fragment/app/ძ;->ᙝ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 20
    invoke-virtual {v8, v0}, Landroidx/fragment/app/ძ;->ቸ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 21
    invoke-virtual/range {p5 .. p5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v2

    .line 22
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->㜔()Ljava/util/ArrayList;

    move-result-object v2

    .line 23
    invoke-virtual/range {p4 .. p4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v5

    .line 24
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->㜔()Ljava/util/ArrayList;

    move-result-object v5

    .line 25
    invoke-virtual/range {p4 .. p4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v18

    .line 26
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/Fragment;->Ⱉ()Ljava/util/ArrayList;

    move-result-object v7

    const/4 v13, 0x0

    .line 27
    :goto_e1
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v13, v3, :cond_100

    .line 28
    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    move-object/from16 v20, v0

    const/4 v0, -0x1

    if-eq v3, v0, :cond_fb

    .line 29
    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_fb
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v20

    goto :goto_e1

    :cond_100
    move-object/from16 v20, v0

    .line 30
    invoke-virtual/range {p5 .. p5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->Ⱉ()Ljava/util/ArrayList;

    move-result-object v7

    if-nez v4, :cond_11b

    .line 32
    invoke-virtual/range {p4 .. p4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->䈕()L₼/㺋;

    .line 33
    invoke-virtual/range {p5 .. p5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ي()L₼/㺋;

    goto :goto_129

    .line 34
    :cond_11b
    invoke-virtual/range {p4 .. p4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ي()L₼/㺋;

    .line 35
    invoke-virtual/range {p5 .. p5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->䈕()L₼/㺋;

    .line 36
    :goto_129
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_12e
    if-ge v3, v0, :cond_142

    .line 37
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 38
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 39
    invoke-virtual {v12, v5, v13}, Lᢟ/ᙝ;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_12e

    .line 40
    :cond_142
    new-instance v13, Lᢟ/ᝠ;

    invoke-direct {v13}, Lᢟ/ᝠ;-><init>()V

    .line 41
    invoke-virtual/range {p4 .. p4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    invoke-virtual {v1, v13, v0}, Landroidx/fragment/app/ⵢ;->₼(Ljava/util/Map;Landroid/view/View;)V

    .line 42
    invoke-virtual {v13, v2}, Lᢟ/ᝠ;->㣕(Ljava/util/Collection;)Z

    .line 43
    invoke-virtual {v13}, Lᢟ/ᝠ;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v12, v0}, Lᢟ/ᝠ;->㣕(Ljava/util/Collection;)Z

    .line 44
    new-instance v5, Lᢟ/ᝠ;

    invoke-direct {v5}, Lᢟ/ᝠ;-><init>()V

    .line 45
    invoke-virtual/range {p5 .. p5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    invoke-virtual {v1, v5, v0}, Landroidx/fragment/app/ⵢ;->₼(Ljava/util/Map;Landroid/view/View;)V

    .line 46
    invoke-virtual {v5, v7}, Lᢟ/ᝠ;->㣕(Ljava/util/Collection;)Z

    .line 47
    invoke-virtual {v12}, Lᢟ/ᝠ;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v5, v0}, Lᢟ/ᝠ;->㣕(Ljava/util/Collection;)Z

    .line 48
    invoke-static {v12, v5}, Landroidx/fragment/app/䈕;->ᮄ(Lᢟ/ᝠ;Lᢟ/ᝠ;)V

    .line 49
    invoke-virtual {v12}, Lᢟ/ᝠ;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v1, v13, v0}, Landroidx/fragment/app/ⵢ;->ᵋ(Lᢟ/ᝠ;Ljava/util/Collection;)V

    .line 50
    invoke-virtual {v12}, Lᢟ/ᝠ;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Landroidx/fragment/app/ⵢ;->ᵋ(Lᢟ/ᝠ;Ljava/util/Collection;)V

    .line 51
    invoke-virtual {v12}, Lᢟ/ᙝ;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19d

    .line 52
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    .line 53
    invoke-virtual {v15}, Ljava/util/ArrayList;->clear()V

    move-object/from16 v3, p4

    move-object/from16 v2, p5

    move-object v5, v9

    move-object v7, v10

    move-object v10, v11

    move-object/from16 v19, v12

    move-object v9, v15

    const/4 v0, 0x0

    const/4 v4, 0x0

    goto/16 :goto_246

    .line 54
    :cond_19d
    invoke-virtual/range {p5 .. p5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual/range {p4 .. p4}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v3

    const/4 v1, 0x1

    .line 55
    invoke-static {v0, v3, v4, v13, v1}, Landroidx/fragment/app/䈕;->ҝ(Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;ZLᢟ/ᝠ;Z)V

    .line 56
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v0

    move-object v3, v0

    new-instance v0, Landroidx/fragment/app/ⵢ$ᙝ;

    move/from16 v22, v1

    move-object/from16 v19, v12

    move-object/from16 v21, v14

    move-object/from16 v12, v20

    move-object/from16 v1, p0

    move-object/from16 v20, v2

    move-object v14, v3

    move-object/from16 v3, p4

    move-object/from16 v2, p5

    invoke-direct/range {v0 .. v5}, Landroidx/fragment/app/ⵢ$ᙝ;-><init>(Landroidx/fragment/app/ⵢ;Landroidx/fragment/app/ቸ$䊑;Landroidx/fragment/app/ቸ$䊑;ZLᢟ/ᝠ;)V

    invoke-static {v14, v0}, Lᤑ/ڴ;->ᝠ(Landroid/view/View;Ljava/lang/Runnable;)Lᤑ/ڴ;

    .line 57
    invoke-virtual {v13}, Lᢟ/ᝠ;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 58
    invoke-virtual/range {v20 .. v20}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1ea

    move-object/from16 v0, v20

    const/4 v4, 0x0

    .line 59
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 60
    invoke-virtual {v13, v0}, Lᢟ/ᙝ;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/view/View;

    .line 61
    invoke-virtual {v8, v12, v14}, Landroidx/fragment/app/ძ;->ᵋ(Ljava/lang/Object;Landroid/view/View;)V

    move-object/from16 v21, v14

    goto :goto_1eb

    :cond_1ea
    const/4 v4, 0x0

    .line 62
    :goto_1eb
    invoke-virtual {v5}, Lᢟ/ᝠ;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 63
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_214

    .line 64
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 65
    invoke-virtual {v5, v0}, Lᢟ/ᙝ;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_214

    .line 66
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v5

    new-instance v7, Landroidx/fragment/app/ⵢ$ढ;

    invoke-direct {v7, v1, v8, v0, v10}, Landroidx/fragment/app/ⵢ$ढ;-><init>(Landroidx/fragment/app/ⵢ;Landroidx/fragment/app/ძ;Landroid/view/View;Landroid/graphics/Rect;)V

    invoke-static {v5, v7}, Lᤑ/ڴ;->ᝠ(Landroid/view/View;Ljava/lang/Runnable;)Lᤑ/ڴ;

    move/from16 v17, v22

    .line 67
    :cond_214
    invoke-virtual {v8, v12, v9, v11}, Landroidx/fragment/app/ძ;->㣛(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V

    move-object/from16 v20, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v0, v10

    const/4 v10, 0x0

    move-object v5, v11

    const/4 v11, 0x0

    move-object/from16 v14, v20

    move-object v7, v0

    move-object v0, v5

    move-object v5, v9

    move-object/from16 v9, v20

    .line 68
    invoke-virtual/range {v8 .. v15}, Landroidx/fragment/app/ძ;->ي(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V

    move-object v9, v15

    .line 69
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v6, v3, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    invoke-interface {v6, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v10, v0

    move-object/from16 v0, v20

    :goto_235
    move-object/from16 v14, v21

    goto :goto_246

    :cond_238
    move-object/from16 v3, p4

    move-object/from16 v2, p5

    move-object v5, v9

    move-object v7, v10

    move-object v10, v11

    move-object/from16 v19, v12

    move-object/from16 v21, v14

    move-object v9, v15

    const/4 v4, 0x0

    goto :goto_235

    :goto_246
    move/from16 v4, p3

    move-object v15, v9

    move-object v11, v10

    move-object/from16 v12, v19

    move-object v9, v5

    move-object v10, v7

    goto/16 :goto_a6

    :cond_250
    move-object/from16 v3, p4

    move-object/from16 v2, p5

    move-object v5, v9

    move-object v7, v10

    move-object v10, v11

    move-object/from16 v19, v12

    move-object/from16 v21, v14

    move-object v9, v15

    const/4 v4, 0x0

    const/16 v22, 0x1

    .line 71
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 72
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_26a
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_388

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v18, v14

    check-cast v18, Landroidx/fragment/app/ⵢ$ㅌ;

    .line 73
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ڃ;->䀂()Z

    move-result v14

    if-eqz v14, :cond_28b

    .line 74
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    move-result-object v14

    sget-object v15, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v6, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    goto :goto_26a

    .line 76
    :cond_28b
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ㅌ;->ढ()Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroidx/fragment/app/ძ;->ᙝ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 77
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    move-result-object v15

    if-eqz v0, :cond_2a0

    if-eq v15, v3, :cond_29d

    if-ne v15, v2, :cond_2a0

    :cond_29d
    move/from16 v20, v22

    goto :goto_2a2

    :cond_2a0
    move/from16 v20, v4

    :goto_2a2
    if-nez v14, :cond_2bc

    if-nez v20, :cond_2ae

    .line 78
    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v6, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    :cond_2ae
    move-object/from16 v20, v5

    move-object/from16 v26, v10

    move-object v4, v11

    move-object/from16 v5, v21

    const/4 v11, 0x0

    move-object/from16 v10, p2

    move-object/from16 v21, v9

    goto/16 :goto_378

    :cond_2bc
    move-object/from16 v23, v11

    .line 80
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 81
    invoke-virtual {v15}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v4

    iget-object v4, v4, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    .line 82
    invoke-virtual {v1, v11, v4}, Landroidx/fragment/app/ⵢ;->ي(Ljava/util/ArrayList;Landroid/view/View;)V

    if-eqz v20, :cond_2d7

    if-ne v15, v3, :cond_2d4

    .line 83
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    goto :goto_2d7

    .line 84
    :cond_2d4
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 85
    :cond_2d7
    :goto_2d7
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2f1

    .line 86
    invoke-virtual {v8, v14, v5}, Landroidx/fragment/app/ძ;->ᝠ(Ljava/lang/Object;Landroid/view/View;)V

    move-object/from16 v20, v5

    move-object/from16 v26, v10

    move-object v2, v12

    move-object v3, v13

    move-object v12, v15

    move-object/from16 v5, v21

    move-object/from16 v4, v23

    move-object/from16 v10, p2

    move-object/from16 v21, v9

    move-object v9, v14

    goto :goto_34b

    .line 87
    :cond_2f1
    invoke-virtual {v8, v14, v11}, Landroidx/fragment/app/ძ;->ܟ(Ljava/lang/Object;Ljava/util/ArrayList;)V

    move-object v4, v9

    move-object v9, v14

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    move-object/from16 v24, v12

    const/4 v12, 0x0

    move-object/from16 v25, v13

    const/4 v13, 0x0

    move-object/from16 v26, v10

    move-object v10, v9

    move-object/from16 p3, v20

    move-object/from16 v2, v24

    move-object/from16 v3, v25

    move-object/from16 v20, v5

    move-object/from16 v5, v21

    move-object/from16 v21, v4

    move-object/from16 v4, v23

    .line 88
    invoke-virtual/range {v8 .. v15}, Landroidx/fragment/app/ძ;->ي(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V

    .line 89
    invoke-virtual/range {p3 .. p3}, Landroidx/fragment/app/ቸ$䊑;->䊑()Landroidx/fragment/app/ቸ$䊑$ⵢ;

    move-result-object v10

    sget-object v12, Landroidx/fragment/app/ቸ$䊑$ⵢ;->䀂:Landroidx/fragment/app/ቸ$䊑$ⵢ;

    if-ne v10, v12, :cond_347

    move-object/from16 v10, p2

    move-object/from16 v12, p3

    .line 90
    invoke-interface {v10, v12}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 91
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 92
    invoke-virtual {v12}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v14

    iget-object v14, v14, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 93
    invoke-virtual {v12}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v14

    iget-object v14, v14, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    .line 94
    invoke-virtual {v8, v9, v14, v13}, Landroidx/fragment/app/ძ;->ᬈ(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V

    .line 95
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v13

    new-instance v14, Landroidx/fragment/app/ⵢ$Ȿ;

    invoke-direct {v14, v1, v11}, Landroidx/fragment/app/ⵢ$Ȿ;-><init>(Landroidx/fragment/app/ⵢ;Ljava/util/ArrayList;)V

    invoke-static {v13, v14}, Lᤑ/ڴ;->ᝠ(Landroid/view/View;Ljava/lang/Runnable;)Lᤑ/ڴ;

    goto :goto_34b

    :cond_347
    move-object/from16 v10, p2

    move-object/from16 v12, p3

    .line 96
    :goto_34b
    invoke-virtual {v12}, Landroidx/fragment/app/ቸ$䊑;->䊑()Landroidx/fragment/app/ቸ$䊑$ⵢ;

    move-result-object v13

    sget-object v14, Landroidx/fragment/app/ቸ$䊑$ⵢ;->ⵢ:Landroidx/fragment/app/ቸ$䊑$ⵢ;

    if-ne v13, v14, :cond_35c

    .line 97
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v17, :cond_35f

    .line 98
    invoke-virtual {v8, v9, v7}, Landroidx/fragment/app/ძ;->₼(Ljava/lang/Object;Landroid/graphics/Rect;)V

    goto :goto_35f

    .line 99
    :cond_35c
    invoke-virtual {v8, v9, v5}, Landroidx/fragment/app/ძ;->ᵋ(Ljava/lang/Object;Landroid/view/View;)V

    .line 100
    :cond_35f
    :goto_35f
    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v6, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-virtual/range {v18 .. v18}, Landroidx/fragment/app/ⵢ$ㅌ;->ⵁ()Z

    move-result v11

    if-eqz v11, :cond_372

    const/4 v11, 0x0

    .line 102
    invoke-virtual {v8, v2, v9, v11}, Landroidx/fragment/app/ძ;->ү(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_36f
    move-object v12, v2

    move-object v13, v3

    goto :goto_378

    :cond_372
    const/4 v11, 0x0

    .line 103
    invoke-virtual {v8, v3, v9, v11}, Landroidx/fragment/app/ძ;->ү(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_36f

    :goto_378
    move-object/from16 v3, p4

    move-object/from16 v2, p5

    move-object v11, v4

    move-object/from16 v9, v21

    move-object/from16 v10, v26

    const/4 v4, 0x0

    move-object/from16 v21, v5

    move-object/from16 v5, v20

    goto/16 :goto_26a

    :cond_388
    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move-object v4, v11

    move-object v2, v12

    move-object v3, v13

    .line 104
    invoke-virtual {v8, v2, v3, v0}, Landroidx/fragment/app/ძ;->ㅌ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 105
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_397
    :goto_397
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3f8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/fragment/app/ⵢ$ㅌ;

    .line 106
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->䀂()Z

    move-result v7

    if-eqz v7, :cond_3aa

    goto :goto_397

    .line 107
    :cond_3aa
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ㅌ;->ढ()Ljava/lang/Object;

    move-result-object v7

    .line 108
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    move-result-object v9

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    if-eqz v0, :cond_3bf

    if-eq v9, v10, :cond_3bc

    if-ne v9, v11, :cond_3bf

    :cond_3bc
    move/from16 v13, v22

    goto :goto_3c0

    :cond_3bf
    const/4 v13, 0x0

    :goto_3c0
    if-nez v7, :cond_3c4

    if-eqz v13, :cond_397

    .line 109
    :cond_3c4
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v7

    invoke-static {v7}, Lᤑ/ᇥ;->Ⱉ(Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_3e3

    const/4 v7, 0x2

    .line 110
    invoke-static {v7}, Landroidx/fragment/app/ү;->ଲ(I)Z

    move-result v7

    if-eqz v7, :cond_3df

    .line 111
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v9}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 112
    :cond_3df
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    goto :goto_397

    .line 113
    :cond_3e3
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    move-result-object v7

    .line 114
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ⵢ()Lቸ/ܟ;

    move-result-object v9

    new-instance v12, Landroidx/fragment/app/ⵢ$ⵁ;

    invoke-direct {v12, v1, v5}, Landroidx/fragment/app/ⵢ$ⵁ;-><init>(Landroidx/fragment/app/ⵢ;Landroidx/fragment/app/ⵢ$ㅌ;)V

    .line 115
    invoke-virtual {v8, v7, v2, v9, v12}, Landroidx/fragment/app/ძ;->䈕(Landroidx/fragment/app/Fragment;Ljava/lang/Object;Lቸ/ܟ;Ljava/lang/Runnable;)V

    goto :goto_397

    .line 116
    :cond_3f8
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-static {v3}, Lᤑ/ᇥ;->Ⱉ(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_403

    :cond_402
    return-object v6

    :cond_403
    const/4 v3, 0x4

    .line 117
    invoke-static {v4, v3}, Landroidx/fragment/app/䈕;->ܥ(Ljava/util/ArrayList;I)V

    move-object/from16 v11, v21

    .line 118
    invoke-virtual {v8, v11}, Landroidx/fragment/app/ძ;->㣕(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v12

    .line 119
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {v8, v3, v2}, Landroidx/fragment/app/ძ;->ⵢ(Landroid/view/ViewGroup;Ljava/lang/Object;)V

    .line 120
    invoke-virtual {v1}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    move-result-object v9

    move-object/from16 v13, v19

    move-object/from16 v10, v26

    invoke-virtual/range {v8 .. v13}, Landroidx/fragment/app/ძ;->ძ(Landroid/view/View;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/Map;)V

    const/4 v2, 0x0

    .line 121
    invoke-static {v4, v2}, Landroidx/fragment/app/䈕;->ܥ(Ljava/util/ArrayList;I)V

    .line 122
    invoke-virtual {v8, v0, v10, v11}, Landroidx/fragment/app/ძ;->ܥ(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-object v6
.end method

.method public ᵋ(Lᢟ/ᝠ;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "L\u189f/\u1760<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Lᢟ/ᝠ;->entrySet()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_28

    .line 14
    .line 15
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Ljava/util/Map$Entry;

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, Landroid/view/View;

    .line 26
    .line 27
    invoke-static {v0}, Lᤑ/ᇥ;->သ(Landroid/view/View;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-interface {p2, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_8

    .line 36
    .line 37
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 38
    .line 39
    .line 40
    goto :goto_8

    .line 41
    :cond_28
    return-void
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public ₼(Ljava/util/Map;Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-static {p2}, Lᤑ/ᇥ;->သ(Landroid/view/View;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    :cond_9
    instance-of v0, p2, Landroid/view/ViewGroup;

    .line 11
    .line 12
    if-eqz v0, :cond_26

    .line 13
    .line 14
    check-cast p2, Landroid/view/ViewGroup;

    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const/4 v1, 0x0

    .line 21
    :goto_14
    if-ge v1, v0, :cond_26

    .line 22
    .line 23
    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-nez v3, :cond_23

    .line 32
    .line 33
    invoke-virtual {p0, p1, v2}, Landroidx/fragment/app/ⵢ;->₼(Ljava/util/Map;Landroid/view/View;)V

    .line 34
    .line 35
    .line 36
    :cond_23
    add-int/lit8 v1, v1, 0x1

    .line 37
    .line 38
    goto :goto_14

    .line 39
    :cond_26
    return-void
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public 㳰(Landroidx/fragment/app/ቸ$䊑;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    .line 6
    .line 7
    invoke-virtual {p1}, Landroidx/fragment/app/ቸ$䊑;->䊑()Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p1, v0}, Landroidx/fragment/app/ቸ$䊑$ⵢ;->ܟ(Landroid/view/View;)V

    .line 12
    .line 13
    .line 14
    return-void
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method

.method public final 䈕(Ljava/util/List;Ljava/util/List;ZLjava/util/Map;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/\u2d62$\u0977;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/fragment/app/\u1278$\u4291;",
            ">;Z",
            "Ljava/util/Map<",
            "Landroidx/fragment/app/\u1278$\u4291;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/ቸ;->ㅌ()Landroid/view/ViewGroup;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v7

    .line 9
    new-instance v8, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v9

    .line 18
    const/4 v10, 0x0

    .line 19
    move v0, v10

    .line 20
    :goto_13
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    const/4 v3, 0x2

    .line 25
    if-eqz v1, :cond_98

    .line 26
    .line 27
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    move-object v6, v1

    .line 32
    check-cast v6, Landroidx/fragment/app/ⵢ$ॷ;

    .line 33
    .line 34
    invoke-virtual {v6}, Landroidx/fragment/app/ⵢ$ڃ;->䀂()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_2d

    .line 39
    .line 40
    invoke-virtual {v6}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    .line 41
    .line 42
    .line 43
    :goto_2a
    move-object/from16 v12, p4

    .line 44
    .line 45
    goto :goto_13

    .line 46
    :cond_2d
    invoke-virtual {v6, v7}, Landroidx/fragment/app/ⵢ$ॷ;->䊑(Landroid/content/Context;)Landroidx/fragment/app/ҝ$䀂;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    if-nez v1, :cond_37

    .line 51
    .line 52
    invoke-virtual {v6}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    .line 53
    .line 54
    .line 55
    goto :goto_2a

    .line 56
    :cond_37
    iget-object v11, v1, Landroidx/fragment/app/ҝ$䀂;->ܟ:Landroid/animation/Animator;

    .line 57
    .line 58
    if-nez v11, :cond_3f

    .line 59
    .line 60
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    goto :goto_2a

    .line 64
    :cond_3f
    invoke-virtual {v6}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    invoke-virtual {v5}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 73
    .line 74
    move-object/from16 v12, p4

    .line 75
    .line 76
    invoke-interface {v12, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v13

    .line 80
    invoke-virtual {v4, v13}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v4

    .line 84
    if-eqz v4, :cond_62

    .line 85
    .line 86
    invoke-static {v3}, Landroidx/fragment/app/ү;->ଲ(I)Z

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    if-eqz v3, :cond_5e

    .line 91
    .line 92
    invoke-static {v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    :cond_5e
    invoke-virtual {v6}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    .line 96
    .line 97
    .line 98
    goto :goto_13

    .line 99
    :cond_62
    invoke-virtual {v5}, Landroidx/fragment/app/ቸ$䊑;->䊑()Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    sget-object v3, Landroidx/fragment/app/ቸ$䊑$ⵢ;->䀂:Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 104
    .line 105
    const/4 v13, 0x1

    .line 106
    if-ne v0, v3, :cond_6d

    .line 107
    .line 108
    move v4, v13

    .line 109
    goto :goto_6e

    .line 110
    :cond_6d
    move v4, v10

    .line 111
    :goto_6e
    move-object/from16 v14, p2

    .line 112
    .line 113
    if-eqz v4, :cond_75

    .line 114
    .line 115
    invoke-interface {v14, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    :cond_75
    iget-object v3, v1, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    .line 119
    .line 120
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->startViewTransition(Landroid/view/View;)V

    .line 121
    .line 122
    .line 123
    new-instance v0, Landroidx/fragment/app/ⵢ$ⵢ;

    .line 124
    .line 125
    move-object v1, p0

    .line 126
    invoke-direct/range {v0 .. v6}, Landroidx/fragment/app/ⵢ$ⵢ;-><init>(Landroidx/fragment/app/ⵢ;Landroid/view/ViewGroup;Landroid/view/View;ZLandroidx/fragment/app/ቸ$䊑;Landroidx/fragment/app/ⵢ$ॷ;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v11, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v11, v3}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v11}, Landroid/animation/Animator;->start()V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v6}, Landroidx/fragment/app/ⵢ$ڃ;->ⵢ()Lቸ/ܟ;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    new-instance v3, Landroidx/fragment/app/ⵢ$䀂;

    .line 143
    .line 144
    invoke-direct {v3, p0, v11}, Landroidx/fragment/app/ⵢ$䀂;-><init>(Landroidx/fragment/app/ⵢ;Landroid/animation/Animator;)V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v0, v3}, Lቸ/ܟ;->ⵢ(Lቸ/ܟ$ᝠ;)V

    .line 148
    .line 149
    .line 150
    move v0, v13

    .line 151
    goto/16 :goto_13

    .line 152
    .line 153
    :cond_98
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 154
    .line 155
    .line 156
    move-result v4

    .line 157
    :goto_9c
    if-ge v10, v4, :cond_10f

    .line 158
    .line 159
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v5

    .line 163
    add-int/lit8 v10, v10, 0x1

    .line 164
    .line 165
    check-cast v5, Landroidx/fragment/app/ⵢ$ॷ;

    .line 166
    .line 167
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ܟ()Landroidx/fragment/app/ቸ$䊑;

    .line 168
    .line 169
    .line 170
    move-result-object v6

    .line 171
    invoke-virtual {v6}, Landroidx/fragment/app/ቸ$䊑;->ҝ()Landroidx/fragment/app/Fragment;

    .line 172
    .line 173
    .line 174
    move-result-object v9

    .line 175
    if-eqz p3, :cond_bd

    .line 176
    .line 177
    invoke-static {v3}, Landroidx/fragment/app/ү;->ଲ(I)Z

    .line 178
    .line 179
    .line 180
    move-result v6

    .line 181
    if-eqz v6, :cond_b9

    .line 182
    .line 183
    invoke-static {v9}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    :cond_b9
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    .line 187
    .line 188
    .line 189
    goto :goto_9c

    .line 190
    :cond_bd
    if-eqz v0, :cond_cc

    .line 191
    .line 192
    invoke-static {v3}, Landroidx/fragment/app/ү;->ଲ(I)Z

    .line 193
    .line 194
    .line 195
    move-result v6

    .line 196
    if-eqz v6, :cond_c8

    .line 197
    .line 198
    invoke-static {v9}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    :cond_c8
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    .line 202
    .line 203
    .line 204
    goto :goto_9c

    .line 205
    :cond_cc
    iget-object v9, v9, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    .line 206
    .line 207
    invoke-virtual {v5, v7}, Landroidx/fragment/app/ⵢ$ॷ;->䊑(Landroid/content/Context;)Landroidx/fragment/app/ҝ$䀂;

    .line 208
    .line 209
    .line 210
    move-result-object v11

    .line 211
    invoke-static {v11}, Lᱭ/ढ;->ҝ(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v11

    .line 215
    check-cast v11, Landroidx/fragment/app/ҝ$䀂;

    .line 216
    .line 217
    iget-object v11, v11, Landroidx/fragment/app/ҝ$䀂;->ᝠ:Landroid/view/animation/Animation;

    .line 218
    .line 219
    invoke-static {v11}, Lᱭ/ढ;->ҝ(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v11

    .line 223
    check-cast v11, Landroid/view/animation/Animation;

    .line 224
    .line 225
    invoke-virtual {v6}, Landroidx/fragment/app/ቸ$䊑;->䊑()Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    sget-object v12, Landroidx/fragment/app/ቸ$䊑$ⵢ;->ܟ:Landroidx/fragment/app/ቸ$䊑$ⵢ;

    .line 230
    .line 231
    if-eq v6, v12, :cond_ef

    .line 232
    .line 233
    invoke-virtual {v9, v11}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 234
    .line 235
    .line 236
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ᝠ()V

    .line 237
    .line 238
    .line 239
    goto :goto_102

    .line 240
    :cond_ef
    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->startViewTransition(Landroid/view/View;)V

    .line 241
    .line 242
    .line 243
    new-instance v6, Landroidx/fragment/app/ҝ$䊑;

    .line 244
    .line 245
    invoke-direct {v6, v11, v2, v9}, Landroidx/fragment/app/ҝ$䊑;-><init>(Landroid/view/animation/Animation;Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 246
    .line 247
    .line 248
    new-instance v11, Landroidx/fragment/app/ⵢ$䊑;

    .line 249
    .line 250
    invoke-direct {v11, p0, v2, v9, v5}, Landroidx/fragment/app/ⵢ$䊑;-><init>(Landroidx/fragment/app/ⵢ;Landroid/view/ViewGroup;Landroid/view/View;Landroidx/fragment/app/ⵢ$ॷ;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v6, v11}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v9, v6}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 257
    .line 258
    .line 259
    :goto_102
    invoke-virtual {v5}, Landroidx/fragment/app/ⵢ$ڃ;->ⵢ()Lቸ/ܟ;

    .line 260
    .line 261
    .line 262
    move-result-object v6

    .line 263
    new-instance v11, Landroidx/fragment/app/ⵢ$ҝ;

    .line 264
    .line 265
    invoke-direct {v11, p0, v9, v2, v5}, Landroidx/fragment/app/ⵢ$ҝ;-><init>(Landroidx/fragment/app/ⵢ;Landroid/view/View;Landroid/view/ViewGroup;Landroidx/fragment/app/ⵢ$ॷ;)V

    .line 266
    .line 267
    .line 268
    invoke-virtual {v6, v11}, Lቸ/ܟ;->ⵢ(Lቸ/ܟ$ᝠ;)V

    .line 269
    .line 270
    .line 271
    goto :goto_9c

    .line 272
    :cond_10f
    return-void
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
.end method
