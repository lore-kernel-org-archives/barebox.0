Delivery-date: Mon, 07 Dec 2026 13:03:25 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXRF-007HoB-2r
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:03:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3B1B0205A28
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:03:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=U0YYgbxc;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="tI6KMe/N";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645005;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=HJ4skdAl1KJ7y+PGhBRdh9Dt9z1Z9nIzvRsIDXQ2Co4=;
	b=T4J/9tO3jBy5a2OfU9TwibAGFkIkSM00UcbPffUCNJ6+/moHR5fyAwTiClfsK/NVtXYdz+
	LgehRBIAKoliLTlKv1undqqyJdO/TxpFz/efk2rcHC/0zl0GVs0LRnWBTC3hgl5jOZhnf6
	OiNWvCeWFmzwWolOHUJbumPkUSV5p3tMO7DdKTYEIbWEtCHkDpkq6U2gW2IQ8WlWmVwgO4
	HdK9d3kcAB4x8IGVyWRtFEmZ78il4cCFxRxWhfTzhZafeVRwTshlpHWr8HT+7WWZ7J2w1b
	aunpu2g6+N4aBLC5DMZB9wSTj3oyJ/Q/KZmiWr3jrfTQd+QMdEbhpgQ6HoRb5g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645005; a=rsa-sha256;
	cv=none;
	b=Fc37Sgr0wlAnq7qNMiXYRudO93errKKsINWmbs6n7Qd3Wa0KRiN3FNIG6DpZoXsVe6+xU8
	GBbZGaH3qGUZxnoYpzQrxaAp7SxbBTz4JklgYqaSFwXczvSpcW+s8cmwu/FMuzXytd66WP
	Zfi9VPwDD05/2L6jT4kV7vX22G9VBhEuImi501s2NWzbMfmacfngM+1D4/fDOtuMKXSEwZ
	ERZ1Hdig/NpT5Fzm+Wa5oZFC+cReTdnyJ8gMNZiZxTpQWxXbPxbp+4HEpAKzGvvQr53dkP
	pSExs9+YBjlSBZz5QHcBZggzZTFADfo2LCP2bEJrh9t90WF4uWTTiyT2kA1MNg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=U0YYgbxc;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="tI6KMe/N";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HJ4skdAl1KJ7y+PGhBRdh9Dt9z1Z9nIzvRsIDXQ2Co4=; b=U0YYgbxcwH2lZb
	lr4KEqHbdYu9DV00h08tC2nBkUgbsWX0vLMkwL/fsQGpWV70DdHlCha8KdiK99d/11OcCZJB7wR7M
	e5Pf3l6T+ipRqCD590Uu3KSLRjRwKKxMFWZgkTuN2hwRs/Oaq7lyPIBWGufh3jwVyEJ5GRH5F6Hcy
	CGnCDtzgLJ11rvI4gL0pZyvkWPB/RNugZRpR7y8KUngDpwO/IIvvj1bcAf4P3gX4/rv2BpSH9SkM2
	5xnI6/qyn5TCZOBGW9HtjDYVuMpdOZ2dKKVBQVbVtgbEiQC2qCuq8qeVzJ+W9d2Wr/X30PdJXLAol
	82sL9P7JWVMDQna9DBZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQH-00000005Uv9-1kgv;
	Mon, 07 Dec 2026 12:02:25 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQD-00000005Unq-37Sa
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:23 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2715840f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644939; x=1797249739; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJ4skdAl1KJ7y+PGhBRdh9Dt9z1Z9nIzvRsIDXQ2Co4=;
        b=tI6KMe/NHboTdph143DQpZSvkKUmT75fB4oJRZl1rzV7bzPuSx1oIj/mkylhgxWEXw
         QpfJ/KdsRWev2hdcQ05ZdKidbypxUdx7+K/lQE/tRih4iUJkfaj8s+Xz94CkeuG46bNJ
         +2vNX7R7TnLwncHqAzmgIU5ucQ/IJpcjamtmm2+w2nSFfwK27BPAJLKv2LKRJqTih0Uh
         TcQxgq36OkBvD0gEgvFfiabcX6sO9YreFjncwi2Nqpyply5dWaJ+x0OK+W/iZtQ7SdRN
         IhQN9TsQkwzBOMcljLOKS8Eqo/fvQBpaJko8O1JUOGRQVhVzkGBnnoeHFxq8hQjFFaSw
         qf8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644939; x=1797249739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HJ4skdAl1KJ7y+PGhBRdh9Dt9z1Z9nIzvRsIDXQ2Co4=;
        b=YFUjr5jTWtiJhOp2xJbDy2/aRRUNAmlsHkRpN80yGpSiOe00eHzv3E/SwH3ybVJHK0
         +Z2T42mwA3H2Ac7QE0i15xU1/x6abo4BX/0XVte2nvKOJXBv218g9lVYnNaoNjgogcBf
         yO2ncNzgQG3NktF0XlfCGw7YudqHc6ZUhAa7ZSfEWmGAS4sqtTIYCzh2dx8+D8QWZzfK
         MabDRMYbuO5Ed1DrtuGmm42YNEkfuoA0nrsaGwSKO0lZ6sY3bl+YlawVGOZK2wgD8AqX
         c/IaoYXexR0MGW58JxaY3lVldxhetSUdTAgWbKcSrX8b1ScLWPyFoL1GgMfRbZSUyvYn
         9RLg==
X-Gm-Message-State: AB4q+uFAA55GBBg2c2thLciGPfBcu1Zpo0TKTIZFaXIw8hU3FZi8rEPb
	P3OC1rolFpjMXQWb4oGCF5peEciJ01dZVct/VSxcMQBky/tk6XMAKQV5kGa78ADg
X-Gm-Gg: AZFdTZfJ0gqAtxR5UENP3lf62PRwPk18w8TQBAYUrFKnMIg3gesmjfaTKyQTr5vSEnD
	c01ub1ugZwUyCwds7algt2oUumohXGoEWnvpEXA6iIMV1B2dIPj5P7BjrU51daIH/s0E6s/rfCR
	P7Qk9MvZco7TMHaextnS4B8zw61BxshJ2WuB3GeBlAzJyunzfIfU53L8nnXP7S0OjQvqqzrFqeC
	hlNNw0fAYn1vyhaFrCXn+VorIkEnL2DgWTWAxgUuSXEN0nxTjxlXqryvmncJDoXmIOrJ5cR/9Ej
	4m/bkqjECTIvKRPiAGDKKbxucVc7m/A5kN6qKItNUr3uznQk4WRDhXH3R68k0sxmq963mCG2eEZ
	bONm5bd4BWsbBeTZgMFp6MViWLOJBsJoahsWHwjagcp+vNcelGUg7n5O8h0kgTH/ev2xbY7OWnv
	/0djHHQ/molHZdtmwYUt1clVEQg4XkJVK03YBvkBb4gmoLhFxkBlXNUqTA4gEZ+FEuqrsSyq1/N
	BZy73CF6LRNJ1DAPSFhyQBPXvNI46brK0TUcAiQWQ4frNirfyOt2IAHWKKprjNnYTNyZiUpexd1
	BSDPBmdLUIbtv4gv94GIFCJMVd1UHaxGZg==
X-Received: by 2002:a05:6000:27d4:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4d1e2a133d6mr15002466f8f.6.1796644937949;
        Mon, 07 Dec 2026 04:02:17 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:17 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 07/30] commands: bfetch: fix build without CONFIG_BLOCK
Date: Mon,  7 Dec 2026 15:01:42 +0300
Message-ID: <20261207120205.1383217-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040221_816223_E78DE113 
X-CRM114-Status: GOOD (  12.87  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  print_storage() iterates over block devices and formats their
    types with blk_type_str() under IS_ENABLED(CONFIG_BLOCK). The formatting
   loop is outside the guard, though, and blk_type_str() lives in co [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42a listed in]
                             [list.dnswl.org]
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42a:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 3B1B0205A28
X-Rspamd-Server: mx1
X-Stat-Signature: gt7y6rwtt6x35xtyd1kz7f9w8c4gfbkw

print_storage() iterates over block devices and formats their types with
blk_type_str() under IS_ENABLED(CONFIG_BLOCK). The formatting loop is
outside the guard, though, and blk_type_str() lives in common/block.c,
which is only built with CONFIG_BLOCK. With CONFIG_CMD_BFETCH=y and
CONFIG_BLOCK=n the link therefore fails:

  ld: commands/bfetch.o: in function `do_bfetch':
  bfetch.c:(.text.do_bfetch+0x8b0): undefined reference to `blk_type_str'

nblkdevs[] stays zero-initialized without CONFIG_BLOCK, so moving the
loop into the same guard is enough; the block list is empty in that case
anyway.

Reachable with ARCH=mips randconfig (BLOCK is not selected there) and
reproducible on x86_64 by disabling CONFIG_ATA with CONFIG_CMD_BFETCH=y.

Fixes: 99285b2c3dfb ("commands: introduce bfetch command")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 commands/bfetch.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/commands/bfetch.c b/commands/bfetch.c
index e5f49bb174..b98c802f5a 100644
--- a/commands/bfetch.c
+++ b/commands/bfetch.c
@@ -570,6 +570,8 @@ static void print_storage(unsigned *line)
 	struct string_list sl;
 	struct device *dev;
 
+	string_list_init(&sl);
+
 	if (IS_ENABLED(CONFIG_BLOCK)) {
 		for_each_block_device(blk) {
 			if (blk->type >= BLK_TYPE_COUNT)
@@ -578,17 +580,15 @@ static void print_storage(unsigned *line)
 			nblkdevs[blk->type]++;
 			blkdev_sizes[blk->type] += blk->num_blocks * BLOCKSIZE(blk);
 		}
-	}
 
-	string_list_init(&sl);
-
-	for (int i = 0; i < BLK_TYPE_COUNT; i++) {
-		if (!nblkdevs[i])
-			continue;
+		for (int i = 0; i < BLK_TYPE_COUNT; i++) {
+			if (!nblkdevs[i])
+				continue;
 
-		string_list_add_asprintf(&sl, "%ux %s (%s)", nblkdevs[i],
-					 blk_type_str(i),
-					 size_human_readable(blkdev_sizes[i]));
+			string_list_add_asprintf(&sl, "%ux %s (%s)", nblkdevs[i],
+						 blk_type_str(i),
+						 size_human_readable(blkdev_sizes[i]));
+		}
 	}
 
 	if (print_string_list("Block devices", &sl, ", "))
-- 
2.54.0



