Delivery-date: Tue, 08 Dec 2026 21:40:36 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xb1zI-007muT-1u
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 21:40:36 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0AAFC200207
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 21:40:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=RR60g8wa;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RJuNdthp;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762432;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=V1sTOL6RYZ9VammaGrT/UT1k/OgDfJGkOa03gdMnsl8=;
	b=CFoL71ZPYQjZRb1wWBZXkxHWFHzexetIDxI8I82HZU+RXnGZ7SmFOt8ogeWxmB9P3qUkxP
	tLAdfAvoG3DR+wiVvsJMSft2trOOxib/T7ES0Xn/tiTe+dTTVsO2kybIwjX2xuZHiahhhW
	vmbvTCu2S5Mhgd5MsxrUsARS+odw3hpM4Ra+eBpDN8B32e/KEYGjkvSX/s+aqjna1uMFNT
	GrxfRdgAhuVMVAFf3EitAc0IuVShZkGH+DLjaQQF64rR/blCJ9y4X46cro50cNcBphN9l4
	V1SyWuKQ+RQUIUY45TdgI4+Qet2tgyyAxEJ8NCu4hVEecdAS/hCZsjd/Fr4wmA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=RR60g8wa;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RJuNdthp;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796762432; a=rsa-sha256;
	cv=pass;
	b=LyRveqtre9L11T2ZdlFTC2uyv4DDsFzJERP4Fdqo1JuDe6BiQweTUryu6Aw5V0urc1pg5l
	vc6v4SUS5gZXYHehVP97PM03ZZodu2DUWyhxoJkZ0qa0HdCK9d5uzeCcd5o3vQOvd6CVBI
	FkqWDQnc37tesFXgWXDX/9lLwAS7pYd8RI95QaZLoG0b2lQQj+WCnBz3+0S6ZsRAht2r05
	gDvZuPFrXbAUWWrquUoYlhpfKs2zLxQe2pEQ5b5cULimVSHXyMrbqaDnxAey6jrux2P7lZ
	lhh/cubRaF3irkvWX2usZMnU6I0RIoozEOFyGnS6pm4LuYO/rX+4paGWy6WUnQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V1sTOL6RYZ9VammaGrT/UT1k/OgDfJGkOa03gdMnsl8=; b=RR60g8wafhadHCPItWY6EN7faO
	xge27R3UPdoLh4FGV7SOpOz9Z35PTN8qPLYIlf94rIv8CTt/DXgSac+YAdc+fCP6iSK5ML/AcWRKk
	VRhcEyrWpBnyf7V57LYwSpmhAQYjII7Cng++dVBKykNZGiJJBHtyCTZuRhmmSXaUc+wn/Z8/Lpzn/
	yqXgraFxkrr8+FR3QX91nZleiPSCK/tvjsg1nTu+c7ipR3RpJk/5LD6wlWBHFTEJ6jmxTQJy//66w
	rym3H9BkxMo1a9TB9Tb0WqXdJGvV1iPSkzMuHtxQHJXsNfMjacughF6Qml0NTU4SdblKTR/Idw/Ht
	Y3Ew5CDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xg-0000000AHUf-1j1G;
	Tue, 08 Dec 2026 20:38:56 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xa-0000000AHRK-1zUV
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 20:38:52 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DF498200B7C;
	Tue, 08 Dec 2026 21:38:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=V1sTOL6RYZ9VammaGrT/UT1k/OgDfJGkOa03gdMnsl8=;
	b=RJuNdthpEMhypWNyIgri6R4lGAj6U7PObCbBW/w9AYvssxANs7NNvkIdZDYgBzJQ6ZQ4hG
	7q7vvZAfe9Bq1l28Nugamp+BAaoLrpnCXNMGepjm2GUfnyuhddkawBOLz9FE/V9+1tpn6m
	BtDh/jWqbxEmHAWij0/ovLzGPclQnaf/id6ZdJJccyaqv65VVbrgcDznlZFk9hT4+DWmb2
	1cFIC4rTvenMVA7uSGAbw0bln3jryZU/n4pVzhP320EYERCELVB7J5wPFvvLAWUslcgdv1
	bZr/vwVfLqO0QiOFFhiNLl/YatVXHOG1MD3ptSsdkVux/vyFx96gF3QqsQ/ajQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=V1sTOL6RYZ9VammaGrT/UT1k/OgDfJGkOa03gdMnsl8=;
	b=Ir7zzk72XNU6/PpvLYPgwdbjnd+OruYor0u86BVRsYHAqjNUSwEpqXekRRMsbmEq2I/Pcn
	XcuojCTESEoEgQbMJbj7hvmIEksqAaA0oxX0LGxDW/8y6GgKLrheSdvxZsrOHoTnemelCP
	COEPEPswgl+wZwDH/VietQZAG/AdRI8ppq0obofIbVx5HjAC6Q9VhWaIseLI8znMSHjHd3
	u5t3t3HrlBiXvGqAcz90qZyq61KGywMuPuUA9LVIzdFp9kX/Sdiw5Fr1pvJ1AWdFOhHIsC
	YtYfWTdbe/aTAN48vEsPAMEXVIDjO6ycM9fYoCK+LFzfnbrh1xYuONShpHfSWA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762322; a=rsa-sha256;
	cv=none;
	b=dUCsiS2UYD3KjGzFGyuC7Pe+DXip8PnQeU/Ns027ur48NcT0aJcJHj/8sgOG4vRJmPQbWV
	1e/6q3JM6BUnB4Y72JF3WUKE7q+s4T2IyQ7o50wey0y4lDbUzd4qCzFEi3V1WZUNRNPP4P
	bzsU2QODRmit0p378yGMD8dILrDD6JrwWctzMuM5xCf3TNccybeTMf2vemLZS+cfbopAft
	dW7+n1QGIZGO9L820SG2w+SJXtL23+dLsESJLuPk6bg3syDUY7PlxC8gL4DL1aZsyAMzHF
	QXyTdcFOUDWUlYpu7OooGESsUOjuQFjvG6vmqMagfwhJv5YqQCTkDDiCZ9CF4g==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Subject: [PATCH 0/3] ARM: fix booting with memory that ends at 4 GiB
Date: Tue, 08 Dec 2026 21:38:18 +0100
Message-Id: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNyw6CMBCF4Vchs3aSmZIQ8VWMCylTHWMvaYFgC
 O9u0d35Nv/ZoEhWKXBpNsiyaNEYKvjUgH3ew0NQx2owZDo2dMblWMiMhFNMajENb/R+RgkjRod
 efMwf5F6kbx1Ryx3UWMridP0dXW9/l3l4iZ2OOuz7F0BRshiKAAAA
X-Change-ID: 20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-19ee93f00316
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2026;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=uS/ffMeKBpR02MHimsgYazsv4UYJaIYlFa3pXr3kI7A=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZE1rlUM5Hen7Yf+iYeCL51udOnl03c66lW4vk/8rfyv
 x5W2vu6o5SFQYyLQVZMkUVlYQWfqMcHz8hpIlwwc1iZQIYwcHEKwESKMhkZnm8yvjw9enL87MBn
 Lkt9DHfMMWr5fSZNbG98d6+4Y7TOboY/PHmn7ZitXO1+H/7j8TL2U88XrmefJcw2Bjcl8rl8/8P
 DAgA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_123850_672333_EC737F46 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 32 bit ARM, memory that ends at 4 GiB makes end addresses
    computed as start + size wrap to 0. barebox v2026.11.0 doesn't boot on such
    a board, like the STM32MP1 with 1 GiB at 0xc0000000. On stm32mp [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: atom.com]
                             [URI: test.com]
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: za55ajhiyho8zxsip38wem6o7c61scmn
X-Rspamd-Queue-Id: 0AAFC200207
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]

On 32 bit ARM, memory that ends at 4 GiB makes end addresses computed
as start + size wrap to 0. barebox v2026.11.0 doesn't boot on such a
board, like the STM32MP1 with 1 GiB at 0xc0000000. On stm32mp1 this
looks like:

  uncompress.c: memory at 0xc0000000, size 0x40000000
  endmem                = 0x00000000
  arm_mem_scratch       = 0xffff8000+0x00008000
  arm_mem_stack         = 0xfffd8000+0x00020000
  arm_mem_guard_page    = 0xfffd7000+0x00001000
  arm_mem_ttb           = 0xfff80000+0x00040000
  arm_mem_ramoops       = 0xffd80000+0x00200000
  arm_mem_barebox_image = 0xffb00000+0x00500000
  arm_mem_early_malloc  = 0xffae0000+0x00020000
  membase               = 0xc0000000+0x40000000

The PBL rejects every segment of barebox, as membase + memsize is 0:

  pbl-mmu: Segment 0 outside memory bounds
  Failed to setup MMU from ELF: -22

With that fixed (patch 2), barebox hangs in mmu_init(): remapping the
guard page in the last section of the address space, the walk of
flush_cacheable_pages() wraps around and flushes through the zero page
(patch 3).

Patch 1 adds a QEMU virt target with 3 GiB from 0x40000000, which ends
at 4 GiB. v2026.11.0 doesn't reach the prompt there, with this series
the tests pass as with 1 GiB.

Also tested on the phyCORE-STM32MP1-3.

Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
Steffen Trumtrar (3):
      test: arm: add a QEMU virt target with memory up to 4 GiB
      pbl: mmu: accept memory that ends at 4 GiB
      ARM: mmu: don't wrap around in flush_cacheable_pages()

 arch/arm/cpu/flush_cacheable_pages.h     | 20 ++++++++++++++++----
 pbl/mmu.c                                |  4 ++--
 test/arm/virt-3g@multi_v7_defconfig.yaml | 25 +++++++++++++++++++++++++
 3 files changed, 43 insertions(+), 6 deletions(-)
---
base-commit: fada7766edf96c47eabf554373b055d77b2188ed
change-id: 20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-19ee93f00316

Best regards,
--  
Steffen Trumtrar <s.trumtrar@pengutronix.de>



