Delivery-date: Thu, 10 Dec 2026 18:13:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhi3-000amQ-1W
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:13:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D2B682021BA
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:13:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=k41ivIm4;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FOI9LKTd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922811;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=dH9GuM2/SnnfuwlP91yQ3yr+5ZUjx+GqtcJvFOCCCW8=;
	b=WaS7Mc2zDVV2iupIkE1YftTlYY38el+dPB4KjHtUKR0uKv0kjPMBG/xsIBQkVk6iN1XfBZ
	XnDl9B+xbNaar1xtYuOeCbPxGyZV7tEah88bJcMVT2uCViBtHhPOCArRw517GRGEW3ndS/
	Kebr49wLsGXnZpSK0j23gFwpe9s5y7U9+jxG2CdUgIRPnsWoWI+lyJIbbTHq2nMSUYkGVw
	GvQqfrat8feqvq71qYiFEbZW+lZPugRoz8sizkl0gu2EIQPxjrTO6NPNP3eTit5ojXKFjL
	dk8g3ikVvE+d94Axtzvn6tiofQsDWyxuAvVgEpJzkhNImvEpJRkRF72B8WvaQw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=k41ivIm4;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FOI9LKTd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922811; a=rsa-sha256;
	cv=none;
	b=TVElRt2dCHWORWqt+8BeD8oxETnoThOmzvFqYOdlikohTbetGkS86pnUC8jw4p0Z4jaUZe
	VOtfEwqvd2u2xV4vhSi0RJL9+jTnh8yb8e4fI5EmRVcAolUlezJfkUVwQXjGbgvbj1CSsQ
	ZuP7Nir9VPXTiYTe97xmInJlrfheHP7qg+a2r2htJCmooguBD5csI5W0yLqfCEd3LqQSVR
	Ot4N5TdAjupv70kSkzEFOvAQqs4JXcEz924sZRJ4ToMJoBOGrEWU8AXe2AyJ/iTgZHEN/a
	22eSM12aSxHb9AdE9ANoJrGy38HWDY+nJm1NH8XqLbTlBPdpmij/wU1zssJ2Rw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dH9GuM2/SnnfuwlP91yQ3yr+5ZUjx+GqtcJvFOCCCW8=; b=k41ivIm4qPdllw
	o7H4jnh8LIH59lZGwff4R74khbJo1Lztvky2HfbS+bVpnEAnAyL7U6WH6NfURYIKAkuggtCGxG1uS
	KUO69cx+kKRcXpxLtra+EthcGn6YyW1i43Efst5/QgHxcy3xPaU3CkE7G8ifY9IJAEaCkMpq164kO
	SFeKiLRrqG4ldg0q+WamlcwNSd/73D3ZfJA2GVODrczlFQoI6Crp04jSnltUl4HkWxZxkdViSu2Aq
	AFY3RG5FO6F5s3GjeGqSuTP8FTtmr8dNnNqbgZbBdXcdgCnGoD3c6gX5iewhtJe0mciNZppSt5lGa
	PwfnB+zcjT7DUV3Q/AtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgm-0000000G65U-390K;
	Thu, 10 Dec 2026 17:12:16 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgi-0000000G60k-2kJW
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:13 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3ace304021eso383111fa.2
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922730; x=1797527530; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dH9GuM2/SnnfuwlP91yQ3yr+5ZUjx+GqtcJvFOCCCW8=;
        b=FOI9LKTdkuIvL3Ewj0bPGaVQKrqZcyKxtRdhtj7MBGK4rW7VLiKaolJk8f7CoU6/x9
         2gSW3LlXah8XemQ1Wq4cObAc3mAjnJtgWiHKCz/Si78EeA7fjxO2MKDSxWwJD5cV96jl
         IgkTMXBVzShuS+gcxEndXe9BfYfr5tPWFf3TwQX4TDvvwdTueRIiPJt+FxipPWBCNRg2
         ijxYi5Yib+tYEsPN/BVvYkJAJfpQaHNJZMIYIz39BrQKNUTt7V42S8yTmhNyG4B1BDfq
         p6ULPi4Zl2ks8EFH1eTFJEQ9dChzPCWVi8A64Qdw82EoGvqZdGkmWEzpgt10PWVEVoqa
         lTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922730; x=1797527530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dH9GuM2/SnnfuwlP91yQ3yr+5ZUjx+GqtcJvFOCCCW8=;
        b=uUyHHrBPMOiNV7vyrdkyUTAymi/bO9vzuLGSkJlRyG+8NEfuhw5ENXn9Kg7twP53Jw
         DsZJKOljnrh5L8WRisbCszvK/20L2Af5o7SoiSXTTlgmzTmSrYwtQJSe0j8MlBewD8+S
         kdvlTYxD4B/SijV5vX4Vw2oxMOY9U6DF4e5bGQwzQpRTTO8DIRwaImSPUA3B7nHaZTHy
         OKr2L2STsfG3gYWiWlhOHwOdP5CgLKB0M4QfIPVE5/svEbjLCyKgOKLmKQ0Vk9xbvm27
         CR9fK6sjvI+IqbwMfTdYwrFAFu7U084ea7XcxoJxseU4GIn2AhzCMJ70kwOlHA3BgCSm
         hN4A==
X-Gm-Message-State: AB4q+uEF4m5tahhkCyylglBR+PG+xq4eGLNkf0WnKvkhc2AROxrFlAyw
	1EiOGm6ME48gDOXjEp/0F4nIKk6KeH+jYVc2hGYuBASfq3jvQD3HoNnO7kejjWIa
X-Gm-Gg: AZFdTZf3B7nkAxhrGWWJi0NXXbttrmKe+fQD/YbiOGXTI682yLWJe1Hwb3z4pplBBiP
	GhHmrjC/pxG7iQrJRSA0bJZRq9uYLlUJ13xby6ync+U98FTzMfvd9COUcArpJHTDYLMsb7Edijm
	0dCkHrrxNALjQNwLXQ6+xOZJSIBxEZPdigbQ/6C4Pf4xnQaiCBssjTm9R3Q0F9LnKJfSJyUbqUK
	JNiXNXs5B/vrIYoj7JdGFMp/2QKIPA8vyaK/ZtXwzxDYG7iRnHJVfuSw5B7WUWE1Uj61kt60e8p
	2kOh1SD6pxA1tpkNFe3ZXZlhWr0o8CbysejGHiqjoeiZ8Zl0RK4qiV7G+xTQSdA8uHUfhoYeQyN
	AMAQ88OFxVxrhCtYyI0gtnRKjIlKEVmD05MgIt3dCu8/56nUT2nrlDzDkuY45GTEg3IUSetu7Dn
	7AHy2zj5gRwXWWT6NIpa8ri1qpjE9XH+zV9R+4fQyzyPxbR5EBJEyqxYaP2rJsK3vHsU0nSD5af
	TuEy9/Y5vp7n0gH1azMEI6t6oPXt55Rp1TXwGVRVYoYM8iTWLZ3CsVVN9vrrCEhJXN9WvoOSheY
	xyRkZiM4mgy/iF3IDnbNKTmM7xyrI6/d1bQ=
X-Received: by 2002:a2e:bcc3:0:b0:3b0:4272:9201 with SMTP id 38308e7fff4ca-3b0447289f4mr15822201fa.7.1796922730333;
        Thu, 10 Dec 2026 09:12:10 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:09 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 05/10] ARM: configs: drop the scb9328 board from multi_v5_v6_defconfig
Date: Thu, 10 Dec 2026 20:11:52 +0300
Message-ID: <20261210171157.1073216-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091212_708537_1A72A1A6 
X-CRM114-Status: GOOD (  12.46  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  multi_v5_v6_defconfig is meant to cover ARMv5/ARMv6 boards,
    but the Synertronixx scb9328 is an i.MX1 board with an ARM920T core and is
    described by ARCH_IMX1 as CPU_ARM920T, which selects CPU_32v4T. K [...] 
 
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
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22a listed in]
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
X-Rspamd-Queue-Id: D2B682021BA
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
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
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22a:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: d5u7iqnm3jh49oqbzne91ax5hohxxhx4

multi_v5_v6_defconfig is meant to cover ARMv5/ARMv6 boards, but the
Synertronixx scb9328 is an i.MX1 board with an ARM920T core and is
described by ARCH_IMX1 as CPU_ARM920T, which selects CPU_32v4T. Keeping
the board here has two consequences:

  * it enables a 32-bit-ARMv4T-only vendor platform inside a config that
    is otherwise built for ARMv5/ARMv6. This not only pulls in
    ARCH_IMX1 and the whole i.MX1 driver set (WEIM, i.MX1 CCM, i.MX1
    GPT, i.MX1 GPIO, i.MX1 UART), but also makes the config select
    CPU_32v4T next to CPU_32v5 and CPU_32v6.
    -march is derived from arch-y in arch/arm/Makefile, where the
    assignments are evaluated in file order and CPU_32v4T comes last, so
    the whole config is in fact compiled with -march=armv4t. The assumed
    ARMv5/ARMv6 code generation never happens.

  * the board is ARMv4T by definition, so it belongs into the ARMv4T
    config. multi_v4_defconfig, which now builds it together with the
    Cirrus Logic CLEP7212, takes the board over and keeps the image
    available.

Note that MACH_SCB9328 was never a deliberate addition to this config:
it came along when imx_defconfig, which did build it, was folded into
multi_v5_v6_defconfig in 2023.

Dropping the board removes ARCH_IMX1 as well as the CPU_ARM920T and
HAS_DM9000 selects, and with them the i.MX1-only drivers. No explicit
driver entry has to be deleted: a savedefconfig run of the config
without MACH_SCB9328 only drops that single line. IMX_WEIM in
particular stays, because the i.MX27 phyCARD and phyCORE boards use the
very same controller (fsl,imx27-weim); the DM9000 driver, the only other
scb9328 specific option, was never enabled here.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/configs/multi_v5_v6_defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/configs/multi_v5_v6_defconfig b/arch/arm/configs/multi_v5_v6_defconfig
index 5f71ec0fd8..a0f05ae266 100644
--- a/arch/arm/configs/multi_v5_v6_defconfig
+++ b/arch/arm/configs/multi_v5_v6_defconfig
@@ -3,7 +3,6 @@ CONFIG_ARCH_IMX=y
 CONFIG_ARCH_PXA=y
 CONFIG_ARCH_VERSATILE=y
 CONFIG_MACH_RPI=y
-CONFIG_MACH_SCB9328=y
 CONFIG_MACH_TX25=y
 CONFIG_MACH_PCA100=y
 CONFIG_MACH_PCM038=y
-- 
2.56.1



