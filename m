Delivery-date: Mon, 07 Dec 2026 15:07:18 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaZN8-007Jt0-1I
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 15:07:18 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DA60C2017DC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 15:07:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=J+KHHy0U;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=f6gpwVUK;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796652434;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=OfalWd2mu0g50DfeKqNBasCahhhEMccQXtou6NtQTVI=;
	b=TXUSN+h8JJk8XYzoSJn2qKFrnKwdApGJAHVTO7poTHN2oDkk2GX03SYHEckPbhvXgC/ri5
	tpNN4nztdMvVofWTVJmAwcAIiePNbcYxU3XT0plSENrVnqt4xXbJtIFjSfVHNQJ/mUOjAt
	kSvP+ZjgaMSk0WnAPLPSfxoQn3uz8H+9PQPPZCrz5MBeYHoKxfzAdWiT2y/J2caSOIfA9Q
	z+DnBc1warxgty/JVdutCADFGZTv4uK/x7xrmOXCXXgPPuUs0UldltOhSuCuOKcocz8RiT
	nUeskUsTt2WnypZ9QvpgmJpi6w0k2bK6MjInnh0t62+37LslXewBBf7aRGU+7g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796652434; a=rsa-sha256;
	cv=none;
	b=EXnm68d0dhUjxIGyXiqGQunYyFbxatxaJfuka9ySCTZEifCF/4ItAAAd5xFgnUKZ0+nYuL
	cj4aJLuz8dgEyJlMB2zqeqrg2MERgJGft+YjjhCl99zSCdhktFrQDgeVViozRoum6uQkto
	kScI/SMXvE/fCceh/RBEn9aqvdyUmHXS4VcYFJonF3m93wXUNtWxOcIjfY8H80BPz6GsLg
	MfIAgwZ9QNHuvc7kzZs8I23/VvWX54ZODHwnYyDmfma4KUgOxwCfFbDq47r4e/zBu1BvS0
	VkjgfuK6Tct8+fwVqQ5EgSBfHoQRmAvB4kZAWXJLlwfTUeRf/nNXL9EDPOlGEw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=J+KHHy0U;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=f6gpwVUK;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OfalWd2mu0g50DfeKqNBasCahhhEMccQXtou6NtQTVI=; b=J+KHHy0UH3WEMw
	e9KajIdkED4Sh2gbNIGX+ldqbTQLBpsH58MUzYwAbtZ0lafH8NPFxOEMnf7hU7RLTSyYQSsHGZERO
	A/QuIXohzC2omKTfzbLRX2eaNV8UyJkew1etuDiFP1ZYxh5nFCnRuP32No2J4SgxDBYUQHsD94FR9
	El+t8YwoIddDjs+qYuvq/QxX9QlVt0fH7yNGjTDgnjht8y01zaV6fojCzTxi4y68C8YbtUgmzEuDb
	Cs5smC3E4TigQFMeYQ2Y7rJSRbW2YH92WJ46v7+JwZBQ/KW+mEJ2oe7Y3sP6+fIQF5tign+GFlESe
	gaGNbEYMhpS+5PIcnU7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQb-00000005VUQ-3oe1;
	Mon, 07 Dec 2026 12:02:45 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQX-00000005VJN-26sm
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:44 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso4593828a12.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644959; x=1797249759; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfalWd2mu0g50DfeKqNBasCahhhEMccQXtou6NtQTVI=;
        b=f6gpwVUKPnWNq/iLvnO7Hnv3wUv9W0xG1fVTYe47zk4UXcvEfLQFL9+RLYXvV7psWR
         bW+HzWLWoXZNYZeFk7mt6vK0WskbfklVTKqMazgyZF3iw0ldLEm4suUM1CLlfYzGxMiw
         c/rM0JMnzLF2SR1f8Ox8lYD0ocR+6J8GBGWU9ypuXCMVOe27VXi4DM8NrlAhgKdGslsd
         1jrW26NF7R04mpiDKW8ZrblOulsNycrQLRaNnjAfSjMEfJB6P78blRNkAtup66Kfap7c
         tVzU0aZfRSFt7CSij4FP7qG2K4veXjxOZMwXip6+J75MUfrd2bmawPLgY1NRJmP7gsMd
         NFqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644959; x=1797249759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OfalWd2mu0g50DfeKqNBasCahhhEMccQXtou6NtQTVI=;
        b=Fn4RD6CPaa34IBvnTe2e0LiTqdh8Rf/bQXs3CVtk3gJOG33l4ceoVhqH2Sd4ryx3SG
         r5TRLJ499CgC2nzafhItouLrnwmOBODy8aCgnXj5bDd0RHNiYBchtDP5/Ygu0xP0IycT
         C4H4NaUMJnKXa3siYEsqx331u3H4ZjuVswzmaYWcIYOA9stu+vjJ5nY7U5dT1OWfxGX7
         tmBR6Ivm5glu8iQvNmhg0n4dGWlSp2uczsb6ac2SI8j9X7NJh2YKyu8gFoehxwS4U5QS
         9osoqORDg/liyhWPqKRyoHGcDPt9vA3epCNSCec1ijP6SV0TylaQz2zGJdECL0sf8SYf
         +cRg==
X-Gm-Message-State: AB4q+uHj8h3KZl51ZA1tH4zB+InaoaSCb2sQ25ocs5KtPgFhH3lKoqeA
	k+BRZ3DAyGagdPtQLqD6dul8r/aP1DN075KxChkh5Ks+kd4J7Rk7I2X/Yr5+m5WC
X-Gm-Gg: AZFdTZctFD4/aASzqL28d79N5l2K844JBW0mytT4s0diTDybEvDRVJLZzqe0owegEh6
	LdHohTNS+NAXZhh6Mvus7LiecgKFtn7COK+QLry1xQsqRxZNw//K2fMrgMJU+H3gOYurzmPY7eP
	UHHLI2Fymrm0j2/PgG0hnh9z+Bl2pp9NpLJTG64oj7EKXeT608H1FgZDs6C81q+/zm3BagBowAt
	pbnzRIz9SCYxjtSFjB6eHWOOaV3lHthzW7PEOF6xDA0ZySwBcxFqX5ogouPiDH8R2bJTxrCBzb4
	TBGzGBYQcF4pkVr2lVZJu4FQTgq/9swvdTu42j34ES15hFHnKUD12S63eYQYFO9AU/xa/hq5h76
	H8aBzgtSqSv+msgx8D+IRfO2uAdR0kIz33ZHnOF2dNgx97GBZvlmSFahNLRiXryvrObNrMhukgX
	vyLZefVLLjHFkVfZv0LKxhrC6qrOi+N5KdMQ4vJcbn79BWp+sJ7atWAxLE+qCuAhusxLYxn3tzO
	+7Q8KUak6QahmhxSM0Nvz+BGTAt9yWAIhKJzltWRhzdDzgaAgNSnbG57E41ZYO/by6yW+bmcRF7
	TRjyBdLYwQuE+3Z+/cYIwprCPt00shApbg==
X-Received: by 2002:a05:6402:274b:b0:6bc:6dae:9b7a with SMTP id 4fb4d7f45d1cf-6bcc125a542mr4597968a12.30.1796644958850;
        Mon, 07 Dec 2026 04:02:38 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:38 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 23/30] arm64: fix adr expression for the start of the image
Date: Mon,  7 Dec 2026 15:01:58 +0300
Message-ID: <20261207120205.1383217-24-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040241_621347_8199CA13 
X-CRM114-Status: GOOD (  17.00  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  clang's integrated assembler rejects adr x1, _text - . with
    "invalid symbol kind for ADR relocation": adr only accepts a plain symbol
    or a local label, the subtraction is left for the linker and the expression
    ends up as a relocation the assembler cannot [...] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:536 listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::536:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: DA60C2017DC
X-Rspamd-Server: mx1
X-Stat-Signature: ci1ij3fourfu63x47xdixmmpyrtdrwkq

clang's integrated assembler rejects

  adr x1, _text - .

with "invalid symbol kind for ADR relocation": adr only accepts a plain
symbol or a local label, the subtraction is left for the linker and the
expression ends up as a relocation the assembler cannot encode.

The intent is to load the address of _text into x1 so that the stack
grows down from the start of the binary. adr x1, _text does exactly
that: _text points at the ._text section, which the linker script places
right after .image_start with the location counter at its start, so the
value is the same one the subtraction was trying to compute relative to
the program counter, and the assembler can encode it directly.

The same construct is used for the Samsung Exynos entry point, fix it
there as well.

Fixes: cf7081c0771f ("ARM64: board-dt-2nd: grow stack down from start of binary")
Fixes: b88ced1955e6 ("ARM: boards: add support for Samsung Galaxy S8 (dreamlte)")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/boards/samsung-exynos/entry.S | 2 +-
 arch/arm/cpu/board-dt-2nd-aarch64.S    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boards/samsung-exynos/entry.S b/arch/arm/boards/samsung-exynos/entry.S
index e9607f9f74..c40ceb37cd 100644
--- a/arch/arm/boards/samsung-exynos/entry.S
+++ b/arch/arm/boards/samsung-exynos/entry.S
@@ -21,7 +21,7 @@ ENTRY("start_exynos")
 	.int   0                   /* reserved (PE-COFF offset) */
 	.asciz "barebox"	   /* unused for now */
 2:
-	adr x1, _text - .
+	adr x1, _text
 	mov sp, x1
 	/* Stack now grows into the 0x80000 image load offset specified
 	 * above. This is more than enough until FDT /memory is decoded.
diff --git a/arch/arm/cpu/board-dt-2nd-aarch64.S b/arch/arm/cpu/board-dt-2nd-aarch64.S
index 2ea13d20b4..bfe18dcfce 100644
--- a/arch/arm/cpu/board-dt-2nd-aarch64.S
+++ b/arch/arm/cpu/board-dt-2nd-aarch64.S
@@ -22,7 +22,7 @@ ENTRY("start_dt_2nd")
 	.int   .Lpe_header_offset  /* reserved (PE-COFF offset) */
 	.asciz "barebox"	   /* unused for now */
 2:
-	adr x1, _text - .
+	adr x1, _text
 	mov sp, x1
 	/* Stack now grows into the 0x80000 image load offset specified
 	 * above. This is more than enough until FDT /memory is decoded.
-- 
2.54.0



