Delivery-date: Wed, 16 Dec 2026 10:43:23 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlXf-002W8H-0R
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:43:23 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C9E7A20210F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:43:21 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Jnux7vuq;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=JrSsuFL0;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797414202;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=tv6LAis7pAJt7xAXEadYIXlS7BuzehjyQJhLNpOQ+Sw=;
	b=ERjzE9JJA1nd+9cRwEdUBZ1RVnR9dcrLPGYcg2wAEQSWcDCjVV2jJsFSFSRtSrxux1dnnM
	zSavNpL7rROuUWjjILpsAzmQwGzYYux6EuqvGicdsWmub3Ow4QelRRMoh2zZ2ZDluKMFNX
	F5UOYxyz4Ce5O6kOyEwFVmu8jZdilL98sg47dLuI84gHyrQUBTzIYdBOq2F68A/X83Lmsj
	15mSznVBtHDXf0a1uvOZJX9Szx4+Cb6h3WXsaj3wt/cHmKVn1IjYGbmLTlu9virFzygcXe
	ThLc+jNfLCQlYSyhgdxzSu5i/0o2Sqz+nv1b33ey6720jt6rNrr8E6n8FTWOLQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Jnux7vuq;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=JrSsuFL0;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797414202; a=rsa-sha256;
	cv=pass;
	b=MJqf3BlvSq0Dh2QmXuvRCONbx5GDGnqF0qYxC0n6pFhQYqBM5nI8Zp1tWzgNNSbIOAIWig
	E9vO6bt69huSV6VBtSL5oi0UZHbdYNlswkwIUaDvNqbpUKMakrQJD6LprDyp1dEXVp+3jG
	ad8HdjBLya/tONyjWwIgsfclvfsWPQKudyJp0p7vY618RwCZzeX08YDbfe8iIvQzT4RsUi
	iCERTLEfhu3pizsLVVy/xNy59R5bKpCtZBaT9LWXBv5VkjIA0tqYnn5QsWoHynAJxA1pNb
	842igbD+TxKWhYHLgUYGvp1WvN0DxCQv1eGjCLBRpdR1Oyjd64jwD0LWK/zwRQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:To:Subject:From:Message-ID:Reply-To:Cc
	:MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tv6LAis7pAJt7xAXEadYIXlS7BuzehjyQJhLNpOQ+Sw=; b=Jnux7vuq7g1QEVjzkv2tikmooi
	ooDrJ6ixNoczVcPd9Cz3vdvvcKo3EMvyEaxJltshX0UeaXxetYu5TyP/1xvq0zN7GylNlGLNyLKyh
	MYhfRzZ6OD2AlKuVO4SWBBdmXf6iYeo7MRj7q4h2kZC85FCyEgsnx9RE1Shu+mc/8BrW/qd+9VMhh
	wdFsqVEnAPW8sXG8JvxWhexgkasKhg8a3RRhkaCpsjj/bkl75qV7GE2gTBVRwt7vPLtrYtVUjRtMH
	+uvH2o9Wh6jlv1e2TfFmsac0XLV1CcspCaenQpORUgWK/0mw5NiytqwkHpDQg//xJpfdL+okg/mUu
	42FPaoJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlQE-0000000DAPH-0dAl;
	Wed, 16 Dec 2026 09:35:42 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlQA-0000000DAOQ-3TgT
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:35:40 +0000
Received: from [127.0.0.1] (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 27A1F201A2A
	for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 10:35:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413737;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tv6LAis7pAJt7xAXEadYIXlS7BuzehjyQJhLNpOQ+Sw=;
	b=JrSsuFL0EdEp11CktrjJ+Pqx5VrKfwFcnJOLD6SQeLRwnGouPS/xAmvkokw/XpeAeREGb5
	t5Lhre4WclFHLMHpVYCOy3TrkTTiA3ZCZ5hy6kjzDRrwKyCY8vTE29uxdjX36ZN+QEqXTr
	O98TRB4d6hPUlOTrMLdsaJrgQs32pmPzizTP2PqEH88shdZrEKThsyYWKGzTdzqSmU36+K
	AEvsTB9RdOWxfPRGfNOcmJAQn4v4tBVtPb7UBgPBFC985BRDENx9W68vQr9UI/AtB//+XD
	IeKUGoVn2Z2u/hd8QEKHyXcY/uupnkYsvuK6C2aas+17tfUtuFRXHS9r+ZiZKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413737;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tv6LAis7pAJt7xAXEadYIXlS7BuzehjyQJhLNpOQ+Sw=;
	b=F1gCySqjtfLEIQ+Or0K/1QDZc/NxXp/VH/lG2R32NmXXjAP1GvAwGia7nkmpMWveJBT1VU
	CXipZ6YqUKIVU6JbPkie2r8v21MAHOAv1bVrPDC46wC634z6z70ixcI8MSkmmDFpyKk9QN
	pfetfTkPQqCyvsqYBIVK94TddS+3eFFPf1AhhUZ/3mAty9QT5U+pBPZurKOJdppX4d7CAL
	UmOtTXO6w+VCX3E7reXr9cbw6kJ4yiaJQUbWKpcS/AkwLJVGeWh6qJm3IcGx/zTncOOv4i
	9dBAjkF+rjvKWG57I6h1ItL9DFxhYkmtjv/vSFQyfJQNzZEY/ZwB6wz8cEFsow==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797413737; a=rsa-sha256;
	cv=none;
	b=bQlUTs9JDyXGQR0wLN0qSHN1WTs632KGByVBGdnLteCkqTkZZ3nu9U4xhzc94pBoeLSnRT
	+fL+XLwfONnOGV+Rv/IiLS4/8AtZ08vjO9fM+y79CskPPbdkDeFeiI3S0eyQelOhRyGwR+
	RfZaCa0Xcz7EKjs0YIZWagV0n0yHVUTecFJ4PNrlHmqkSw4t2pDLVYGl821jAMKVjdNub3
	HMPp5oRtm9YPwg1t1zbN7Bsb7lEfhc9hKmsMfjli0ljbw+dPe9Nog8P7dS9aI0Q4CQP7jU
	a7rwlsbhyaZmD4S7A5PJYxp6fwdJnNlSRfDjjwVrFV4XByk0o+OxtsCWMnGR2w==
Message-ID: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
From: "Sascha Hauer" <s.hauer@pengutronix.de>
Subject: [ANNOUNCE] barebox v2026.12.0
To: barebox@lists.infradead.org
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 09:35:36 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013539_017851_125E030C 
X-CRM114-Status: GOOD (  17.50  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi All, barebox v2026.12.0 is out. This release has 393 non-merge
    commits from 12 contributors. There are some changes to the release mail
   format. I skipped the individual patch summary this time in favour fo [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: C9E7A20210F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-62.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	MISSING_MIME_VERSION(2.00)[];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_COUNT_THREE(0.00)[3];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_NONE(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	MISSING_XM_UA(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 7fwboquj3mraw1jzdaibriyqiq6axyk3

Hi All,

barebox v2026.12.0 is out. This release has 393 non-merge commits from 12
contributors. There are some changes to the release mail format. I skipped
the individual patch summary this time in favour for a more detailed summary
of changes. Also I dropped including the migration guide in the release
mail, check it directly at the link provided below.

 Here are the highlights:

Security:
- A heap overflow in the FIP parser (fip_image_open()) is fixed. Corrupt FI=
Ps
  with duplicate ToC entries are now rejected, and the parser got a fuzz te=
st
  (GHSA-xr36-vh7x-r97f).

Rust support:
- barebox can now be built with Rust code on ARM and sandbox. The series
  includes a global allocator, a log crate backend routed to pr_print(), and
  vendored crates. A rust.config fragment and a sandbox rust_defconfig are
  provided. The new rustlog command exercises the log support, and CI tests
  multi_v7, multi_v8 and sandbox with Rust enabled.

Booting:
- devboot is now implemented in C as `boot -D`. The devboot command remains=
 as
  a shorthand.
- Boot related globalvars (global.bootm.*, global.linux.*, global.of.*,
  global.boot.watchdog_timeout) are snapshotted before each boot entry and
  each bootm, and restored afterwards. Changes made while booting no longer
  leak into the next boot attempt, so the .dyn bootargs infix is no longer
  needed.
- When barebox runs as an EFI payload, it gets the new global.efi.bootargs
  for bootm'd EFI applications. It now always shuts down before starting
  them, and EFI zboot images are treated like other EFI-stubbed kernels.

Clocks:
- The clk_ops::round_rate callback has been replaced by determine_rate, as =
in
  Linux, and mux rate selection now rounds down like Linux does.
- A new clk_assigned_check command and the scripts/clk-dump-diff script
  compare clock trees against known-good dumps to catch regressions in CI.

Architecture and PBL:
- The PBL to barebox proper handover is unified across ARM and RISC-V.
  Memory, stack, guard page and the ramoops area are now taken from a common
  barebox_layout.
- ARM now unmasks asynchronous aborts (SError on ARM64) early, so stray
  aborts are reported in barebox instead of later in Linux.
- RISC-V builds now link with LLVM's lld (ld.lld).
- Memory ending at 4 GiB is handled correctly on ARM.
- KVX support has been removed.

File systems:
- Many fixes came out of file system fuzzing: reference counting and leaks
  in the VFS, and bugs in fat, cramfs, uimagefs, bpkfs, ubootvarfs, pstore =
and
  ramfs.
- Absolute symlinks are now resolved from the root directory, and ln accepts
  -s.

Drivers:
- New pinctrl drivers for Amlogic A4 and Meson G12A, plus a generic pinctrl
  parser closer to Linux.
- Many USB fixes: xhci on big endian, route strings for devices behind
  hubs, and mass storage with large sectors.
- Marvell Orion/Kirkwood NAND works again and is now called nand0.
- dm-verity hardening.
- A mipi_dsi command for DCS experimentation.
- An OP-TEE core memory isolation selftest.

Device trees have been updated to Linux v7.4-rc1.

Some of these changes are not backwards compatible: async aborts, boot
globalvar scope, clk mux and round_rate, devboot, EFI payload bootm and
load options, the legacy bootargs fallback, absolute symlinks and the Orion
NAND name. Please check the migration guide before updating:

  https://www.barebox.org/doc/latest/migration-guides/migration-2026.12.0.h=
tml

Thanks to everyone who contributed to this release!

Have Fun!
  Sascha

--=20
Pengutronix e.K.                           |                             |
Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |



