Delivery-date: Fri, 18 Dec 2026 16:31:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZvu-003HSj-0h
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 16:31:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 93DE4205CD5
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 16:31:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xvVtfLhM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t4Pzw4o7;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797607901; a=rsa-sha256;
	cv=none;
	b=QhQ5MGGYGQudAyi092k/qQPXrHbWW0nGp/4aFUp1CYXAwVzUORaU7LralvoPvSG3fm7eBr
	lLH/rabrN/qB1fjqqWQLOJTNNrA1s5HTzVp0iYTJfGm5J+V/bChMooEKIOOIlOoaTQM15X
	6WWJri86m7R0xe8Zrb725lbyHznJmIauzRz93RafFpXY6Qn2LaLrgUv60XdPZY1KoaQEyu
	CEL5eNAiyegJaDigvYwf4Jv0l+XNPhuc8SWuavehSDvFNZYLTbLmzkovVWJaoSI+klDHcH
	f0g8hQ+U8xGzNBopzC1+33HykaLjIPnKlFWu0BLuCaxMzBd03L2LKXYVEqIbWA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xvVtfLhM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t4Pzw4o7;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797607901;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Xwsr4l8PgksrIDOlLphmpKPkVWiqUF4WqP3T0YU8jCM=;
	b=OxIufVHCKtzOVBf9IYBpEzwpVU4E32hRWSeYlsP/w0LHSUiRJwG0De8YywBDWO3O55i6MJ
	GU2Xj4coV1++k71x8ubgipsN/ARWw5jY5MJbQMpM8+3p2ldEeMYD8dLcNIBBZIdWigrNTc
	zNXa/TC7gHcRMUIJ6W90Xal9fOMPL3BYeFkWM1kPgWthQ5neSDXF8DunzYiv+Hh3brDpmx
	McLPvo+5D+7MTIMtKba+SEqvscP8GBBOSlQ7eGtSFOJ3tIKc+Jib+D0SnsX8Yga1PeryNS
	4NZZlvMcdQ0bHFWkZNSnDrXXkcppFZYai780FEddUluqgw3mrKZrtggyWWZctA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xwsr4l8PgksrIDOlLphmpKPkVWiqUF4WqP3T0YU8jCM=; b=xvVtfLhMzawuFK
	xyNFqXtXKej5VlFOxPGmIkPIiyRszEA6AZ2vwqEn8EAJqCwVSFtHKQAV0A1Tkk5AFz7m2uATqN409
	v8uahvOr4PfTIi/pVbEmXlw0DLIpHgG8YHWCNMstgu0nVn7231PhfctWgKj16Vz8bagRTSZG+7HDd
	GbS9mLclRM885txWl0sS0e3T6FRexPQX+qlZdcUGqhtnW09k4Feg6zspxmL1/dCRAQWBgxVy5lHdA
	89F4STaA4DXp00a8l5mNfS26bI61zBKQ6P/BLz7du0SU8xLYn1iF+o/NcaykXa6Z+11cunW8q4nFC
	JBCa+II62hcIaS3ZjuqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6d-00000002nOG-2h0D;
	Fri, 18 Dec 2026 14:38:47 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6Y-00000002nFS-15Yl
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:43 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1334539f8f.2
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604720; x=1798209520; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwsr4l8PgksrIDOlLphmpKPkVWiqUF4WqP3T0YU8jCM=;
        b=t4Pzw4o78YSTi2jlkdS1Vj1YyCsXLzX6gjT4J5yY7A7hEKlboQKopGHEPLOzA+B54M
         +x8stanh3uud0U2wZU2emQWzcnKDz1P/oYq7h57omuqUVn8ycBcJ5hCYrJeHTAXr+J5l
         1M2iYcknE99mm7tRtUjy6zGQF+lfFR7ZxYIy1eJogB142UzxdVzWuQg+xyAMg6h+DPhW
         erhqmUgbabGmAvxX7MzIcHCRFTz+W8+UKBV4p/CaiKwczqClU2Nxzs+c2DScrlA+slD9
         6hwe+17sDg4J+90W13lkD5je3QaFjqHqyKze52aJiXWWyxL3MGKYJTUPtXrBaR2uV17z
         TYEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604720; x=1798209520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xwsr4l8PgksrIDOlLphmpKPkVWiqUF4WqP3T0YU8jCM=;
        b=gHBfxkm8WIV33GgiSKpblHsY2k4B1IW+0acAKHSCG8eK5Z3N0ZJb+eduJZ+kipIjQB
         c+JDQEbmAccfWk/ftqDixXKItTXpmvQENSMUoENX3Hpf/O4GkuZy1iwB3DWJn8eYHgYR
         dcsFnzPdExWA+YBxrpRAZ9Uu5bDllHh8kPe9lDoB5S9+TdiaqqBzSFWDfOdIBomrf1aY
         oL8qWHnOS6zOeXS7vlkkD8ek1frj+XeHjKD3DbMMdiKUcwk1/1uHmN0Be+nEox5ENyCt
         XiN9PfNS3kQTbcRwj6A9xQTZgrLkj0tpGD7f41TPQlG3/JUXUkBkScwX6QXbWpOgbY9L
         o8qA==
X-Gm-Message-State: AB4q+uG6T9RcG5wwmg7LZeio+xqlTWUprGtDP+0FkrmIkau/3lUrK2cl
	GWBxdQB0BqnsD9UoChzGKMBquUzYDxmVPqYPNwcP1tjVc+bKfyDDq5RugAo1/SO4
X-Gm-Gg: AZFdTZfCjh8coBQ7wP/uw8jZy3dPEvK1eFwUzUTM9foqaGzhbFgYE/LgEbbQ7pxSa6G
	ca2gWEFpPQlqMl8zwP756iT6sNrqzZccePysmm4aQUkT/xRLN/rs2WTXXT18uyhPJ9mw//0hCUZ
	nu70kyhHuRPHpjGYRWWoRj731oSmr6mbRHEkHRxrVOeYMXEOGaETPsUmL9vo5aV0p1SJumiIVeG
	xoLrBPQlpN4kBiQ2PFH1rwW3rogClQ1O0DqGvvtQyzIiZDoPPLfUnxDPei96ZBdcrkjGWqvQIjJ
	eqMuqowydJYBC12XNVx85nzm75izSvlPhTtQDAAotnal9D3e45wyDNVnndx2kMqak+DF3qgRLMx
	0oktsh3tLhywOvqCed8JA97Z28SMnbAOxk+2hDvc+ycrRSjcD7TQc9voZN2yUy+fgQ5xlnN9UCR
	fqkgh/yTszJisIMFjpjqAQMT8k/zwAd/AqqW8p8N6Z0/wg1Hcb43tbZGCdOB5i2OG6Oxo8i99tA
	p7T2zx708z49Fp/BztCJPFixaCV7DSrPqwVD/v9JSVTLcl/G7q4+0we/L65WxzzUvb11xUcMX3A
	yQwaHetvgwMs4PLxhmKffVM7q7Ks/uzqaaEakhOlA69wtWiKpbjD2nn+BS5sF/0+nTVL+m0Cfo6
	sq8EFXc5vv6r8l+CevgryGP8oXXy6v/HFqUXe
X-Received: by 2002:a5d:5d09:0:b0:4ee:161d:4435 with SMTP id ffacd0b85a97d-4ee161d44afmr1707526f8f.53.1797604720131;
        Fri, 18 Dec 2026 06:38:40 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:39 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 09/13] of: decide of_add_memory_bank() by exclusion instead of a list
Date: Fri, 18 Dec 2026 17:38:16 +0300
Message-ID: <20261218143820.2840195-10-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063842_315553_FFFCD2C7 
X-CRM114-Status: GOOD (  12.53  )
X-Spam-Score: 2.5 (++)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  MIPS provides its own of_add_memory_bank() in arch/mips/boot/dtb.c,
    as it needs to add the memory bank at a CKSEG0/CKSEG1 based address. OFTREE_MEM_GENERIC
    is enabled by default for every architecture [...] 
 
 Content analysis details:   (2.5 points, 5.0 required)
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:433 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 93DE4205CD5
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::433:received];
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
X-Stat-Signature: ubpgngkg4agc7o7o4znrpsexijsndsji

MIPS provides its own of_add_memory_bank() in arch/mips/boot/dtb.c, as it
needs to add the memory bank at a CKSEG0/CKSEG1 based address.
OFTREE_MEM_GENERIC is enabled by default for every architecture that
doesn't have its own implementation, but MIPS is missing from that
exclusion list, so building with CONFIG_OFDEVICE on MIPS compiles both
implementations and the link fails with:

  arch/mips/boot/dtb.o: in function `of_add_memory_bank':
  dtb.c:(.text.of_add_memory_bank+0x0): multiple definition of
  `of_add_memory_bank';
  drivers/of/mem_generic.o:mem_generic.c:(.text.of_add_memory_bank+0x0):
  first defined here

The list that decides this has a problem of its own: it mixes
architectures with EFI_PAYLOAD, which is a feature and not an
architecture. x86 only ended up covered because the only x86 defconfig is
an EFI payload, and an architecture added later would silently get no
implementation at all.

Turn the list into an exclusion instead. Every architecture gets the
generic implementation unless it says otherwise, so MIPS is the only one
that has to be named and adding a new architecture cannot go wrong.

This keeps the configuration unchanged for every architecture: arm,
powerpc, riscv, sandbox, openrisc and x86 all keep
CONFIG_OFTREE_MEM_GENERIC=y, MIPS keeps it off.

Fixes: 74c4acea0dbc ("of: separate out "generic" memory bank adding")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/of/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/of/Kconfig b/drivers/of/Kconfig
index b48c7c192d..3f7df14847 100644
--- a/drivers/of/Kconfig
+++ b/drivers/of/Kconfig
@@ -16,7 +16,8 @@ config OF_ALL_DTBS
 
 config OFTREE_MEM_GENERIC
 	depends on OFTREE
-	depends on PPC || ARM || EFI_PAYLOAD || OPENRISC || SANDBOX || RISCV
+	# MIPS provides its own of_add_memory_bank() in arch/mips/boot/dtb.c
+	depends on !MIPS
 	def_bool y
 
 config DTC
-- 
2.56.1



