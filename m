Delivery-date: Fri, 18 Dec 2026 14:23:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXw2-003FTS-2D
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:23:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C78E5200044
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:23:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ekQvxB4Y;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ttj67peR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600226; a=rsa-sha256;
	cv=none;
	b=ZOtsQ4RdThqtZyfA05EgzTAXMFkExrLS7WUQkunU9EOJINZKbWWE6W+p4DMx2DRxlYYmVU
	SNXkmCDzDkRgzyjQjh3UEiue8/PFyf37qLoLhnonbUPGZGsRyeSmaIoBZRb+r8ynB/Lv2R
	OJMlIQRWyadJmEpox1eF4b9T02Ac1iKrHs4YZqTuof2Pp8lu/Ty/nJ1fCvCqn1qmKZ3qjX
	GfzfYQP1MmYDu7LVF5uxDT5Eum+CwLOlZPXZojGx5AOWfGFK7pLKCE1iB+BOoF/SFfUfqe
	UPP91lYw1npvPuWjOdIsgaojD+wk8rxhd9aqyRgrWh4t64f15kLalbdXKu/xCg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ekQvxB4Y;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ttj67peR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600226;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=l+B4R0NHnIYYvxCN5rgVji212ckDAemp1o3bNoSnKOQ=;
	b=BQVLf594cF4anGYLXl/8RpWwC80LrK96NudoaFJILA7xJfVBWD5yPUzsqzxlovzTfUPEQr
	mJxWGkASMZlmS/kKYJfWKyAUrGCN4dzM7SskwhFWmqXOGIosNEYa1Jyg9PR0Jc6estpQHk
	Ur7pvLn8upgSNv/7oy30Idf2Eo2gReJhQq6o0aUF/sZDOclCUQtXjN7g4LCJEg5ektlkI3
	h24W6U8ZoCzvI3/VZWLK6FtFiR/Vx2inOKFqKd81F9aXAtz6wiYykpv3SRedFM4gGQEfGG
	uREobK2P1NYzXBptuXRWHLqVRmYCVRjORxKETGqCF4qF5c58/hG6Rx8s1eP7ZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l+B4R0NHnIYYvxCN5rgVji212ckDAemp1o3bNoSnKOQ=; b=ekQvxB4YLW/vkj
	6uJnf64bTvEn9q3bmP/fXBBSYCRLOkKuG78b3zewrQGwT2cXzdMFXPWYRebAZy+kLWAi5GpEZrmcN
	F8H+sxwaEp3XK4WFRWDd+DF3BZsnReh/zh5UEHE3wGG49up1zVTclcf/tLzM4hiF9RPmwFtTlxL5R
	aO/C4O96U/rQ+E5+kQ1R5Ps+jXiS3pyt9MNwoXQwzip+7q262zeFY1Mv1tezoZ3JRLuGb9UdmhkUS
	EUCThlmvpcXmY3Ku4kExx0OMxWRwDnsDji4xYYrfaVApDhRLjXIirT6Io7Yy1uFT9O9k0E+r2L1RL
	cU6iHCalNs0JpmHW7nPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXur-00000002YyS-49kW;
	Fri, 18 Dec 2026 13:22:33 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuq-00000002Yx7-1pGi
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:33 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso78985f8f.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600150; x=1798204950; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+B4R0NHnIYYvxCN5rgVji212ckDAemp1o3bNoSnKOQ=;
        b=ttj67peRmBF4Li0XiZ+xNpk8fpZ4kyvuudRrAmthORwFJMqHa8oy2muhsQpnIqzdPT
         Nl38zix3rQAqMIrxQ1f0VX8HRuXjfaaCZROi7XPUMgu/wzb8drR0YPCHzqZ5l8ojDtTt
         NqKRiyY2dubHs74FmUbfI19nhRU9ftmhbn0TnJA7wgMN/IC4H17flQbCA1p4zvJShzsW
         LjEiB1yuxpVphb3FsyEz6EykthUARNvwj5hRup+NSHCGSKGnTq2EQ7mNf5WjOFvIpfTJ
         /4Q6M91nEqDpcdfOmrRRwiYdNCy4kosdDhpHzKh9GyV9mdKKZrY86MYiEJDyGPBQbi8w
         6Zzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600150; x=1798204950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+B4R0NHnIYYvxCN5rgVji212ckDAemp1o3bNoSnKOQ=;
        b=qxiKyv1Zg6439Mh9T+XOuzbuvDsp5SAV5gr4uJShjIa4tgQax7LX5DDNaZF6A+giz/
         Kx67z6+16hZTMfBvjGc8moybRlePYpLwATRuNQ+cthf62hVwzMlc8ldA1D/F2Gc2yFb+
         Y4hWL/8lwvZcF5ZXmacQ1DrRg7S77Xp7clSgcpzmGWia7K/vmG5hzRD0aFOsxzcqt2a9
         7Gk588lL8ptNRwTTveZSF74PG5eaiWGHJcZy3dMtzzjpVEnZzfD7GPRhTLfJM7IEaOpw
         WWY7qkCNmXw1Sd9RX2vje13k+2LPVgmFBBgrXm56Udm24xKGWGNIrTCBelPp6f7VdZj1
         fRqQ==
X-Gm-Message-State: AB4q+uH/HdPpc0BqjHLGmz+G3yhfvYcR/+2R7XsWhOKrXqwnfSp52GXI
	3xQzS2cmIN7Vmr1QoyRkNf8HZTbHD1i0lkqqvgxk1GhdX5qXitCUj424FZEo/mHF
X-Gm-Gg: AZFdTZdIbaVCqSLx7Jya9E60QgWkFE/p6yOYqoVi2cOzcpjFFcUTqBEF5vwyNop5/wG
	fFzYuybE1Dkh3PTG4jt52p8JENb9X9H/HWwAx9+yxL0knquHEgYL2qwaiDxBOrhC9+YbuLRHpMq
	njCmp1KF1p64DqGqzXn1xD0BzPphhOrXsC9qmylBV0TWD2RaSkF0IqCFO/8PaX8/RDTV+fbb1qM
	F4xpNW6ZL31EQEncdKg4apVkh7Jt8DghWLPTIZa3gFXfmV9I6eOsMTofLlltDcg9mUwGUQtPC8a
	OLPSWn/JMj6qCYfuU0BcIhqctZsBzuj8FTjnB0UA8O05xYrBBiG7OvC8NHftOvLeEroyH/aIWKs
	2bjTPbc3GloSpKUha+QPRruvtmblGtDnqWfUnHHq5bfRHkId8G6zwV6JvkWjBZgo553lJHBQWbD
	PZd6R9xNjExb4mDcXiJ+PSrCvVoZWfjfwTZCg81Pzn3APfSDCn7yJMn9pLYsMMhohx5tWFj2pvx
	FYhMLpFSJYUXT2k15/EQnxWbMKxcxqQGGLLciO8MS6z4WFZV9hiSvh7Yg4fMteJBZSWXCbOSGPk
	HFsYTXwdnN/92PANAX6kGWjBj5+CnKWVzALeV5E1vHQmQYHZuBP0qEdw0wscrpEM3bQVyPXfcPt
	rSnLo+QHFz7SD6UouZd+wgzVZLr1cPSDDG9fN
X-Received: by 2002:a5d:5f49:0:b0:4ed:dc99:c51f with SMTP id ffacd0b85a97d-4eddc99c725mr2855107f8f.23.1797600150423;
        Fri, 18 Dec 2026 05:22:30 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:29 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 02/14] powerpc: hide RELOCATABLE when building with clang
Date: Fri, 18 Dec 2026 16:22:08 +0300
Message-ID: <20261218132220.1828138-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052232_489470_6A075514 
X-CRM114-Status: GOOD (  10.19  )
X-Spam-Score: 2.5 (++)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The second relocation pass in in_ram() walks the fixup table
    that -mrelocatable fills in, and clang has no such option. Building with
   CONFIG_RELOCATABLE and clang therefore produces an image where __f [...] 
 
 Content analysis details:   (2.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:431 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: C78E5200044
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::431:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: uipnsp738kkm5zeziboncm7aawr9z7da

The second relocation pass in in_ram() walks the fixup table that
-mrelocatable fills in, and clang has no such option. Building with
CONFIG_RELOCATABLE and clang therefore produces an image where
__fixup_entries is zero and that pass silently does nothing, which is a
loss of functionality that nothing warns about.

Hide the option instead. GCC is unaffected, so existing defconfigs keep
the setting when built with gcc.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 common/Kconfig | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/common/Kconfig b/common/Kconfig
index 0a363dc899..2e9310d6e5 100644
--- a/common/Kconfig
+++ b/common/Kconfig
@@ -539,7 +539,7 @@ config KALLSYMS_LOOKUP_NAME_BSEARCH
 	  search instead of a linear scan. This costs 3 bytes per symbol.
 
 config RELOCATABLE
-	depends on PPC || ARM || RISCV
+	depends on (PPC && !CC_IS_CLANG) || ARM || RISCV
 	bool "generate relocatable barebox binary"
 	help
 	  A non relocatable barebox binary will run at it's compiled in
@@ -549,6 +549,11 @@ config RELOCATABLE
 	  allowing it to relocate to the end of the available RAM. This
 	  way you have the whole memory in a single piece.
 
+	  On powerpc the second relocation pass walks the fixup table that
+	  -mrelocatable fills in, and clang has no such option. Disable the
+	  option there rather than build an image that silently skips that
+	  pass.
+
 choice
 	prompt "Configure action on fatal error"
 	default PANIC_TRAP if SANDBOX
-- 
2.56.1



