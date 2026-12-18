Delivery-date: Fri, 18 Dec 2026 14:23:46 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXw2-003FTN-1z
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:23:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DDC9F205BE0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:23:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dmNNUoOS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Io1Hu55P;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600226; a=rsa-sha256;
	cv=none;
	b=Hykwi0Zn4N4ptyVxa3t65jXsH/LGpJjr3owrOTLvvq8KEIT2LsOVTqM/2RNK5AbOcK4u4P
	WUEtgTV+lRgrJ7OrefOaU98GkCg91xyVMf7CvezprrfntKKfPpAUQyEMmsZx83tJeisYsw
	7Qiw1YUYulXOocrXbhBvAaErdoTfM42P5SpObGDo3IjXyuD08pp/Tl1HA11+sCigUsZ6eG
	33+Nk97jVfiSE8ZlRitsdD1zXsG1XPdWR0yH7YQ1SFrBG8g5ik8/D3idH7OBclw1F8NljN
	ARoa2vDwWTN0f1zxtnV/VxLbmxuim/Pon6n5by4Ikx20CYYJfHUgWPuPB6Gk9Q==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dmNNUoOS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Io1Hu55P;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600226;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=/DWoAC1H73Zq2F8aMM/EdGEuNivZkLmMI0kc/eY9x+M=;
	b=dRRIsolzo8qPacIIAM7nPUO3saDpwkrHTgL6hp8hHcDNdnBvig3fNgjV1gicYykqXrTonF
	NEFpBVy5cOOYtl6tExpG1Uue0POvRtlUm8jrk5woLetArEDbb0QzxuM5gcnHOicJfZz5lF
	xAqXNfzbQ3u+nu+XciQnGqCm7lvV2eJmfdPjV0sqQneUyWuvD7F9dy/QOTmGEQx3Xn2D6x
	+waHAxcAZKbLKgpa0V5FnO8vVHlFccvOsTfK6lIRzBh+0hTUqXhkKJ9Gddr5gnUCiEaiun
	bPp4grWPYJqd/GBMY7lQrhkyuM60ff0R9h5Y6YOCgUDyzyG5ukAOUBfY3Juz8w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/DWoAC1H73Zq2F8aMM/EdGEuNivZkLmMI0kc/eY9x+M=; b=dmNNUoOSSiBX6z
	F64Qvc/tqFVk+6l+tzB0kjjIUlCAkd6t1NOlVbQqM5FQ1lc2AdwBAsy4j6IH5JrSsDohCf9hD2T5O
	HMj07HtwHZpaD7Yo0Xe1ai2dSU8heO4uRW24Myynmp+QzIiXFlUOzavsN9rjFpcUtK+wEtfimTlB1
	tfdYf+brYv0fjY+6744gvtpZnzwBYTuo9DeX6DquP2tyGASNUsqGCoX+Y9/dp3kbDONzPuLLp27Q2
	eByqSs4iIksoJNQCvGNTN4H72n9B+xWsjPSRN82Q4zuKPMvSadJ5SqFbkpyXfbqf5blA8XfgzteFt
	GT9mYo7jrVqvAfGBhlig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuz-00000002Z6e-2IwF;
	Fri, 18 Dec 2026 13:22:41 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuw-00000002Z1N-1ivv
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:39 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so16468015e9.2
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600156; x=1798204956; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DWoAC1H73Zq2F8aMM/EdGEuNivZkLmMI0kc/eY9x+M=;
        b=Io1Hu55PqLc/ja5NgquImdw79fbrA1cEmOM4RRB3DPkz2AYYd3rTnUfpgEM3N6hiQm
         Y62be2HR7hkMRCfbbyACZRten/Okim4Xnu/PCQwhhklo//nUTDrKNOIFdqQGMfkA2TfS
         aisFDi4OD8Kzi3lN4toJwszAar6juogISpsyf+Nh+48xlEivPnTx+eryH/Nz5pOEwlAU
         8DFSnYiiMVjLUDEqRGmo9Ls+QRMhBmWke/r5VPcG6TTjCfXJOg2koKTmku7Y5gYje8Hs
         MMwpiHXtygQ06R9m6RKOvfjVPEfiy4M+7SmyAWbT0n58l8HOyhEmgF4cAbBQa6mRG0QP
         NOJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600156; x=1798204956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DWoAC1H73Zq2F8aMM/EdGEuNivZkLmMI0kc/eY9x+M=;
        b=MxDA59+o52dbJ/prmI/ho2IxajlTrZiG8pwaEOChPwKaPYdJmG/bslpu71v7BJ5sfN
         KBJiGO5cRqo4SZihAdT1v5JfbKd60IpGdfeANZU230s89YYKpBAz4Z7DGXy+BHNTA/sn
         Adq6mG6So494d8u+qHhngS1xMKRCyJoOc/Aqj8ygdzutnRW2lUkeSV0KkaIcBUynLJ9F
         DgNQBxUrHWOE34ESrnm61psgkR0gZfg1Ze4Vc9EVDrXPU4FjV2FAv4cLkkUgoigKX7pI
         5DZL7pzIYPENoymDpEP6o4HxwFF8sttYaGISuobdD1SddnQ4mvLOjPiwADFSmkkkQFnS
         Unag==
X-Gm-Message-State: AB4q+uG4NS6oMjngU3B4CoPm4msFiyz8DGrleQNJmYU45rCYOlJgenf1
	raw3H1/Lp5au+qe1klEDo0IpmOAjaaENFiZO9oVcfZ2M7RoJMv+kKT5/kK+POOYT
X-Gm-Gg: AZFdTZfZ+JXD8N4JOPjbUxeK3AGQiHUkHn8XPRPD8wYaCZyLGMLImPay+7jzGlooV9b
	qVH6GAitO+FX3h3O9KgRUV/vZCoEIS0WUePJW7nCkQKSq5AKgCQYEZ7smIh3pdseZsO78g7IgIY
	BaIPKjSeqy47AMYqld+ViqF+tXaAgB7/5cCc7EBfJ1oNvUhWq/Kfh68xSYL8F5ONnLeHd+/NuCN
	Mb3hCIF4emU/lPXpbFmPxKO4drZAvvGY6zYPm1I7T+HZ8nC8iCjPfWtBkZFulDZM1qqn6fJyCUb
	VThWEhswngpPVnTE8XqozaebCf/KOZWvj8HSovprXHmTz0q4omfJEvM2u2gDmNtMPNT2hKG01CT
	ppM0PX6LinQErRqA/wTcWkz+gpXrNRVqCkOalW3P8kj0NZPpuMp2gQYhoEg00r2kMeocEx9BTsg
	MpptWHB3+97vYXEsh5WPg/3T2sKbJjZtOn4sSlrOAth9DK6Snn0N5TUmZ/KIdC/BGrQz0O+FtHV
	4pekX3fu9hcNGR0HJoi7q2cNK+3Ezvkc7RmyIhn7uCxfcFevEpbamNHPietrrbvAMkrvdys6t2r
	ZtRlvb23HdWl+pA++FDVsd88Ae03cidfL32EQhOf6efgc4MCnf+WljFCUEmsjiyGZUpg+gpK2mO
	fE9KZNQpAlT2G8j0=
X-Received: by 2002:a05:600c:8b63:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bda5f6814amr35104355e9.29.1797600156252;
        Fri, 18 Dec 2026 05:22:36 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:35 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 07/14] powerpc: mpc85xx: lock the initial RAM with a hand coded dcbtls
Date: Fri, 18 Dec 2026 16:22:13 +0300
Message-ID: <20261218132220.1828138-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052238_470232_BAD20D02 
X-CRM114-Status: GOOD (  13.71  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The clang integrated assembler does not implement dcbtls,
   which the switch_as() loop needs to lock the top of the data cache so that
    the initial RAM used as a stack survives until DDR is up: arch/powerpc/cpu-85xx/start.S:464:2:
    error: invalid instruction, did you mean: dcbt, dcbtds, dcbtst, icbtls? dcbtls
    0,r0,r3 ^ 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32f listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: DDC9F205BE0
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32f:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: hw7rgjxfqrizqsdd3umf4y9rm86opk7q

The clang integrated assembler does not implement dcbtls, which the
switch_as() loop needs to lock the top of the data cache so that the
initial RAM used as a stack survives until DDR is up:

  arch/powerpc/cpu-85xx/start.S:464:2: error: invalid instruction, did you
  mean: dcbt, dcbtds, dcbtst, icbtls?
   dcbtls 0,r0,r3
   ^

There is no replacement instruction that locks the cache line: dcbt and
dcbtst touch a line without locking it, dcblc and dcbzl only exist on
e500mc and later, and dcbzl would additionally overwrite the line. The
loop also cannot move to C because it runs before a stack exists.

Hand code the opcode instead, in the same way ppc-opcode.h in the kernel
does for instructions older assemblers do not know. PPC_RAW_DCBTLS() takes
the three register fields as arguments, so the call site reads as the
instruction it is and the encoding stays in one place. The value was
checked against binutils with -me500x2.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/start.S    |  9 ++++++++-
 arch/powerpc/include/asm/cache.h | 11 +++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/cpu-85xx/start.S b/arch/powerpc/cpu-85xx/start.S
index 10b845f877..a2a488d9bc 100644
--- a/arch/powerpc/cpu-85xx/start.S
+++ b/arch/powerpc/cpu-85xx/start.S
@@ -461,7 +461,14 @@ switch_as:
 	li	r0,0
 1:
 	dcbz	r0,r3
-	dcbtls	0,r0,r3
+	/*
+	 * dcbtls 0,r0,r3 - lock the line so that the initial RAM stays in
+	 * the data cache until the stack is no longer needed. The clang
+	 * integrated assembler does not implement the mnemonic, so the
+	 * opcode word is used, as ppc-opcode.h does for the instructions
+	 * older binutils do not know.
+	 */
+	.long PPC_RAW_DCBTLS(0,r0,r3)
 	addi	r3,r3,CACHELINE_SIZE
 	bdnz	1b
 
diff --git a/arch/powerpc/include/asm/cache.h b/arch/powerpc/include/asm/cache.h
index 0315f48621..769098bf26 100644
--- a/arch/powerpc/include/asm/cache.h
+++ b/arch/powerpc/include/asm/cache.h
@@ -17,6 +17,17 @@
 #endif
 
 #define	L1_CACHE_ALIGN(x)       (((x)+(L1_CACHE_BYTES-1))&~(L1_CACHE_BYTES-1))
+
+/*
+ * dcbtls r0,rA,rB - data cache block touch and lock.
+ *
+ * The clang integrated assembler does not implement this mnemonic, so the
+ * opcode word is emitted directly, the same way ppc-opcode.h in the kernel
+ * hand codes the instructions older binutils do not know. The register
+ * operands are part of the encoding and are passed in.
+ */
+#define PPC_RAW_DCBTLS(t, a, b)	\
+	(0x7c000000 | ((t) << 21) | ((a) << 16) | ((b) << 11) | (166 << 1))
 #define	L1_CACHE_PAGES		8
 
 #define	SMP_CACHE_BYTES L1_CACHE_BYTES
-- 
2.56.1



