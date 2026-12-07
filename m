Delivery-date: Mon, 07 Dec 2026 13:07:35 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVH-007I9p-17
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D082E2001FC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rwyOCjGd;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cKcONDwP;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645254;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=vinOg3eFeXJX/o+InGp3EIzoHVJkOQUQQKTaO7Vnik8=;
	b=bscKCcffASgjSDh7uH6xBH70+MJl5bGBvRHDdrZhdd4StMdMJDbC+zpvs/mCCj99jREN6Q
	LyvRtM5c86o084Adf7vYn5lX0+d+ESUZhsIFKBRNtKpN+UBEdYrsNTPNM1E3kshHD2azLg
	tf0uVX+p/VlfmjdRLWZ6doHinpmbnAEB9GrGWvohDhJFwExuT7oey5UFw77IvszzCYj6SB
	VlnhK+w6zW2BGcqWOYEcTt9QTI7dLrfbWPPjjs3ohenzIyzG6izY3GxOERLRnnj6L3NjhF
	5WXNOQPkZW2+lucCx11/JWobG2lrGQT5OnobXSn2byEq2862ao22oteHGNHPIA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645254; a=rsa-sha256;
	cv=none;
	b=BKuJeWFWtsBDt3kuNEN02izXn5xlathGDG9xne9F4JY7czTN5/7BxzhSLMqod2+Dd96aZ3
	/qztohQuEseqjWzGkoLSjkv9c/0FWHmUf5qYGYpsw/s888s7Jq31i/ybsrPOTgl3uHUj6f
	Jy29yCvj2mTbBzVE1BH91YbAUj6ccaFmSvBjD1E9cMZehgZ30uusw3Wf8aS4s3Foolv9ed
	2mGQcj32w2F+dM7ICDJgm80xZjQXnh297kIFfDWrwuJOvfIh/WsukvWuGsBCIwDqC4UsE1
	2gxsBeJqGsHU/7bK3ddTgFlU5CZezN0K19Q8TyNaDFS+wUI6Jo5n3dTXr9gQtQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rwyOCjGd;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cKcONDwP;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vinOg3eFeXJX/o+InGp3EIzoHVJkOQUQQKTaO7Vnik8=; b=rwyOCjGdhSe7GE
	ZVSTu18PRpGTECKvlJJA4QdlynqEXW0MuUaoTz65v9ASWt7yHcTDBOyH89A0AyU70K9mJVoPgtORH
	pgLDTDbljA6Z7SJyzQH2Td+wUCBWEWkNe1Q/KiJfCWTPscFho0Sph6CYHHF1puhgiGIlIIh7wjoBk
	Lt5haAQJExzBnCMbJ0FqQZxGE6aipecdhUW7JYS7YIXILgcioSm7aZi0FY4TNrcHKikJgjA1wlj9x
	dpJWtLtb/0eg1PwBFr+VS7QpSwO0mbJra4Rq5JwVCBAakz2KVotFM5WLswjfXeAeSkvhi8PB6ri/B
	jNf5jYrujVUGtrFmQdWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQi-00000005VhZ-3W77;
	Mon, 07 Dec 2026 12:02:52 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQg-00000005VZd-05VA
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:51 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5235be7be9so471498166b.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644968; x=1797249768; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vinOg3eFeXJX/o+InGp3EIzoHVJkOQUQQKTaO7Vnik8=;
        b=cKcONDwPXF9txHjRHaxVNT+8Tpu1Iz5qBI3YVLxcCGlM2S5DIbZBCcTDmcsgKxG8q8
         G9oV2b5DQNgaMiXz9+fMi6roMLz+oOYj2wv6P1BWU9aG5UUTVVViEaxD8LOQIVjVq2ON
         7jhWIbYlV0Scnx1p/X3KmBVQqUYGGhVCGxVVNMM0ddZnio+jpkqlRWM/gRxmGwoPqTjC
         L3bzsYz8zn6K0lWMCas7JJ4JjfXYFzUsIU5hTbdG/d8E8XS3d7tRHjH5LaUFVeZAFXhY
         nuWEWZ8XQXa7D35b0tiDagMotOt2gXhw6ibE3zXThzswLQMI6o51h5QqXykLfrjhidEw
         hO+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644968; x=1797249768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vinOg3eFeXJX/o+InGp3EIzoHVJkOQUQQKTaO7Vnik8=;
        b=LWItOZr7mTJ2MUP78PR5TW+bXj6MtZAUeECJhO6S1tR1z6U53U3eg2QyQCVGSRmJPG
         bKG+zt74Z7Dw5gIahi2sRyyUJ5XivQs3Rv+4SjF8mvBEXpQrcgrCkPTA1a2horuo5+sm
         TL6u5Trqz0dK5NwC+h1xRhHmEI99SbiWWyC5WA7qgU3w4P3UBPkcLbKhzH3/dAJ1PTFC
         uFZvkkOnuSTjREsmc8I/1Gs+oj2lV1oERqB6HE08Mp974zCZrYa/f8BAA8+uY0goZwsT
         cQlvp0vKho+4d0tX+QiHe/ecRjZsarZUgLngWOIsG74uvFSN7EW9nX088XLreFYYgqZe
         /0mg==
X-Gm-Message-State: APuU4Z+nCbXfjtlHq7tI6ZRTc4Dpq5odlDR6K8YPQIW8nJbTdq/iqNIh
	Ax4jjCNgA9kwThU4rPi49x/ht7cJadjE4Yx/JSxgjFEOrmuxQpdzhaDgjSCH2wi0
X-Gm-Gg: AZFdTZezBQH/bjD2/Q69aW2v9IMl1lm2Qp/QaJh8DKyGmEzqfbv0fPY33CXCqGvue71
	l/tS9ZUZ9IKqGE4t3WXAL+/YhzuM8jeZMXx0LtqZvfbGJzQV2VbraBbtnVP2vKwLJt6v8cm/o0j
	VATpjuu2u+yArdHdvLsLnsyF4Yn8+hwiYVExdxjp/3B6GVDPv8bc0MyZXR5LFQ3NMXqiLmvGQOh
	YDGydT/3Z3LGy63uNJJ72s1RZnBI59ept0RGXKW5uJoun8sZ21rM9Lig1r5xgh3cS4zqA/MBXke
	Gd/UeKdj6lyf/nM3nnJjpE5GAqEWBRxm6CxJDxESENDmt7d49seJo/Oruz2BpgRv12Dt7hxAMOV
	fq7xmJlAruPw+jARLb538/K490s+kDh4v1LyMs8IQVTPGQW9pUbFkhO9vFFYLyZIvmHNCwFRAG8
	gQxGLD4VW+Ddw3GVKEe0MI2el1S/gutg9i5p6FXuxerntOXFl7rEfGO+Qsf+LDZyvZ1I7EcU1+Q
	4N+oZ1wdmjFum+vNkw/1V8MneKA3Lj4h3VhbMu5MyS3ENxKQdN22ECfY8QcXuJpulptcuMfN3g0
	+glpdMfA+sDuGmLi6chUL/lcvxKA7fs+yw==
X-Received: by 2002:a17:907:868f:b0:c55:4945:37e4 with SMTP id a640c23a62f3a-c5549453a53mr276682766b.32.1796644967782;
        Mon, 07 Dec 2026 04:02:47 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:47 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 30/30] ARM: omit the frame pointer in Thumb-2 builds
Date: Mon,  7 Dec 2026 15:02:05 +0300
Message-ID: <20261207120205.1383217-31-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040250_101873_7ABDF7CD 
X-CRM114-Status: GOOD (  12.94  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  multi_v7_defconfig enables THUMB2_BAREBOX and the ARM SCMI
    protocol, so drivers/firmware/arm_scmi/smc.c is built, and that does not
   compile: drivers/firmware/arm_scmi/smc.c:151:1: error: r7 cannot be used in
    'asm' here 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:636 listed in]
                             [list.dnswl.org]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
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
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::636:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: D082E2001FC
X-Rspamd-Server: mx1
X-Stat-Signature: oxcoiknfqy5uygrzu11mqks8t3ewidb8

multi_v7_defconfig enables THUMB2_BAREBOX and the ARM SCMI protocol, so
drivers/firmware/arm_scmi/smc.c is built, and that does not compile:

    drivers/firmware/arm_scmi/smc.c:151:1: error: r7 cannot be used in
    'asm' here

The call goes through arm_smccc_1_1_invoke(), and arm-smccc.h pins the
seventh SMCCC argument to r7 with a register asm() declaration. In
Thumb-2 mode r7 is the frame pointer of the AAPCS stack frame, and GCC
refuses to bind a variable to it in an asm statement.

barebox only ever adds -fno-omit-frame-pointer, for CONFIG_FRAME_POINTER,
but never asks for the opposite, so the compiler default stands. On ARM
that default keeps the frame pointer, which is what makes r7 unavailable.
Linux has the same conflict and avoids it in the Kconfig layer: its frame
pointer unwinder depends on !THUMB2_KERNEL. FRAME_POINTER is not user
selectable on 32-bit ARM here, only forced by ARCH_WANT_FRAME_POINTERS on
arm64, so asking for the frame pointer to be omitted is enough and keeps
the Thumb-2 size benefit.

Verified on the NixOS host with arm-none-eabi-gcc 15.3.0:
multi_v7_defconfig now builds, and imx_v7_defconfig, which is not built in
Thumb-2 mode, is unaffected.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/Makefile | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index 2da9a2a4a4..cc60ffa292 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -95,6 +95,15 @@ AFLAGS_AUTOIT	:=$(call as-option,-Wa$(comma)-mimplicit-it=always,-Wa$(comma)-mau
 AFLAGS_NOWARN	:=$(call as-option,-Wa$(comma)-mno-warn-deprecated,-Wa$(comma)-W)
 CFLAGS_THUMB2	:=-mthumb $(AFLAGS_AUTOIT) $(AFLAGS_NOWARN)
 AFLAGS_THUMB2	:=$(CFLAGS_THUMB2) -Wa$(comma)-mthumb
+
+# In Thumb-2 mode r7 is the frame pointer of the AAPCS stack frame, so the
+# compiler rejects any attempt to pin a variable to it ("r7 cannot be used in
+# 'asm' here"). arm-smccc.h pins the seventh SMCCC argument to r7, so the
+# SMCCC and SCMI code does not build in Thumb-2 mode unless the frame pointer
+# is omitted. Linux solves the same conflict by making its frame pointer
+# unwinder depend on !THUMB2_KERNEL; FRAME_POINTER is not user selectable on
+# 32-bit ARM here, so omitting the frame pointer is enough.
+KBUILD_CFLAGS	+=-fomit-frame-pointer
 endif
 
 KBUILD_CPPFLAGS += $(CFLAGS_ABI-y) $(arch-y) $(tune-y)
-- 
2.54.0



