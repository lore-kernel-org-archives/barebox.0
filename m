Delivery-date: Wed, 16 Dec 2026 09:44:19 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdkcV-002V55-2u
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 09:44:19 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4EFCA20297B
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 09:44:19 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1cA8buc5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C5scCAYQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797410659;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=AHvsEX+XTh9dXNRhxn2agVGq1FAQM12cqDOb6hsLWGk=;
	b=d2TI8bt+IK4MY+Tdbva9drD0zcp6sfHzTKd0lm36sNEsGKcIERP2Yil8KxuXy6SIzcdKBz
	b3JZkw9Y4GKWyYW4gw0DZzb0+s+o+grwq3/arN88tbMjaSBIh5hm9+TM1IaBAos6TgANJA
	ehXhEwsF/Qn53bKqU87OuA7djP5v89NdigM1N8pdHEkNlbn/TdIKTlJq2Z3jY4VMn7cNgX
	S198YPNBapI1YkcQ3/BRP9t1n7EXAPsGI38zNQnySSROB2wer8OZfXt8+z66BAtmVGem+Z
	32rXhkf2sMeS+LLO0B7kHhREDQahRd6HtsNR5rxbvk4scGM6m9auJr/5gwQWlA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1cA8buc5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C5scCAYQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797410659; a=rsa-sha256;
	cv=none;
	b=WzE3T0q/uN56ywgbLtD+8E5oQIwxGSEAma/pY/C/0sOi93KYYePWAAjZBqyTyTUEbyYq4p
	vBZm3zSpIl9ebzRi+/Pn7eHpp/hCpXuLe3EoBocg2wfMNyBlweuZ3Drf1Y3Pr219Gu5RR8
	VQJ4aYBW1pMFiOJnhUaXKNPTUhxk/G9eqE862AnUhhJ1EZEwh4uDECzyQkT9XVZln1wu+l
	vjUeFMUHW9G/Qltqa70DUMNdtN0c8V4gCAX7FGtXko7XkjJSeVMmHdYsVYRU5nJgzowh15
	Za4afq29JWPjFYTsEuQ+YHnG35SMSK9Fscw4m9hl0KcgsXV3Tp8soQTxbv2r5w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AHvsEX+XTh9dXNRhxn2agVGq1FAQM12cqDOb6hsLWGk=; b=1cA8buc5+N5le2KXLjb0xBWri/
	U4eQaMgTNhls1oSdGsInJW8V2xclBX7NErBXEGO+xIwttxyLxG4ogKMjSPzme6Dbw5kSg8ucz2xV/
	QUPeUvVPkDsPyUBOODS6rmuQbOHbKyNXkffo0GvN8GYchFRXM0cTAwgBcqQx6sfVd7cG3wPy2jC60
	wUdvoC8eNgqqV3Bz1aNWb9LyZRKblr2oPba2CfEXYouApRI2FQjBOAYQZQnQnA3WllXGhFdSq2FaH
	fwt34lWPDEynSkOffgI3s3eB/QQ7Ay7Rm2GG6QTWW7JjV8SdceokoSsF2ijvwVyhrReqnOIqYrOB0
	Dy8GAp8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbS-0000000Cz4a-0i1Q;
	Wed, 16 Dec 2026 08:43:14 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbP-0000000Cz2p-2ZwH
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:43:13 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso17129651fa.2
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410589; x=1798015389; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHvsEX+XTh9dXNRhxn2agVGq1FAQM12cqDOb6hsLWGk=;
        b=C5scCAYQrRm9L+gfYaukatxEOoQw8cJ8n0NmKU5LPob3pdlMPNAQdxDCxiWx4xeu5q
         8gva+08610P8xgodErWtkT+BJAIE1lLBYNtOW7Sesn3i3Gw/jOMTU9cfIjR0KH752gEZ
         ieuflwMixd7XkJaPU1buQAwGEMlIiyaIpQeobVlk/deWufTOWT4p5BFg7pb57jreobXd
         f5mgw1N7ZgLKadpruS3o3wCEZmTklndV9vna0nEJv98GCW2rBe4Wkzjd4XkcbKOcc8VM
         f1gprM+2tt2Z+/KbNQU2PcvX6KifbgS89f+cNbFHXk3mEiPMIOF56KYx+noBX3ZvdaPh
         HHHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410589; x=1798015389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHvsEX+XTh9dXNRhxn2agVGq1FAQM12cqDOb6hsLWGk=;
        b=GND2G07xvb/8m0nXe2t+TyKqXZgqrAr2w0FMRMtiXuVkfYTkc/qpVQhQYYkS3Xal/s
         S7f47wmIjaoTidbRmRMdKQtc8wS2KfNJ6vEDk+Vjbpe1fWhZX7fqfKfu9yuBAp701gdP
         Uuz862VSQCt/bAOiyLXE/asE/F55Ggr7eOKLpL7jNQ1lH8Pq1WxwjvJyu5z5KX6qpync
         IoW3sHJV6hUq158GpYQQV+uJVgxYwHf3tDggWMmsZwv3o7HalFh4IGjH7LkaiH8OTJJp
         uob7c3yC2uo0URbUFFt2ncvBatc8Nw0Dx2dHx89GbmopB0BVe/i5psGQqxCkgHnNf1Ux
         RPug==
X-Gm-Message-State: AB4q+uGN5zuheIXUdZWQvulTIbFHvj4Chq/OwD/z0IwHyiMNDLXS6kaH
	XXzLd+1F321l1yKpkaJ4bIIu0Y7w6MBx4vjhgEN+IOS4Z9arWzM8UnGEOi3Z0+pw
X-Gm-Gg: AZFdTZfTYccfuV0olkgoOB4symFp0veQdv7ClmqqwgDO1EfiuPM6bboPEG57YEYXuy9
	dxUAsupk/RHpaPGbf7JGUE2O395UgILucGzXXM9zpHFrenc3BNdf2XIGdw4KLicg3zM7cZ4GaZJ
	/u5oginRlrbnrvdDNq+qDPX84QwNoRhCSkKNPVa3vtay3SeJZN/sC+gEeyprVCHDrelQXCpvB5j
	RD8QwkHwmnYUSpFzJ3MuRgUfalsFGLkhA2Wy1Ri2QjOzbh/kWpxkZfrMtBcKsrdIgBeif0TY2ch
	JKOyWP8htEAqUt3P02ZshaSKn0zhdQrHOabA2ABHz7DUIeytr6xnK+t9e+4RWo1BbBncAh6qVPp
	Zhmp3SmdVemp2ZjOIoRNqMwHBaUrFoBj8VJRydW1xcShOSoSY2jTCaEnUWAf7SOLI8ugvIH8Afj
	O9mjM7gfp65505Vc87fWF+LaMsAAFETNsxiXGougED2PxwtdIgB0kY///LH4ERNBT8T9YFBIHxr
	gEj0wE85x5SlTYIuW46I65A4uxO1U7yEtyQnE3+KAyO1zJsHMbx4yIqr8eB9brlkCnJfAZSuNgN
	0T/Owd1Fuso5EZEdBKeyFX3l09IoNqipJtft54jnraFuzoMXOb0r5D+uoiGZtBFYwM4V+txr3Ib
	m/QCV38IPLBPEjfE=
X-Received: by 2002:a05:651c:893:b0:3ac:e24f:aa11 with SMTP id 38308e7fff4ca-3ba076ead15mr4743791fa.7.1797410589052;
        Wed, 16 Dec 2026 00:43:09 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de894da8sm4608811fa.21.2026.12.16.00.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 00/4] kbuild: collect the device tree plumbing in one place
Date: Wed, 16 Dec 2026 11:42:57 +0300
Message-ID: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004311_676740_3046FFB3 
X-CRM114-Status: GOOD (  14.82  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Four clean-ups around the builtin and fallback device trees.
    None of them changes behaviour on a working configuration; all of them remove
    code that each architecture had to repeat, and fix the cases [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: makefile.build]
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
                             [2a00:1450:4864:20:0:0:0:22f listed in]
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
X-Rspamd-Queue-Id: 4EFCA20297B
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.27 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.86)[99.39%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22f:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: dr894ku66pjzfycmm8qzaoyardww6js4

Four clean-ups around the builtin and fallback device trees. None of them
changes behaviour on a working configuration; all of them remove code that
each architecture had to repeat, and fix the cases where the repetition
had already gone wrong.

BUILTIN_DTB and BUILTIN_DTB_NAME were duplicated verbatim in
arch/mips/Kconfig and arch/openrisc/Kconfig, although the blob is
embedded through the generic __dtb_start/__dtb_end section and the build
rule lives in scripts/Makefile.dtbs. They move to drivers/of/Kconfig,
next to OFDEVICE.

CONFIG_BUILTIN_DTB_NAME is a free-form string without a default, so
randconfig can leave it empty while CONFIG_BUILTIN_DTB is on, and the
arch makefiles then contribute a bare ".dtb.o" for which no rule exists.
MIPS and openrisc each grew a local "ifneq" guard for that; the empty
entry is now filtered out of obj-y, pbl-y and dtb-y in Makefile.build
once, so no architecture needs the guard.

The same applies to the fallback device tree: common/fallback.dts is
board-agnostic and already has one build rule, but arm, riscv and x86
each added fallback.dtb.o from their own dts/Makefile, the first two
behind CONFIG_EFI_PAYLOAD and x86 without any guard. It is now added
centrally when the object directory is a dts directory and both
CONFIG_EFI_PAYLOAD and CONFIG_OFDEVICE are set. Behaviour does not
change: only arm64 and x86 can select CONFIG_EFI_PAYLOAD, so the rule is
a no-op for arm32, riscv, mips and sandbox, and riscv's guard was dead
code.

Finally, the dts directory itself: every architecture that has one adds
it from its own Kbuild file with the same line, except openrisc, which
gated it on CONFIG_BUILTIN_DTB and so skipped the directory whenever a
board had a device tree but no builtin blob. The top level already knows
the directory, because dtstree is derived from the existence of
arch/$(SRCARCH)/dts, so add it there once, gated on CONFIG_OFTREE, and
drop the six per-architecture lines. powerpc has no dts directory and is
unaffected, because its dtstree stays empty.

Verified by building, with each of the last three patches applied: arm64
rockchip_v8 with and without CONFIG_EFI_PAYLOAD, arm multi_v7, riscv
virt32, x86 efi, mips qemu-malta, openrisc generic_defconfig with an
empty and a non-empty BUILTIN_DTB_NAME, sandbox and powerpc pcm030. The
device trees produced for rockchip_v8 are byte-identical before and after
the last patch, and the only difference anywhere is the position of the
dts built-in.a in the link, which shifts the .rodata tail by a few bytes
of padding. checkpatch is clean on all four.

Alexander Shiyan (4):
  of: move BUILTIN_DTB and BUILTIN_DTB_NAME to the common Kconfig
  kbuild: skip an empty BUILTIN_DTB_NAME centrally
  kbuild: add the fallback device tree from one place
  kbuild: build the dts directory from one place

 Kbuild                  |  1 +
 arch/arm/Kbuild         |  1 -
 arch/arm/dts/Makefile   |  4 ----
 arch/mips/Kbuild        |  1 -
 arch/mips/Kconfig       |  8 --------
 arch/openrisc/Kbuild    |  1 -
 arch/openrisc/Kconfig   |  8 --------
 arch/riscv/Kbuild       |  1 -
 arch/riscv/dts/Makefile |  4 ----
 arch/sandbox/Kbuild     |  1 -
 arch/x86/Kbuild         |  1 -
 arch/x86/dts/Makefile   |  2 --
 drivers/of/Kconfig      | 17 +++++++++++++++++
 scripts/Makefile.build  | 25 +++++++++++++++++++++++++
 14 files changed, 43 insertions(+), 32 deletions(-)

-- 
2.56.1



