Delivery-date: Thu, 10 Dec 2026 18:13:03 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhhX-000alK-1X
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:13:03 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E86B9202860
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:12:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=E3BpPcaH;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qs9X3cc4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922779;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=66xRtVk4qV2zISpPrdE9GTpOOdh855SFFrDWkTZjsic=;
	b=a+cK7O+M6RQDkVlRBL9igk24kxm64l4jzjfeu57oyQUBeT0xkbXVlfVv7oZOHvCd7zt+gb
	14rW51Yx9NtS04vk8xws5ZleDANSAIvqHJsZ2I/DakxDL55N0waUtTbrsGb4CZxgVpvg8w
	mqGvlVJHNYey9DDMQd3y4iDV+Q7XXFWky46bjbqy66ERjW7DiHdgToui9Co9XgzmpECGtE
	uL6RT1i3AIv5RX3xcwR/cIgBbhdvy8M930Yob32BBnz1ecGuaP8ZDiuaC3dyIjWc451DVn
	f8nbvWmfUjuwchAGGu/APlen8sgE3ZTekviuub7Rb3nmwXtPNYGiIxKKb4nudw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=E3BpPcaH;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qs9X3cc4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922779; a=rsa-sha256;
	cv=none;
	b=JVrQNrkZ55InC7LJuOtHS345hXSu3ltOBkaBPlvBeLKZoHTQEdKNC4+NJV2rGtfN0Sm1SW
	Nd24vXmCou43WefhaaSOrnXAASmV9ogjc+tAuAmsRD61VZFS9AhWp4aAqn/xQMn+cIfypR
	+7/Y7UHdkhXHn2ieCSF17Zt5USQv/eAzyNmHyg7+TICVS3kNJuPCV0wXTaP7gsv9SCBW+t
	ZJE/NRaXURVPEvTHJ0mAcEAoWD7ZzG65lLG2UTihN/VhT5U5GbEJpI60osfJEur+shk//M
	+hkIfhHVDIIa8o2RcDb51CGUJsanSB8ud3MiHS0F1N45o88V95n+QE7RWXF41w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=66xRtVk4qV2zISpPrdE9GTpOOdh855SFFrDWkTZjsic=; b=E3BpPcaHE5eH3+
	Fqbri21/TijiqiMjGDII3Hf6oBTNbE1GefzczIph8vjuW23pf4SzFOIN+QaRBwCeIVO1SBGQTpg1p
	cdy68o0qi0eQIfbcdfWer+rsOpkzDz0sdgkBhSVsnd8JEnznk5lZLldL0yj3CBONwRFiFX6vxAEUo
	5PSBBMnS3jpswSolpBn1HLnX5Ow+v+/vDB59+p0/TIG9jdxbNmbblb69U3lovJk0EhbNWbURUrceq
	mCnhq2uYTd6acy6W/V34OrJwhG/0mI2YcQYKYv7n7EU/oKRHuYmWWj/oaqeZe2ffeJccQD/eQzt32
	zSRf0AnymQNNW6LC8eVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgq-0000000G6AT-2eZB;
	Thu, 10 Dec 2026 17:12:20 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgo-0000000G65q-1IRF
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:19 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b008db1662so307811fa.1
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922736; x=1797527536; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66xRtVk4qV2zISpPrdE9GTpOOdh855SFFrDWkTZjsic=;
        b=qs9X3cc42rPyGMguWd/JRxrkq0dphCKJJSE3R0JuSUJr9mBf1bav74W29sSQYfYQ7L
         qODj9aOLMXnHMwa48o+E4ntON5Ln9tPO+mFs5nMDldNZMLjewJLlT13qmrvsqpyJpOfw
         TAEz/jdXFbt+ZHbewTPxIkAPtJXr5B46trgNbyVmtr6vpViAaeb5IeXLb9i+VfJeS4tf
         sbOmaY2ZNd88nJYOYy65KnvPuzrwm4/sJPbPH8NPQ/Dib7suskwLcYqNOxMiOWeiluF2
         JayPJbhIs73yUvWa98tTgOokhD9X3yk76RA31KpaYaEuIsvQj4pikwzYwGeefm2iAqaf
         COig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922736; x=1797527536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66xRtVk4qV2zISpPrdE9GTpOOdh855SFFrDWkTZjsic=;
        b=tn88ziEs8Rawrm1gRJFs6JQjaMJoEWxXeWzn9SLQdCDzi5KvwD5qOKUEaz4mgQGFn/
         BMAlngciO9d/3RRsTojcT565cO0Wh7ZnWviA0oNUFTArMcOPl81okuQCEwSEcazaY/i6
         +SRoEv9c9fLwjXldHqNVB8wSUrskKForHzEx0IpAulmyIYjkJaeikgLUAdCusdUL/Zaz
         jGeooH5xfJqrusteqKcZYhuWnS2qbt2ax9yyTguVzbtON66krHSNwjBQRwLCH0vfsGLf
         OU/b0ZChxasNltAdfw+9Dce6Rz7ixq5NPvx96qy7WBQ6vG3f0WpO8tcc/jcrVqgIJ5NO
         yq2Q==
X-Gm-Message-State: AB4q+uHh9aujOxgssAHti+CnH8sL+G4eV4iQdQ3cK/U23eJq5ehZlWRd
	f58TSV0f7Vi/vby1aR6zuK2oDqK+xVmdEdeWpttS23EWLnE55waxnSc9VZl1bHYN
X-Gm-Gg: AZFdTZfDHpXg6sQ1MIKYthyqSv4xixleYBo5pGj6yrtwIG3a7M0c73g4oE34BiYLg3R
	1GnzYBCHSOV2Jvah1ZMVfuFpTDw3Z1W3wCBpvWIc0gCoY/V8oBg11fUhECwY2v4XIQZC+SZ+mpO
	frBU5Fa/ZJbufvN+KZQCp6mSUUlJ/tIAlUI4UcafFWc6H4JQ2Z2Y5TwGwyU0QYpLN3d+d5pDG0H
	NzYDgnT27MsnRPh9Os2O68FykMcW69BkqOc3cEikNBKPNxVkV0KUrrL8Gc6G4/C3v83f7SrfbMl
	AchTo4pihehfrvMfGPjhyXiRspwUDHVzYCwx0IbnlCybLs9SymSK1dasWPD9dz5OLTDnNS7D2wl
	4xI91leA5+mBMmN3wQ/TPZsGGuaTsucHDNeoL1cDs+0FMxfruWJevJn5hJWm3Z2l9rzQZkHM+M1
	DFR6dY3XbhxEwZ3lx2Im3xeJIpN85YqT5r1zFxV7Jm/GHuc647hBXucq3KSrAkdOjnsx0294DDv
	VVXAeoYZptn4tAts+fFcyw4HdVWRlplpPqV50iTLQJy3ggl+GZsSKHsnixpJLwZyLYY51Q2q7lS
	tgG73o9fm5z1GqOnvwLhe/8XKu373K9TcVA=
X-Received: by 2002:a2e:a98e:0:b0:3ae:2975:a195 with SMTP id 38308e7fff4ca-3b0875754cemr7818071fa.23.1796922735978;
        Thu, 10 Dec 2026 09:12:15 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:15 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 10/10] ARM: clps711x: fix the SDRAM size in the lowlevel comment
Date: Thu, 10 Dec 2026 20:11:57 +0300
Message-ID: <20261210171157.1073216-11-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091218_361059_13409E02 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The comment claims the SDRAM is 64MB, but the Size field of
    the SDRAM configuration register holds the capacity in MBit, and SDCONF_SIZE_256
    selects 256 MBit, i.e. 32MiB. This matches the memory node [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:233 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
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
X-Rspamd-Queue-Id: E86B9202860
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::233:received];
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
X-Stat-Signature: 44s1c7fptgy7n9yoyfpuk89kth3r8cgf

The comment claims the SDRAM is 64MB, but the Size field of the SDRAM
configuration register holds the capacity in MBit, and SDCONF_SIZE_256
selects 256 MBit, i.e. 32MiB. This matches the memory node of the
CLEP7212 device tree, which describes 32MiB at 0xc0000000.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/mach-clps711x/lowlevel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-clps711x/lowlevel.c b/arch/arm/mach-clps711x/lowlevel.c
index 2ede50538a..0bde7c5f7c 100644
--- a/arch/arm/mach-clps711x/lowlevel.c
+++ b/arch/arm/mach-clps711x/lowlevel.c
@@ -61,7 +61,7 @@ void clps711x_start(void *fdt)
 	/* CLKEN select, SDRAM width=32 */
 	writel(SYSCON2_CLKENSL, SYSCON2);
 
-	/* Setup SDRAM params (64MB, 16Bit*2, CAS=3) */
+	/* Setup SDRAM params (256MBit, 16Bit*2, CAS=3) */
 	writel(SDCONF_CASLAT_3 | SDCONF_SIZE_256 | SDCONF_WIDTH_16 |
 	       SDCONF_CLKCTL | SDCONF_ACTIVE, SDCONF);
 
-- 
2.56.1



