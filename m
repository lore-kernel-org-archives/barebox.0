Delivery-date: Tue, 01 Dec 2026 12:52:25 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMPJ-005Cfs-1p
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:52:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EB118200033
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:52:20 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=eZ4tt5xP;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M0j4S8mU;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125941;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=onq3wgj8EHcjeHt4/JZoLCqmgBCMfOj5QX+Duo9iqqo=;
	b=X/M/ZZXaikGx9paj19PgdE7OSJfKTqxNQ89hiH759bCVU7lg0qXXVCuQjPLBdCLXMqKKZH
	naCzkfipYGfjGKjzeLOC5g10GX36LKqREcggOnK04znbymbu/DnSCp+qzWSOCzzH7+6yH8
	ZrJoU822jYSRDqrbXrZTj6Yo1tJtxrsWwwSaS6AyRLk5mMYP437PIdRiaGZ7+P1TCjOy5r
	1o1dGfj0oEZlDREoBx9gWYWuGG3zNYvPjVkJRFkr1KY5f1P52xT899uLQXeSUePl5DiSsu
	dILDnp2flacS3UWGGdSw7oU5rxB/DDhzuFg3cJokbnEho+gc0Rlkj5ILhqmYPA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=eZ4tt5xP;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M0j4S8mU;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796125941; a=rsa-sha256;
	cv=none;
	b=W09ANJuVO24w0bT27BLxLFHMV1Jkaeg2d6W23mz5kRNDpXIfw5br+n84uCLvtTy0YnkwyT
	+LOvL+/hrwaSaWFwcITAEt7M7YdvvJhlTdYgoPtQqUR8OvrVXCcN+csoddOPE0Y+T+1zYp
	QjeO50rusmitak6BtBTSGHBm6FMxppM+ro1oX6pXvd7OGGnNXzoSzBkIGBrGiJjJmJjHf+
	XPaDVykZq53T8F7XUkJXx8Rp9FynPjw05UcRAJgZSBE+M0jXBQBGv8bhK8VturGmS9d2yJ
	LjN240EfZ0UFE7G02C/tZmToPQws/wKNGW3RsVj4mxorZ2AGI4gKtCduTm+1pw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=onq3wgj8EHcjeHt4/JZoLCqmgBCMfOj5QX+Duo9iqqo=; b=eZ4tt5xP+DIC/BHGhT9s7P9OTD
	ZrC3TRqwsHRyn9A4mVCA6o1q0Y0uzRQ40kIu8bBuNmhY55YMvoUUkfuDu/Zn4PoO7JAnSwGQpFh7/
	yiyYVj59IfJpb7n5OHR8V+RdA+z8ooLqOcf5YC3TGc11jB03rzG+NbuRyaT9yyCGRTj2RYPMynXRe
	LMvEPSD2CS8rUELrDJU+qrpZXIwy64sLlYkJKzIieFKD+Ongyap7TpZi51VoaJZQFyIswG+2WHO0j
	iAtjGXs6M3mFJgpXtBU/3L0Qx7cdUHGRPsA8qjSJPxxW95xxr28t5sHrnx1wgkGe7L9p1POZiZsYl
	5Vhx5KxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMNY-00000007er5-2u9b;
	Tue, 01 Dec 2026 11:50:36 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMNQ-00000007eq7-1Dcc
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:50:35 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2061072666b.2
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 03:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125826; x=1796730626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=onq3wgj8EHcjeHt4/JZoLCqmgBCMfOj5QX+Duo9iqqo=;
        b=M0j4S8mUP2SUIQk2fVCwnktb6hyizE9ksHUx4NwRFTMUBpx8Wyny0+Uh01f71CFC0O
         suQ3tZyIpKFv0hCw6WE6R4MWI2ySZn130g8hpA4T9Lx9TZukm8RuREf9/FfGhURC2jmF
         js8DT9TGQExbwg0r9Ry9CqMBU6QTFmb1Z5smX7579hwQvM0nXmsDmyB+n50gWVuy2UI5
         y2a8gi5MGGwCpycDD9oMnEpPXk+YsHZg9UqTjvUTtiM8gzKnmrXIvJ/at53dCy6hYcgE
         g4vZplMkYl8zXkO4LuDGhKEYfHLStEauxggx38ZYbk+8RJL9rqKvFRfUfQnYLk3nvbad
         n1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125826; x=1796730626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onq3wgj8EHcjeHt4/JZoLCqmgBCMfOj5QX+Duo9iqqo=;
        b=a+VoZnczbt1RYcc5/OawvThyBkz76iwKzItjRq192gpoS/VmTLC5bDz6njfP8Gu62k
         LYO1vo7BU3UxzNmrRwkXyeRzMYxgwrpGFGyCkbGxJljqv8q2qMwoBohnlOsWGYTHvjoW
         qptfOraShtVVyooBb4c+TualHvVdXpJRQfKb1OmUhY/3A196qWbs/A/gex6ka40/Y/gi
         DtEJr22QPWzI6ngbQHHfJj2HQevsQEEEo+v81ClyfJlmv4occ83GOfz6U90aYqnbdY0J
         F4BfUB9wiQhqq7275M+xU1ZdVxlpbnY8DAKmZrQE4NISE4z64vLdV9C0rPK9kjCRIvp/
         +pYw==
X-Gm-Message-State: APuU4Z+vN+1y1tga0XY8bfbwXS/WsiLRNDWD4HmCdy6O1GRhiAhrN8fR
	jAl0hs5kGoA7DFiY5C0XyfIccd3BK8wLzJ98xO5uzTcKRCqqreFSItIEedLd/fn/
X-Gm-Gg: AZFdTZc0HnCKZYcRvxjy2CEutR6SNPHfsFhZsEhDl9kcKU8ZnYHArJf+Qjgd0dUgh6+
	yWrXdLHhxdNDN0zI9efZGqrMZXwJoixG6YgDFMK9qgNQQawudXDyJMIpYxALjfWsKNdVxWJXLEV
	udVREnMpuj7pv+EH+CpSOvwf7T60YHzH0Ne/l0vQF8K/+BeWKRjxuqW95HT7daRrtS5TGgaUgv8
	hs9Xvt5fzRevXa5TSMaBYs/RybIo0OsC4sj393N+bc5zmgdyARPqEk6AFvTbtx4+AO31kHZPeEY
	g2Vd1E2skF2P/U2WcQ10dqRUYursYed0PSKZ/WrK9pGCEriPy6LHxuLuj1Lyz8mHSalgU8/IzhY
	2GY6HBw96vP7/bG++SX/b2EqcXNfiAA7UHjGjubeyKPv07arcUM0Ly92iG1HvadynExT/xkwauQ
	uGSaTGCJNcAm9Ev0Jle59ODv/YmBnJdQPujEowhFKQ2h9XKoQIxguoDH2q2EpKLEn+v+/7vzmRu
	yh3zcEcPsknvH0lIGUtNJ78FXX+4su1qatzW8HisMEY1FWJVdO0ZEV5S73n3tXyAdmb/2ys7CQ/
	ZDnq2BcMw40JVqfWfYwSa109gL+fH8HZEA==
X-Received: by 2002:a17:907:d1a:b0:c51:b3bf:14c9 with SMTP id a640c23a62f3a-c51b3bf1fe4mr1523572066b.49.1796125826110;
        Tue, 01 Dec 2026 03:50:26 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1273393966b.75.2026.12.01.03.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:50:25 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2] x86: efi: define _end in the linker scripts
Date: Tue,  1 Dec 2026 14:50:22 +0300
Message-ID: <20261201115022.984672-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035031_423373_BE7F92BB 
X-CRM114-Status: GOOD (  11.47  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  common/kallsyms.c falls back to _end as the upper bound when
    the size of the last symbol is unknown: if (!symbol_end) symbol_end = (unsigned
    long)_end; Every other architecture defines _end in its linker script, but
    the x86 EFI scripts don't, so any x86_64 configuration with CONFIG_KALLSYMS
    enabled fails to link: 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:62b listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Stat-Signature: miqeeoz1h1zace7zdumgygwu4drsjx1e
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::62b:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: EB118200033

common/kallsyms.c falls back to _end as the upper bound when the size of
the last symbol is unknown:

	if (!symbol_end)
		symbol_end = (unsigned long)_end;

Every other architecture defines _end in its linker script, but the x86
EFI scripts don't, so any x86_64 configuration with CONFIG_KALLSYMS
enabled fails to link:

  common/kallsyms.o: in function `get_symbol_pos':
  kallsyms.c:(.text+0x207): undefined reference to `_end'

This is reachable with a plain randconfig build on x86_64.

Define _end right after .dynstr, the last section that carries loadable
data. It deliberately is not placed at the very end of the script, as
.comment uses an absolute section address of 0 and would drag the
location counter back to the start of the image.

The same addition is made to the ia32 script for consistency. It is
untested, as 32-bit x86 support is documented as non-compiling and the
toolchain here has no 32-bit libgcc.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/x86/mach-efi/elf_ia32_efi.lds.S   | 7 +++++++
 arch/x86/mach-efi/elf_x86_64_efi.lds.S | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
index 0a3b6ef947..e9b820de00 100644
--- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
+++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
@@ -80,6 +80,13 @@ SECTIONS
 	. = ALIGN(4096);
 	.dynstr : { *(.dynstr) }
 	. = ALIGN(4096);
+
+	/* kallsyms uses _end as the upper bound when the size of the last
+	 * symbol is unknown. Sections below carry no loadable data, so the
+	 * location counter here is the end of the image.
+	 */
+	_end = .;
+
 	/DISCARD/ :
 	{
 		*(.rel.reloc)
diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
index ed2ddd5248..3b50715c85 100644
--- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
+++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
@@ -75,6 +75,13 @@ SECTIONS
 	. = ALIGN(4096);
 	.dynstr : { *(.dynstr) }
 	. = ALIGN(4096);
+
+	/* kallsyms uses _end as the upper bound when the size of the last
+	 * symbol is unknown. Sections below carry no loadable data, so the
+	 * location counter here is the end of the image.
+	 */
+	_end = .;
+
 	.ignored.reloc : {
 		*(.rela.reloc)
 		*(.eh_frame)
-- 
2.54.0



