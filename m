Delivery-date: Mon, 07 Dec 2026 13:07:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVD-007I8Z-1K
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E825A205AC0
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gjGm86ct;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MsrpPjD1;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645251;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=sf/Qjy1n5hMlpchm894Y0Eu9kCf959/juAhmsIuPpIk=;
	b=SMCt8dzuaJCu4MvW2pLL2ivRanXJ69TpIfqgZ8SsQUsTxtLTxQXfa40gEd8XCG14uziqGr
	kgPspeHdqFjT7Yvp0SNB8vKlthKunnOiETMCO9pqSZnHTAYBPp4MSH9QMV0AY9PF0xmKQv
	GXz1sLy/nCQNznDmHsgdHPLRE4v95qw6J1AhMZcdPiN8VpwO+vZntTXwjmCc7TMvIIoqpc
	cu8wCaGo3KsRAvcNN5ihE3JohFNdSieFiJtQJ8bAzorl12QyPRc26YSZwdjq3F/mBgy/bk
	D6/8y6e9UO6kVOfJyNqE35pJ32RZSby0lJIgW23HFjJl+0BP5alp2gUKJqwoJw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645251; a=rsa-sha256;
	cv=none;
	b=HqLEM5rwlTZ5E5uVZrUyzbRmfjC3KbyWTpkh0zY01C9xyglXqSDYjW8qyJgeImJsoGnCNc
	VMGrjn2GDI7A6p8hCHgeaghxUINGjEFSMzt17/NX4g13CYpQeQt9SuDeyUyWrSzBSlL0n7
	+6ciokljdUkqXgQ+dxj+XWNZO1uNivpq0jDZjVBBj8ePNLkbOb6JslCSYh1JomdzanymYP
	EIOcBce1Oykby9LWmFpEKO8RfU0XvsfvjgYqLBQWcmHrIcYqAfhpAU80J+FJa2VC+88biz
	jFuI9Xd0Lr8N3u2PU11BqL445VVcFIMvbdlaoX0kRNYODz2X2vaz7aNKQr0IIg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gjGm86ct;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MsrpPjD1;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sf/Qjy1n5hMlpchm894Y0Eu9kCf959/juAhmsIuPpIk=; b=gjGm86ctlLA+M0
	WqO23UBzmpAIYSxM4LrEYOiESDOT5zONLZSZhnzVd3jpsTffM+deC4mTc+aRyqCjWbgiMN1VEa+MG
	IuJX6PYx0VUh8Fz51ctMZ+6jheP+wN7uuAfzxsPBd4MXVbO0ondUg5l5d9E0Xq3JHebzdEC1nQ/fM
	UJHKQxqFoRDrSdo4pF0XFJfyEBLkqKffnUahLuLjYqBvkJXIZt09fkNcqTn1GC7KmdRDjOKzIm3I3
	Cw8fYft3+CphdCnew/aICGK5m48tdKD01ERHtBwIY5LX6S15GuIylPovt0vodqNRtBkj9Zab9D8qx
	IO1RDk8eUideV+Cxk9Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQY-00000005VOJ-2fKS;
	Mon, 07 Dec 2026 12:02:42 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQU-00000005VEr-0uHe
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:40 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c54840de9ddso264218766b.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644956; x=1797249756; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sf/Qjy1n5hMlpchm894Y0Eu9kCf959/juAhmsIuPpIk=;
        b=MsrpPjD1/yebFYWq1E4R1fdnEHTkOa1hderUBstjZS4KqBgTN3ITdh1ZhqhA+LOmxZ
         gbD3PS5wXAB+E/jMbkgGVDGo4OQsSiNQYyMouQ0K4lkCe44NwJdq62PdWsWpfx4xz9So
         VjZ45hZ+0DmL8xfrhvqUCuchrJ9XzGxoKcf3c1LwM2ByLNQ4IPgkLurcq9//3c25NqnB
         aEuwDYLsRZnAZbz5jAT9J6gY6kE5p6Q6xXYN8tTa3KdrQWb3QGHms8owC1MYV5jiWb56
         xj0Ug72OhVU3/5TKfYy4/EwMlPGGLdlhEZBePWu0snGaKpKY7azLAJks8jqGw3kdTAwq
         HTDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644956; x=1797249756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sf/Qjy1n5hMlpchm894Y0Eu9kCf959/juAhmsIuPpIk=;
        b=IohpzRQ+z6l3Umh4rbpKiGy8LkYSqPf5O49H55u4NjCbQvUIuw0FwD5LjKYWAXYaqb
         pZKJCasltQ3lR3e1nY1C3JZndZf43MXS/nksj3Zn4rqBQYFBTMYD746ZBZT4zhDswL52
         kr/TeJQpDOhNr8mqoiIwc21aezZlcdSwvbHsN/O4cxAz9kI/e78A/EnoTZby84w/BtJb
         kt/DxOpFbA3tLi6BaGW1gTTHiArojinS12gGNw9K1IYiNr9s4tsy8q5TMZIXsga0PAb1
         MCUty1zJ/iiGBGQCa7V6fmC1+fcn8AH33CuqhVE+blLnw3hcvT32qtdFSLyHG1/Va/yK
         Y7pg==
X-Gm-Message-State: APuU4Z/J0/oezeoxLPD+nq4siYrDEBIVQGheD4+OuppTsoTuoDTgxlQW
	6GZ3PhWTQIM+VMQfLstqAdsIC/ttkOXbXBH3JbwRy/hOCHbBql93VhhpV2QxhsK/
X-Gm-Gg: AZFdTZfCzZcFbzdOmmdqn5o7vecyPR0GZu8JLfDx9lVzYEFhKV1roZWIJK4qOxLeZH9
	MzQq7P5nCSqYzOAncTI8iPMjzF/ngdA11vO71Yo1QMbTmtRD5q4fRkF5WCUSSPfWA5iTRV9pjgG
	8cCmy/d+n/UXIlDM4kySoVdS5V09vrmfjlnXJVR2HpBq7pb8dRGwatbROzjJIE+c5gvS1Sdf5vp
	tLTjA/YRL4efTQNYkRTWHxz7xEHclbE7CwWa/qMB7OhGmmAEo7RvFOG+TqJ48RZ7n+3wag0zkf/
	2pu7/H4tbU6SxL51ySb/+oV0eTNnEFLj64fBsPdDjt2/4dBpTf/7927TfNethTjJXg+TXmaIBP7
	ckxzTiSqdCtUq/6hB2Bzh8HYzP2Suj331Co6Bp2BSqCIxaelSxldMKtswLcEzrVFzuahIAFkKeZ
	b3EbuuHVIhpR8MTzp5LCE9e6uw2mTio0NNsmjrj9slOe+uuofWmJ+odxq6fhpppKdQwvkAxYvGq
	sL+hWQ1Nj6YvEkl6NZYhR1Mgx9WhtMDKiJqo+lwYGhD7IPENY8H04CCNAMAI5Rp4tBagcLqw0Wc
	F6e5Q4F8H/1xKCIrgm7QEh7CebYh4hbKP2rGFdJ7IMmZrRaUnVNNacE=
X-Received: by 2002:a17:906:4fd3:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c52624a4bf3mr608307666b.18.1796644955885;
        Mon, 07 Dec 2026 04:02:35 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:35 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 21/30] rockchip: size the scratch area for the device tree passed to TF-A
Date: Mon,  7 Dec 2026 15:01:56 +0300
Message-ID: <20261207120205.1383217-22-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040238_400183_A3D20EB9 
X-CRM114-Status: GOOD (  11.16  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ARCH_ROCKCHIP_ATF_FDT_SIZE defaults to 0x60000, because OP-TEE
    may grow the device tree it receives through TF-A up to CFG_DTB_MAX_SIZE,
    but the generic CONFIG_SCRATCH_SIZE default is 0x8000. The FDT [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:629 listed in]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::629:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: E825A205AC0
X-Rspamd-Server: mx1
X-Stat-Signature: ec6rcbhxch4698ifp7wckdi6ziinwrtn

ARCH_ROCKCHIP_ATF_FDT_SIZE defaults to 0x60000, because OP-TEE may grow
the device tree it receives through TF-A up to CFG_DTB_MAX_SIZE, but the
generic CONFIG_SCRATCH_SIZE default is 0x8000. The FDT lives inside the
scratch area, so a configuration that enables ARCH_ROCKCHIP_ATF_PASS_FDT
fails its own sanity check:

  include/mach/rockchip/bootrom.h:25:15: error: static assertion failed
      due to requirement 'sizeof(struct rockchip_scratch_space) <=
      32768': sizeof(struct rockchip_scratch_space) <= CONFIG_SCRATCH_SIZE

ARCH=arm64 randconfig hits this as soon as it turns on the option, since
randconfig has no reason to pick a larger scratch size on its own.

Add a conditional default that keeps the old value everywhere else. The
condition has to come before the unconditional default, Kconfig uses the
first one that matches. 0x80000 leaves room for the FDT and for the
OP-TEE header and bootrom IRAM that share the structure.

Verified with the arm64 randconfig that reproduced the assertion: the
scratch size becomes 0x80000 and mach-rockchip/rockchip.o compiles, and
rockchip_v8_defconfig, which does not enable ARCH_ROCKCHIP_ATF_PASS_FDT,
keeps CONFIG_SCRATCH_SIZE=0x8000 and builds unchanged.

Fixes: 8dfab4e2aafa ("ARM: rockchip: pass device tree to TF-A")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 common/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/common/Kconfig b/common/Kconfig
index 47a654c03b..83e2d65ec6 100644
--- a/common/Kconfig
+++ b/common/Kconfig
@@ -439,8 +439,15 @@ config BAREBOX_MEMORY_OFFSET
 
 config SCRATCH_SIZE
 	hex
+	default 0x80000 if ARCH_ROCKCHIP_ATF_PASS_FDT
 	default 0x8000
 	prompt "Scratch size"
+	help
+	  Size of the scratch area below the OP-TEE region.
+
+	  Rockchip boards that pass a device tree to TF-A keep the FDT in
+	  this area, so the value must be at least as large as
+	  ARCH_ROCKCHIP_ATF_FDT_SIZE plus the rest of the scratch structure.
 
 config MALLOC_ALIGNMENT
 	hex
-- 
2.54.0



