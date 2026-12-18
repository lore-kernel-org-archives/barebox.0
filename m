Delivery-date: Fri, 18 Dec 2026 14:27:48 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzw-003Fbh-2z
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:48 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 32C20205AA0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:48 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="rMFgi/tv";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="xG/TibC8";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600468; a=rsa-sha256;
	cv=none;
	b=agjrlchI49ZORrEsLo9ukjX4MWoo6taIbyRd6EHbMqszxkz+DEuFh5Fd27MQQ9b28gMD1G
	b3EZEXuqCJYrSyZYAGJjzTjjkS7pTIXBZuzzkZB2UNEkkmNoi4CxgQ+sFGKWR23y44PCCw
	Ra9yH4xvM6d1Ntn7TL72cJcxyztUKopXtN/NbUIAXb7qJW+zMw6Kk2+v+LtHJJtKPrSMJ3
	0cOnSVNP26LVLzJTxp1D699mizm68dq/gfEfiyGZEGLJZrRUxXcby7KPf/OSnBbErjY+TR
	63ZzFr9uHWz6Ft1iiW1dCEM6/DrCjbjA1U6w/uEgAma36lOboj+QYpbvpMkbDw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="rMFgi/tv";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="xG/TibC8";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600468;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=pi/jZ6Qs0pXAuSmrzSCTeVJuAqU/SLqqbvb6vaGNRCE=;
	b=I7fObqwjOItOqymut4FhknUnvXDqE7xoTTdLMCC7CBGik1Fdqdbz2XtaRctB8F/JJLs+Ud
	BnJTdUyqWQS5nChv/x5C1ZJZ9QSosY/StUwFyaBcUoOdd2mbAmoNk2Mqna73RppwlYcDRu
	hfBwVGTAWMih4J6bmRkTQnpS5nvM023hNRE/Wl6blx7OfkPbmljC9imYd3KvBjJwqcIW6o
	NYp7GgLApMY9K+SyzA5KX2FRXa47nFKmEhxn4dXAyZG+QTujrmLUbj9vBLx7xIM/U0JbOB
	uhlzi/dRShTYy6qQAB9N6uYetUyONVWq73rKpg/xDb0KOtINDPguD772PQGMHw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pi/jZ6Qs0pXAuSmrzSCTeVJuAqU/SLqqbvb6vaGNRCE=; b=rMFgi/tv0ZXR8A
	2b2gzJvK/81+84pUQSDgS/V8bQd0GC8oc3quakjeSBBK7EdaCkEiOf5vDdJ09kyA4mg89fcnOJQf/
	cFCsA+Rfu39USg8WE8QyQftgjfBCT3QPpr3KgaA2yif5fsRGXf4QneEE2AMh3CLBz8x1ejsopBHMh
	/25mPGp+kWdQ2TMWHIhFGBNCfR7o/bfmb41M0JeqoTVIjw5YuM5EFPtU3WzH6D7rwr9oO3FJniw2S
	2zGdXtLwv+TTvUtfWqgz25aBlpBAUZjJfbhsRBGTc6n8d0g3XdNI8v/hq1VXjdveBjiwJxU0BDWq3
	ofCRuZWafAgTxGNjQ83w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwb-00000002Zv4-0n6G;
	Fri, 18 Dec 2026 13:24:21 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwX-00000002Zpq-0aUL
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:18 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5650805e9.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600255; x=1798205055; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pi/jZ6Qs0pXAuSmrzSCTeVJuAqU/SLqqbvb6vaGNRCE=;
        b=xG/TibC8SwpT7lP+TchZ6r50K2pDQrMyS+3/A3Hj4kZHKqk9TCLES4qq2M1ce8k0IV
         mX8haOCGXbkjSm0ZKLmwycHWqZPc8GQYenrDa2uZNJap5kqXySehQi9foAYZh1hd3P6L
         wgLRzA81xln1dSa0ivpvUVgqNiN3JsKzN8j80MtXT00rBPhtSMvyxA/0al5GU1vf+Bsq
         NBDAwRF1Yj8l7N8Pnf5AsPQKJySwdMUJCDDpFIzcWFrz2Wdx5fyKY+P9m4348i/9eRXF
         2JWn3LTveDjGeldXF3EJe0g6awxezNhMxg81iZup89OAYgDr9OBoBJUHz0U0155C7csL
         Ao3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600255; x=1798205055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pi/jZ6Qs0pXAuSmrzSCTeVJuAqU/SLqqbvb6vaGNRCE=;
        b=sOyYS1DgyzPCd1Bf8zw/CM/XJPz3+mOqGxiAdw9jqjlijrTCBA4G7tJIw2sPm5MrVA
         mZPR34YjxAwA0NdSs/4E8Y/sizibOcz9knyGtFMCIs8w1obkNbuGOUmoqRV3U/H7px7e
         j7RjB+8BcRWgn5zQ/UsfgNsLpO3Szgel6CAl2wnFM3Nhfs/PYwiQWqF0EHj4mP9Rp+Kw
         RDYZgh/iudlGwCGywODqjqhp2VUp5adcgU8lqAYREchYsmnfhDM/KD7xVDY1xYsE9Q+r
         aUe6/kuTzJ1HvrQLdta6PckzlxZJe+gmKi979YfAWbsMyZywD8HDEiE9HjXeqHeisQ9W
         UMIw==
X-Gm-Message-State: AB4q+uGd//blxNX77DbMWTOtg9SlpvLAKuz7w8OrjXw5ZwIrCpbq2uCH
	FDD1DKzBxm5Gcc0kBdIWGwecj35S+8FrtBk+TaLfBopSJyCxnEU3Gr8JpvfU+LIu
X-Gm-Gg: AZFdTZeX+1VCNRGQw62nfJhoVR5vddDvS3V45RJ4hzwKC3RPavqlSQW+MaSBuskqhMV
	iW1AQVIrbgdpsSFC1v09FKhZvC8JmZHjB373zNbMQ7+kbRu9ynV1HM9Hg2otfjXXH3VTq47TMmh
	F5SoM4eLnxnuDzRAvL5tBg0RLtHQ50/K/+13sZFKfS41nELmryz99K/RNa0Vdt/KzuDBCmYQuvw
	ZnCHtoECxqbCpNYm4ChJXQECuZJISWFZq7NtNnSJVIlq7+5d3Qo/z2sF4VoRNdzKH+LqFAcDM9K
	9Bb8s0cM+9mt0qPKYkaBctw4UQbnndP3z68U6f+gG78wgxnKyQb/ZX+uQgcJxKdq40xXKxA4RGR
	jfRr9DBp+udG3iiKRkT6vsKF7udmMelfoJexXUd+uAfNRwG3pJ3CISVKKUczFnsZGPn5kf4oSxz
	HU0DNyERdSRwTaeU5/pzz6DWqr1COh4W13DpBTCiCnQwSeoQrfs29Pd4nyqvDvFHvl5QbPP2PIh
	15mDzRQ6GnV4HD4MowZM+03QosQFKhx0qXvYxVRuOmnrJXugR4Y0vivxd84P2xE5dNFsoqBtkno
	XragYatkA8yJtMyTitZy8o9qextQvubp//6w1TaqROuNe0o9Hglt3Pm46CskCb9tJfW0SS21+bd
	5sPuyTaF0lv8o/Qw=
X-Received: by 2002:a05:600c:e54a:20b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bda1a54906mr49156785e9.0.1797600255112;
        Fri, 18 Dec 2026 05:24:15 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:14 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/6] ARM: build the 64-bit division helpers into the PBL
Date: Fri, 18 Dec 2026 16:24:04 +0300
Message-ID: <20261218132407.1828293-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
References: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052417_191970_0DC7FD7E 
X-CRM114-Status: GOOD (  12.04  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  arch/arm/lib32/Makefile builds ldivmod.o and aeabi_ldivmod.o
    only for the main binary, and only when CONFIG_RUST is enabled, because the
    Rust compiler is what needed them so far. 64-bit division in C [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: barebox.lds]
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:332 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 32C20205AA0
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::332:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 9idhsmrf4dutg87rk7k9ei799aif9gt1

arch/arm/lib32/Makefile builds ldivmod.o and aeabi_ldivmod.o only for the
main binary, and only when CONFIG_RUST is enabled, because the Rust
compiler is what needed them so far. 64-bit division in C does not use
__aeabi_uldivmod(), barebox C code uses do_div() and friends, so nothing
in the PBL has ever pulled them in.

The PBL can need them as well: any 64-bit division in PBL code expands
into a call to __aeabi_uldivmod() or __aeabi_ldivmod(), and neither
object is in the PBL, so the link fails:

  pbl_probe.c:(.text.pbl_div_probe+0x2): undefined reference to
  `__aeabi_uldivmod'

Add both objects to pbl-y next to lib1funcs.o, which provides the 32-bit
division entry points the PBL already relies on. Verified with
imx_v7_defconfig and a PBL function doing a 64-bit division: the link
fails without the change and succeeds with it, with __aeabi_uldivmod and
__udivmoddi4 present in the resulting PBL image.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/lib32/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/lib32/Makefile b/arch/arm/lib32/Makefile
index 7958df0fcb..54c5e9eb7b 100644
--- a/arch/arm/lib32/Makefile
+++ b/arch/arm/lib32/Makefile
@@ -33,6 +33,8 @@ extra-y += barebox.lds
 
 pbl-y	+= lib1funcs.o
 pbl-y	+= ashldi3.o
+pbl-y	+= ldivmod.o
+pbl-y	+= aeabi_ldivmod.o
 pbl-y	+= div0.o
 pbl-$(CONFIG_CPU_32v7)	+= arm_architected_timer.o
 CFLAGS_arm_architected_timer.o := -march=armv7-a
-- 
2.56.1



