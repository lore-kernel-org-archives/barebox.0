Delivery-date: Mon, 07 Dec 2026 13:07:36 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVI-007IAj-18
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:36 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D131A2024B9
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:35 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BTaFT5ep;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TZr4XOw9;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645256;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=hYVTEKXjc8GhJ1MuyKwPzLZFfT20Y4pqnMs2kg/Xf58=;
	b=LQGed9ClfDohszk2oNGVxnsnyg0lRORkW/d9Eoz1LFQ/qavYCs48AklGGazt4bA/sgzeHK
	DZpvp9IBQ4pbdp5sKbbl2Z1LgJNh9mAsUeHRlvu/ZphA97jlVjW48CCiW1If0zsm1g7w0h
	mhWHHA9YOB1tB3p3dHmKM+htFAEHbGIDmPJeYPYS9azgdtDjWOIqCgpkSSwuEPfsc6CySK
	D2fMfaBoTf59iM4iHTeAp6lN05E0y8Xx7EfaFNTnfiJlEUsdLRaEgCsRBOW+NyOuV4UlbT
	Tjfa5Pa2+0anjC2eMAFNE2a0Mt4dNrcxYsul5LORG/YSZ9Z51riIJdIUuuJFpg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645256; a=rsa-sha256;
	cv=none;
	b=fO4uq8Y0WcBf9T3MBlmq9LxRAkV4M+mcJuWIP4AE0xsU8equCDEsY9TrPdo3zVLXWjG3V2
	TnINmKZwlk8khztj6875oRfIRJBUkrvD5suJqUS4RLouA+DstGdBA2cBsX/V58pChr5PKj
	/LbuUwF0nbSDeHqxpMEJ7iwr6h87pE2voZPe17YIlr/Nv7DkR12aAdOleLRdYG3ydCcR54
	olmTxdawadByO9XsqcbxF7ud7jczEnvyAy78Zo8tm55ilXf7274aR3mA5+je3clVVAQ7ZV
	u8W8ZAg4ASQprtV/S81GNJq2yFiDU8g/LHki0lk4E5FLYYHx/PC5ZO7uJOh8QA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BTaFT5ep;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TZr4XOw9;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hYVTEKXjc8GhJ1MuyKwPzLZFfT20Y4pqnMs2kg/Xf58=; b=BTaFT5ephCe0Aa
	5v3Juf8liZBESM6K7FjULo0SZZnxXT6h+4N1YHKvSEu9A03tn2EoAB977rdPjPPBl9tn4DBqh+F1X
	Zb0eg6+G5/KlA48CQcqvqqhRfkX27U3a2LiVkf+El+HHu9HaDAFu1ocn69TNay4FrFIiLX2xnmey4
	V4JcwK1y1DQelIUyMq40EfBMuNJg2tQudyZ8gKhZ9jWmBfp7B8h8Ru0camE4uKjj6pLxagbt2649q
	pjlhqHqsjXw/pxsoQqRm0oZyvMdVwcV1WTLOK7f2eyPwhwKzLxvSBYpQ5+ECAChnSZ/qcMMUBBsKV
	t5WDNhg/fVSX3IT0lMZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQe-00000005VYZ-0mQu;
	Mon, 07 Dec 2026 12:02:48 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQa-00000005VQM-2MIC
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:46 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so4332888a12.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644963; x=1797249763; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hYVTEKXjc8GhJ1MuyKwPzLZFfT20Y4pqnMs2kg/Xf58=;
        b=TZr4XOw9l4h3nWZY3ZzUxt99c5hn5NJF+MvCJLo7PXjBi8Cry5jZ8S1Nj44KnIVByS
         oDMMoPGoz/AW4bzWl5PFePjyaEphwAZBwZ5KnHV5syHsVDxMd3Ke7R9XVjJdxMMx6L5K
         KJoBa+SnWch0+NNVHBsUoiyR0cMHZQsDU3gmK7myU/Ltop+ziTi+riXEkr3/7gHkPdts
         P7AZ/3YpYcj/kJUd9tRV093V5gP+885B7tIwtS4kK4AQXo9kCmPKEPnbjaOg5FPd54nQ
         eGY+WmuyS0cYq1PEB1kWqCLSUqDYvq4Yai2xhiCi5ixGlxOQsDtNguxzu0hxfNn3Cdh+
         00NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644963; x=1797249763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hYVTEKXjc8GhJ1MuyKwPzLZFfT20Y4pqnMs2kg/Xf58=;
        b=xaLSCnV7kBM0eD6dQzpXHDk99bS+XSVZzUNKNQkj4MiXZHB2jmcpCsKJ+7KMnp3CKH
         wMODnWHGoIw6eSZfT5SgQI4nOHv6r7g6kywAmTmTE2uibAmbFQYdW2Qamf2anz/KeH3o
         JgIYHIfrfi8Me+QDwTvFsH1wVTwa4yVzH/LZBzDIg5EvhdrzLR5OLpuSDwLdQrE99LBC
         gk7F2npI0E+6y/UwGTYkOV8MwXqdMhtjmqagSV+O9QtB0DVxwIqolw/28UyLW+rTOpxH
         a6zDQBl/T6+Aqm+hQ2vEH/QN5sB+1rPwz0xB77FUj5Osk1zbeTGl5fxPaNE8LoNKJaz8
         6PAQ==
X-Gm-Message-State: AB4q+uGIUIRT26YTnW0qOYIQgToM8UXq67soJn45M36WFsBXU0scQ4R2
	n0ok9Y+suDhvKsxL8LKmySW8OzMGebq7mC4RcBzZTBfMTX2Jm3shDFmniHn0UsKL
X-Gm-Gg: AZFdTZcbpt6PAi4er4/tr1nowtJN1/PFbDkosyK15caCw6I9gqOG6MBdCwqXNpkw9sl
	/bWamf3XVkGMp/aQphjVvKZlCBKPE03ePTDNSGb+pv+LpjchCiVNaFrWX8N0g77pbkAopGzOqRL
	bflBhEq25mLmFxasz1j74n4ToFkOx1ov5K/mR3WEOl3ikAjPEIBWOx+Ep+gnyD4ns5vYAYNSxuj
	2cOMG4d4pu6QTyqYSCK1yJj4GX3fAwPYWZn3KGTg6Rybx+VnqbAgEx9wWn7gEM0AWdbSfzjFXcz
	8ALmm1rDOE1K0jP3bir9td+YB/3Q4+ouikeqsfUXeNO0nTjm4A14Sb/GSjggGWnyeoSVFSOYB5c
	N1MIWBN0L8594RIBLMK246EianUABVQU/BdF3N0v8EqgGRG/YRqShU6/vn+2WMcWGDBIyVvZX99
	Pxj/SSKmDgYGCA1dI0Fv5vHvovdnIZvKeFgQhEn4rQXVmqM34TsfKkDeC7yB/gFONAu7+qczuCK
	JDFoYfC3OwNSxluA8XooK84PTgP+jf6sR4LoHIOW5fCjWOhWIpvZSIAo85zmvt1LPjbXQLZQifi
	lSOWEp+JgWmUf6tEOO1wacM9hMnG+YwuAqs=
X-Received: by 2002:a05:6402:5c9:b0:6b5:8cb3:5e19 with SMTP id 4fb4d7f45d1cf-6bcc1f30c00mr5378201a12.38.1796644961327;
        Mon, 07 Dec 2026 04:02:41 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:40 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 25/30] arm: widen the DAIF operand to 64 bits
Date: Mon,  7 Dec 2026 15:02:00 +0300
Message-ID: <20261207120205.1383217-26-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040244_652078_1545520A 
X-CRM114-Status: GOOD (  11.37  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  raw_write_daif() moves an unsigned int into the DAIF system
    register through a plain "r" constraint: arch/arm/cpu/atf.c:9:51: error:
   value size does not match register size specified by the constraint and modifier
    [-Werror,-Wasm-operand-widths] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:52d listed in]
                             [list.dnswl.org]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::52d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: D131A2024B9
X-Rspamd-Server: mx1
X-Stat-Signature: ykhttwzzxk13yihdzzx56gtcbauhuw4q

raw_write_daif() moves an unsigned int into the DAIF system register
through a plain "r" constraint:

  arch/arm/cpu/atf.c:9:51: error: value size does not match register size
  specified by the constraint and modifier [-Werror,-Wasm-operand-widths]

DAIF is 64 bits wide on arm64, so the operand has to be placed in a
64-bit register and clang diagnoses the width mismatch. Widen the value
once, the same way set_cr() handles SCTLR_ELx.

Fixes: baf57b8e8df1 ("ARM: Add atf common support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/cpu/atf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/cpu/atf.c b/arch/arm/cpu/atf.c
index 7abe43a270..4fedca5b55 100644
--- a/arch/arm/cpu/atf.c
+++ b/arch/arm/cpu/atf.c
@@ -6,7 +6,7 @@
 
 static inline void raw_write_daif(unsigned int daif)
 {
-	__asm__ __volatile__("msr DAIF, %0\n\t" : : "r" (daif) : "memory");
+	__asm__ __volatile__("msr DAIF, %0\n\t" : : "r" ((unsigned long)daif) : "memory");
 }
 
 void bl31_entry(uintptr_t bl31_entry, uintptr_t bl32_entry,
-- 
2.54.0



