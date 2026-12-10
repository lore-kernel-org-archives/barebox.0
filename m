Delivery-date: Thu, 10 Dec 2026 18:51:33 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbiIn-000bDI-0C
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:51:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6EB6D201C37
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:51:28 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=J+zyNgUZ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v9qu8Si6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796925088;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=OhxVAArlyuH9lpgC37wBphGN177AQjZU35c7CK2xzmw=;
	b=VuxneEKvV8YDQ/qEW3uBaqa0sdg538VTnjPiHedVdD80M99c0+gNxgMvVGewvcLse7Bb37
	Xz8jqdq85/PX+v05GHuR/i2Bp1l3sISGw6lRcsqHb3iPe/t7rMX0pGqibrIdRGl2l1SJH6
	6IMa3ZGCCq/PVx7JItVQ4UGkqKFF+R3z8/zT9aCCtx2m7A7l+CF21FBmqw6YoXJpvmtOhr
	U62Gajm2MmlY5jHwTIJXmkx3rrsYsr9RGTkrVUrGRcI74NCK2uYJ15qjdlj4GUMYAztNYC
	nIJYkXQOLQIDu4vKQpO+LzlzsKpSSNVodkHDcLApdzhICWiTcjjwPULyNg4ihg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=J+zyNgUZ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v9qu8Si6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796925088; a=rsa-sha256;
	cv=none;
	b=GPBjCo1dQrZil1umljlyaq2KeNUHqPZP+g7LdhqqUOg0Qjf8XkxmvOZddF3zSl9ampomx0
	Qd4Jtd4Z1hWYycv4P0nPFfIXUHqVf4iGUO90QvEhxEXbfkQYh2qu7HdqhfELtAAFce3Al5
	ZyoWA83w4OChzvPKQWu9bMcoA6XIH1V4JH6iOCsWt7DXL262P7x/XORdRHzCYnUBtewN0W
	4rbXxl6alpJgwEaPOAZx1bPq798zPO4/HveEtwvTvdJ1d3TBj+skkF8qIstPh9qlvaaP42
	gAGcT2DaAeZVUAmmJfgOB5WiFnOyICykgx58oOy1hPPw87Mo8g46pU6ad8R3lw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OhxVAArlyuH9lpgC37wBphGN177AQjZU35c7CK2xzmw=; b=J+zyNgUZ8QCqYP
	c0boCpiQZIivVj/Y+ycV1iWMi+FUmp1BmmTIodjqxg8S9e4Xev6yYePq8yma2sXiPulJfHtFog+m/
	wZfZxBPiDTiLfjeG5S0wQTsB+3Y6Kt5nGjKaOYObfA7HscXMzNXnOrwmukgKzjtsyWoj0IK5TvJSX
	jKBe8N4vC5v7H2Of1JYfbYBcmMEWGlcaNFeyhm8MdcP/b50+8Te0+JIIBzBELK1B177Y4dgBHkXtB
	QlgKZA5KEMgZnuNhpVfGy+LseJFAusjxYgiT+5aiHN3L6/VFp511QMvxrangXxMOekkoJ1siGFI+K
	5GV5KWtJcb15BYGtwUUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgp-0000000G68j-0ohM;
	Thu, 10 Dec 2026 17:12:19 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgk-0000000G62S-3iVl
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:15 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3b03abeb440so444491fa.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922733; x=1797527533; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhxVAArlyuH9lpgC37wBphGN177AQjZU35c7CK2xzmw=;
        b=v9qu8Si6GeLypsmaNDvdBhQOk87Dp1JZ7OWFiZVdVCqe6oaK4VTboGjdrIXxiGKKYq
         tlnUuB59BqYM+sp99hg8iFu8gXV7E40dwJ2sBimaTCT7eLpnhsXSiQgwA2ykBs1zdsEu
         2Rt+QnIGwqu6wqaLC798pnD0hOiN+WlBH4GhSoBBDmI3Ycx/0BGOVhAvFeoPSIBB+M5K
         xSHsElCMwTJbVY639nhiwTVHuQopEOzQGhN16odZ5Zr5hDirGpG65W9RB8wV2o/i25+R
         OvkQi/8Ye4C2w2dYHOTXRHfXS2LYvWxC8ZB5jrn5V0J0+GJZhAFECg6tqyJSbaAfUbpg
         Kmqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922733; x=1797527533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhxVAArlyuH9lpgC37wBphGN177AQjZU35c7CK2xzmw=;
        b=Vfr6mur75PMdSBGkSw/iPO7W+Db/AVu2LmM/3bB9zGE+PqAqX6CqFn+OfNOrYNFgC1
         crsvgrus8h36RITI45/tQ0ErfT1kljxTjQHQcGecqm0bwxbp4fYqDOE14fR/u8jGWTaw
         cktMoFKkVZjujEVWmXxUXNielL1vGNMyX9otOJpa3RM0Ob74xc8ubziOA7SkOU+QkHqy
         JV1KfoMxa+5j9F/L1+dsvfFtvh2T/1j6I3hA1E4vbl85MbuWDMrdHsFOQZLR89I4ZLUd
         PaMjuBPfmxjYQlZqrV1/g6n0xktlsW1aoJZFVwL/zKekDpz+KiCw4uvHxuB6QkMw+xE5
         FEMA==
X-Gm-Message-State: AB4q+uH0UREJeTgzmv3Cl4hGRQXrsCpTXkiaN+mD1GCO0fL7JN/kzzvg
	LGsvHBQLBhpSz1GCtjd2Or7v+mjuySAwPxLuE244TZp1mMaJCacKB+Nt7D+KMvxr
X-Gm-Gg: AZFdTZdS/yhdiy5yRphFT+MClC8uQduj6gRrbENdNCyDeKUQb7WwClnbyU5jhe1Mujg
	yf3PEgGqD3po/Iur52BoD0OKiYPgJHN83GY5U2ryRJaeV8SizIEXQ5NaK+tzSuF/aoHui3vL4uH
	LOKkeCqu8svHCjF5rKdafoyYQwkGiu0e4vi9mvnsLKY9E/d3AGfOyWxehYvBl3B6duQ4YXYQK/q
	uAhucNpX348EeuF8I4Buyzrr/OWEl5OX8uAmTStnFHtNncsGJ2ur8GzSGefYQsiYxBFBe8TgFRP
	cyY3t+496NncWGeRHQywyqdMpZBM83lFgLfeeUb1Z+5wPy0KfDW1VfqxeR63Nocu7+O2ubnlH2S
	A1SozrmC0vKOCilZv3ARUeJ5JunAoBBUj8RC01/v7pRuT4VoKFYm4LnNj8rcpoh2hngHp9MzDuy
	gY2GY+Sxw9k2zch/1GrSYhWXL4wLJX1QTyCYnGKy99BkWOW8Jc4qbKiFNW/tBHfI8U5Brm7Ls9O
	+6fxrfAIvTXictE12fR334qLo3Vm7MIBgOG7oZ2TjB4zML4vfcJmDUY6GbrpnDIyg1BDhO+Iygc
	OQ3blz6t1rPfLBe89mTy071ZV6/cZUj+fA==
X-Received: by 2002:a05:651c:31d3:b0:3b0:4024:ee9e with SMTP id 38308e7fff4ca-3b04484821emr16230891fa.19.1796922732921;
        Thu, 10 Dec 2026 09:12:12 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:12 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 07/10] ARM: clep7212: drop the mtdparts-nor init script
Date: Thu, 10 Dec 2026 20:11:54 +0300
Message-ID: <20261210171157.1073216-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091214_930185_510330C0 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The NOR partitions are described by the fixed-partitions node
    of the CLEP7212 device tree. barebox creates the partitions from there and
    fixes the same layout up into the device tree it hands to the k [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22a listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 6EB6D201C37
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
X-Stat-Signature: jb4kdanuf5mstho4ahdegaenf9bzcix1

The NOR partitions are described by the fixed-partitions node of the
CLEP7212 device tree. barebox creates the partitions from there and fixes
the same layout up into the device tree it hands to the kernel, so both
sides agree without any cmdline splitting.

The init script duplicates that layout and no longer matches it: it gives
the kernel partition 3584k starting at 0xc0000, ending at 0x440000, while
the device tree ends the partition at 0x400000.

Drop the script. The physmap-flash.0 kernel name goes with it: the kernel
names the flash device after its device tree node, so the mtd-id does not
match and the mtdparts= string built from it was ignored anyway.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 .../boards/clep7212/defaultenv-clep7212/init/mtdparts-nor   | 6 ------
 1 file changed, 6 deletions(-)
 delete mode 100644 arch/arm/boards/clep7212/defaultenv-clep7212/init/mtdparts-nor

diff --git a/arch/arm/boards/clep7212/defaultenv-clep7212/init/mtdparts-nor b/arch/arm/boards/clep7212/defaultenv-clep7212/init/mtdparts-nor
deleted file mode 100644
index e2e518ca66..0000000000
--- a/arch/arm/boards/clep7212/defaultenv-clep7212/init/mtdparts-nor
+++ /dev/null
@@ -1,6 +0,0 @@
-#!/bin/sh
-
-mtdparts="512k(boot),256k(env),3584k(kernel),-(root)"
-kernelname="physmap-flash.0"
-
-mtdparts-add -d nor0 -k ${kernelname} -p ${mtdparts}
-- 
2.56.1



