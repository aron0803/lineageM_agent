# jadx (p015.C0882, mNNNN) <-> smali unicode method map

join key = unobfuscated callee set + return type + param arity + XOR-pair count.
exact 1:1 matches = 10 of 187 jadx methods (incl. manual anchors); smali methods = 202.
remaining rows are candidate groups (ambig N/M); strpairs j/s for reference.

| jadx | smali | return | params (jadx) | params (smali) | status (strpairs j/s) |
|---|---|---|---|---|---|
| m4650 | `㳪` | boolean |  | ? | ok(manual) (12/0) |
| m4514 | `ᙬ` | boolean |  |  | ambig 6/3 (0/0) |
| m4533 | `ᙬ` | boolean |  |  | ambig 6/3 (0/0) |
| m4551 | `ᙬ` | boolean |  |  | ambig 6/3 (0/0) |
| m4597 | `ᙬ` | boolean |  |  | ambig 6/3 (0/0) |
| m4609 | `ᙬ` | boolean |  |  | ambig 6/3 (0/0) |
| m4679 | `ᙬ` | boolean |  |  | ambig 6/3 (0/0) |
| m4570 | `?` | com.lineagem.botv3.model.C0744 |  | ? | ambig 1/0 (0/0) |
| m4539 | `?` | java.lang.String |  | ? | ambig 1/0 (0/0) |
| m4520 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4523 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4527 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4531 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4549 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4555 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4556 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4558 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4614 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4616 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4632 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4643 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4646 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4652 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4657 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4659 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4663 | `ሢ` | void |  |  | ambig 17/5 (0/0) |
| m4519 | `?` | boolean |  | ? | ambig 3/0 (1/0) |
| m4578 | `?` | boolean |  | ? | ambig 3/0 (1/0) |
| m4658 | `?` | boolean |  | ? | ambig 3/0 (1/0) |
| m4505 | `ر` | void |  |  | ok (1/1) |
| m4602 | `?` | boolean |  | ? | ambig 2/0 (10/0) |
| m4633 | `?` | boolean |  | ? | ambig 2/0 (10/0) |
| m4513 | `ᓻ` | void |  |  | ambig 4/2 (10/10) |
| m4545 | `ᓻ` | void |  |  | ambig 4/2 (10/10) |
| m4546 | `ᓻ` | void |  |  | ambig 4/2 (10/10) |
| m4608 | `ᓻ` | void |  |  | ambig 4/2 (10/10) |
| m4557 | `?` | boolean |  | ? | ambig 2/0 (11/0) |
| m4667 | `?` | boolean |  | ? | ambig 2/0 (11/0) |
| m4598 | `?` | boolean |  | ? | ambig 1/0 (12/0) |
| m4504 | `?` | void |  | ? | ambig 5/0 (12/0) |
| m4507 | `?` | void |  | ? | ambig 5/0 (12/0) |
| m4537 | `?` | void |  | ? | ambig 5/0 (12/0) |
| m4587 | `?` | void |  | ? | ambig 5/0 (12/0) |
| m4656 | `?` | void |  | ? | ambig 5/0 (12/0) |
| m4542 | `?` | void |  | ? | ambig 1/0 (13/0) |
| m4684 | `?` | void |  | ? | ambig 1/0 (168/0) |
| m4620 | `?` | void |  | ? | ambig 1/0 (17/0) |
| m4599 | `?` | void |  | ? | ambig 1/0 (19/0) |
| m4497 | `?` | boolean |  | ? | ambig 2/0 (2/0) |
| m4678 | `?` | boolean |  | ? | ambig 2/0 (2/0) |
| m4498 | `?` | void |  | ? | ambig 1/0 (21/0) |
| m4673 | `?` | void |  | ? | ambig 1/0 (22/0) |
| m4525 | `?` | void |  | ? | ambig 1/0 (23/0) |
| m4675 | `?` | void |  | ? | ambig 1/0 (24/0) |
| m4593 | `ⰿ` | void |  |  | ambig 2/1 (26/26) |
| m4654 | `ⰿ` | void |  |  | ambig 2/1 (26/26) |
| m4606 | `?` | void |  | ? | ambig 1/0 (29/0) |
| m4579 | `?` | boolean |  | ? | ambig 2/0 (3/0) |
| m4655 | `?` | boolean |  | ? | ambig 2/0 (3/0) |
| m4669 | `?` | boolean |  | ? | ambig 1/0 (37/0) |
| m4624 | `㜿` | boolean |  |  | ok (4/4) |
| m4595 | `?` | void |  | ? | ambig 2/0 (4/0) |
| m4639 | `?` | void |  | ? | ambig 2/0 (4/0) |
| m4680 | `?` | boolean |  | ? | ambig 1/0 (5/0) |
| m4626 | `?` | void |  |  | ok(pairs) (5/5) |
| m4664 | `㻷` | void |  |  | ambig 2/1 (5/5) |
| m4562 | `?` | void |  | ? | ambig 1/0 (50/0) |
| m4530 | `?` | void |  | ? | ambig 1/0 (51/0) |
| m4502 | `?` | void |  | ? | ambig 1/0 (59/0) |
| m4605 | `?` | boolean |  | ? | ambig 2/0 (6/0) |
| m4674 | `?` | boolean |  | ? | ambig 2/0 (6/0) |
| m4619 | `?` | void |  | ? | ambig 1/0 (64/0) |
| m4644 | `?` | void |  | ? | ambig 1/0 (68/0) |
| m4552 | `?` | void |  | ? | ambig 2/0 (7/0) |
| m4618 | `?` | void |  | ? | ambig 2/0 (7/0) |
| m4621 | `?` | boolean |  | ? | ambig 1/0 (8/0) |
| m4565 | `ᨩ` | void |  |  | ambig 2/1 (8/8) |
| m4628 | `ᨩ` | void |  |  | ambig 2/1 (8/8) |
| m4661 | `?` | void |  | ? | ambig 1/0 (84/0) |
| m4672 | `?` | boolean |  | ? | ambig 1/0 (9/0) |
| m4516 | `ਖ` | void |  |  | ambig 2/1 (9/9) |
| m4581 | `ਖ` | void |  |  | ambig 2/1 (9/9) |
| m4508 | `?` | void | boolean z | ? | ambig 1/0 (38/0) |
| m4548 | `ᘒ` | boolean | java.lang.String str | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4567 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4575 | `ᘒ` | boolean | p062.C1459.C1460 r21 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4592 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4607 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4623 | `ᘒ` | boolean | p062.C1459.C1460 r21 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4630 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4635 | `ᘒ` | boolean | java.lang.String str | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4636 | `ᘒ` | boolean | int i | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4637 | `ᘒ` | boolean | java.lang.String str | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4638 | `ᘒ` | boolean | java.lang.String str | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4648 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4662 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4668 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4670 | `ᘒ` | boolean | p062.C1459.C1460 r19 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4682 | `ᘒ` | boolean | java.lang.String str | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4685 | `ᘒ` | boolean | p062.C1459.C1460 r21 | Ljava/lang/String; | ambig 17/4 (0/0) |
| m4590 | `?` | java.lang.String[] | int i | ? | ambig 1/0 (0/0) |
| m4511 | `?` | p062.EnumC1463 | boolean z | ? | ambig 2/0 (0/0) |
| m4564 | `?` | p062.EnumC1463 | boolean z | ? | ambig 2/0 (0/0) |
| m4506 | `ٵ` | void | boolean z | Z | ambig 8/3 (0/0) |
| m4510 | `ٵ` | void | java.lang.String str | Z | ambig 8/3 (0/0) |
| m4559 | `ٵ` | void | java.lang.String str | Z | ambig 8/3 (0/0) |
| m4580 | `ٵ` | void | java.lang.String str | Z | ambig 8/3 (0/0) |
| m4627 | `ٵ` | void | com.lineagem.botv3.model.C0728 c0728 | Z | ambig 8/3 (0/0) |
| m4641 | `ٵ` | void | java.lang.String str | Z | ambig 8/3 (0/0) |
| m4642 | `ٵ` | void | java.lang.String str | Z | ambig 8/3 (0/0) |
| m4665 | `ٵ` | void | boolean z | Z | ambig 8/3 (0/0) |
| m4610 | `㓁` | boolean | int i | I | ambig 3/3 (1/1) |
| m4634 | `㢝` | boolean | java.lang.String str | Ljava/lang/String; | ok(pairs) (1/1) |
| m4660 | `㸂` | boolean | java.lang.String str | Ljava/lang/String; | ok(pairs) (1/1) |
| m4543 | `?` | boolean | boolean z | ? | ambig 3/0 (10/0) |
| m4576 | `?` | boolean | java.lang.String str | ? | ambig 3/0 (10/0) |
| m4622 | `?` | boolean | p062.C1459.C1460 r19 | ? | ambig 3/0 (10/0) |
| m4540 | `?` | void | int i | ? | ambig 1/0 (10/0) |
| m4500 | `?` | void | boolean z | ? | ambig 1/0 (103/0) |
| m4651 | `?` | boolean | p062.C1459.C1460 r19 | ? | ambig 1/0 (11/0) |
| m4524 | `?` | boolean | boolean z | ? | ambig 1/0 (12/0) |
| m4594 | `?` | void | long j | ? | ambig 1/0 (16/0) |
| m4647 | `?` | void | int i | ? | ambig 1/0 (17/0) |
| m4512 | `?` | boolean | com.lineagem.botv3.model.C0728 c0728 | ? | ambig 3/0 (2/0) |
| m4541 | `?` | boolean | boolean z | ? | ambig 3/0 (2/0) |
| m4554 | `?` | boolean | boolean z | ? | ambig 3/0 (2/0) |
| m4612 | `㕚` | void | int i | I | ambig 3/2 (2/2) |
| m4649 | `㲄` | void | java.lang.String str | Ljava/lang/String; | ok(pairs) (2/2) |
| m4681 | `㕚` | void | com.lineagem.botv3.model.C0744 c0744 | I | ambig 3/2 (2/2) |
| m4613 | `?` | void | int i | ? | ambig 1/0 (28/0) |
| m4535 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 2/0 (33/0) |
| m4584 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 2/0 (33/0) |
| m4568 | `?` | boolean | java.lang.String str | ? | ambig 3/0 (34/0) |
| m4572 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 3/0 (34/0) |
| m4653 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 3/0 (34/0) |
| m4522 | `?` | void | android.graphics.Point point | ? | ambig 1/0 (4/0) |
| m4532 | `?` | boolean | java.lang.String str | ? | ambig 1/0 (52/0) |
| m4501 | `?` | boolean | com.lineagem.botv3.model.C0728 c0728 | ? | ambig 4/0 (6/0) |
| m4571 | `?` | boolean | com.lineagem.botv3.model.C0728 c0728 | ? | ambig 4/0 (6/0) |
| m4666 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 4/0 (6/0) |
| m4686 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 4/0 (6/0) |
| m4526 | `?` | boolean | p062.C1459.C1460 c1460 | ? | ambig 2/0 (7/0) |
| m4585 | `?` | boolean | int i | ? | ambig 2/0 (7/0) |
| m4566 | `?` | void | p062.C1451.C1452 c1452 | ? | ambig 1/0 (7/0) |
| m4529 | `?` | boolean | boolean z | ? | ambig 3/0 (8/0) |
| m4591 | `?` | boolean | java.lang.String str | ? | ambig 3/0 (8/0) |
| m4629 | `?` | boolean | p062.C1459.C1460 r19 | ? | ambig 3/0 (8/0) |
| m4521 | `?` | java.lang.String | boolean z, boolean z2 | ? | ambig 1/0 (428/0) |
| m4499 | `Җ` | boolean | java.lang.String str, p062.C1444.C1445 c1445 | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4515 | `Җ` | boolean | java.lang.String str, int i | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4518 | `Җ` | boolean | java.lang.String r9, boolean r10 | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4528 | `Җ` | boolean | java.lang.String str, int i | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4544 | `Җ` | boolean | p062.C1459.C1460 r19, boolean r20 | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4586 | `Җ` | boolean | java.lang.String str, java.lang.String[] strArr | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4601 | `Җ` | boolean | java.lang.String str, int i | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4625 | `Җ` | boolean | java.lang.String str, int i | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4645 | `Җ` | boolean | java.lang.String str, int i | Ljava/lang/String;Lᱽ/ᜩ$ᡋ; | ambig 9/4 (0/0) |
| m4582 | `ỽ` | int | boolean z, boolean z2 | ZZ | ok (0/0) |
| m4509 | `?` | java.lang.String | int i, java.lang.Object... objArr | ? | ambig 2/0 (0/0) |
| m4560 | `?` | java.lang.String | boolean z, boolean z2 | ? | ambig 2/0 (0/0) |
| m4538 | `<init>` | void | java.lang.String str, java.lang.String str2 | Landroid/content/Context;L〡/わ; | ambig 2/3 (0/0) |
| m4553 | `<init>` | void | java.lang.String str, java.lang.String str2 | Landroid/content/Context;L〡/わ; | ambig 2/3 (0/0) |
| m4574 | `?` | boolean | java.lang.String str, java.lang.String str2 | ? | ambig 1/0 (10/0) |
| m4589 | `?` | void | p062.C1451.C1452 c1452, boolean z | ? | ambig 1/0 (11/0) |
| m4561 | `?` | void | boolean z, boolean z2 | ? | ambig 2/0 (15/0) |
| m4676 | `?` | void | boolean z, boolean z2 | ? | ambig 2/0 (15/0) |
| m4577 | `?` | void | boolean z, boolean z2 | ? | ambig 1/0 (23/0) |
| m4563 | `?` | void | boolean z, boolean z2 | ? | ambig 1/0 (26/0) |
| m4631 | `?` | void | p062.C1444.C1445 c1445, long j | ? | ambig 1/0 (43/0) |
| m4503 | `?` | boolean | java.lang.String str, int i | ? | ambig 2/0 (5/0) |
| m4683 | `?` | boolean | java.lang.String str, boolean z | ? | ambig 2/0 (5/0) |
| m4569 | `?` | boolean | int i, int i2, java.lang.String str | ? | ambig 2/0 (0/0) |
| m4611 | `?` | boolean | java.lang.String str, java.lang.String str2, boolean z | ? | ambig 2/0 (0/0) |
| m4534 | `Ἤ` | void | java.lang.String str, int i, java.lang.Object... objArr | Ljava/lang/String;Ljava/lang/String;Ljava/lang/String; | ambig 5/3 (0/0) |
| m4583 | `Ἤ` | void | final java.lang.String str, final java.lang.String str2, final java.lang.String str3 | Ljava/lang/String;Ljava/lang/String;Ljava/lang/String; | ambig 5/3 (0/0) |
| m4600 | `Ἤ` | void | java.lang.String str, java.lang.String str2, boolean z | Ljava/lang/String;Ljava/lang/String;Ljava/lang/String; | ambig 5/3 (0/0) |
| m4603 | `Ἤ` | void | java.lang.String str, int i, java.lang.Object... objArr | Ljava/lang/String;Ljava/lang/String;Ljava/lang/String; | ambig 5/3 (0/0) |
| m4604 | `Ἤ` | void | final java.lang.String str, final java.lang.String str2, final java.lang.String str3 | Ljava/lang/String;Ljava/lang/String;Ljava/lang/String; | ambig 5/3 (0/0) |
| m4573 | `?` | boolean | p062.EnumC1463 enumC1463, java.lang.String str, com.lineagem.botv3.model.C0744... c0744Arr | ? | ambig 1/0 (10/0) |
| m4617 | `?` | java.lang.String | com.lineagem.botv3.model.C0744 c0744, p062.EnumC1463 enumC1463, int i | ? | ambig 1/0 (11/0) |
| m4640 | `㪕` | boolean | java.lang.String str, int i, boolean z | Ljava/lang/String;IZ | ok (2/2) |
| m4517 | `?` | boolean | int i, int i2, int i3 | ? | ambig 1/0 (36/0) |
| m4550 | `?` | boolean | android.graphics.Point[] pointArr, int i, boolean z | ? | ambig 1/0 (4/0) |
| m4615 | `?` | void | java.lang.String str, int i, boolean z | ? | ambig 1/0 (6/0) |
| m4671 | `?` | boolean | java.lang.String str, java.lang.String str2, boolean z, boolean z2 | ? | ambig 1/0 (0/0) |
| m4547 | `ᕎ` | boolean | int i, int i2, int i3, boolean z | ? | ok(manual) (4/0) |
| m4588 | `?` | boolean | p062.C1461.C1462 c1462, boolean z, boolean z2, boolean z3 | ? | ambig 1/0 (8/0) |