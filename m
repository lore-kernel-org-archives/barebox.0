Delivery-date: Thu, 17 Dec 2026 16:47:15 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDhL-002wgR-1I
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:47:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BA3DA2020E6
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:47:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=0hIQp9Vw;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HlX+2RlR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522431; a=rsa-sha256;
	cv=none;
	b=MBj/uyr4aQJNL33Y+fnAlcIVtQQCb8sNeGH0UW+c0cy4XkratlKoR+ofep36VCSWXl9aWl
	gWeofyZHj3rW9WhtQ3uAU67wxKeb06OdHjqEaeiXka9xajRaNbkm5NSdDWQRtrvnWvnHzn
	NCYOGk7olK76Psfmo8rCf2f7QzLrlDyFrab4ZwPrcQ7JkCA6KS6aKTTq8ROH9+lwJ2DKN1
	6hGL061/z14Q6EsncX0A9GczFTwpvnPxIFpdF9ZMzLmnv9T2otEcFHWNiO6H5RCUdHVXQ4
	hwwTJOu+hjcm7fBOxGIVnwRc+JigG+FOiHncMqJsqo3/CXZHpwcmDuscwmyOlw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=0hIQp9Vw;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HlX+2RlR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522431;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yRcAhXtoWq2Yw0lBXLzbf7EhVWXoUrD+LH3YPGg7zcM=;
	b=VdoR2c5kZt5KCgV+K+yXfKuUMrxrT+0rm3oxSatxxO8LeeDYVkRO6slDO4ZDAnAhUwE9tP
	tvbJAdDWa15wpbMOBGDqN5xAuzyXiA0M3Qc1/bGYICM4y+ny3/Zgpb9OklBF+jKGyspsKF
	mEfdNvBQTKgxggVvH6Htt1hE9CuY5/A4o63yKThDWTV38lyfqovwCdh4jNyp8hScAfL+Ng
	7dgjlrUAlWsdrwlK7n4HqV11oFOLJ3NONNR+4u0L8ZrEiT9DurI5sxFh7EQiuHnJ8GBiiW
	bxc8IjBm/stXgB7Wgr/rjLBdF4LPlVAJXs9wc56C8Z4TPBGCRZzSzgTLA859Tw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yRcAhXtoWq2Yw0lBXLzbf7EhVWXoUrD+LH3YPGg7zcM=; b=0hIQp9VwTIHr0K3IVUq3VEy6AA
	5GOJLf9HJogmD9aJPapwiAkRWIEsbKKPkzCGaiexbseVTbZeKMQGZepPZ7DsUsC+offosr5uMXHpI
	51jzfgCJSPayaiI3QFS3D3wtyB4g1m6n5mO0x9Lg5MEvYTNn3pYUVRdvgnzSTWVtrXr8toiT4bbGs
	JNbKmBMVbRMDQWkqjH0AcDIzs1ma7d/S5E8upf48CBxoZy0vECRfJbInv/SdHqS1OvV2pZLjn3z+Z
	XwlnCUyUsnzbrmuEYkvWiYGapvWB+uikF/Ak1vKoWmoqH1+hOq4R0a2Wx13bEzI7/Gg/uFyDsN4Zz
	LZ03A50g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcE-0000000HEAj-2fOT;
	Thu, 17 Dec 2026 15:41:58 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcC-0000000HEA9-0QVK
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:41:57 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso7389275e9.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522114; x=1798126914; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRcAhXtoWq2Yw0lBXLzbf7EhVWXoUrD+LH3YPGg7zcM=;
        b=HlX+2RlRkRonUMhScbLETu67jOkDVYMYvEfHjtf3ZRDirkmpniKvGi2Ev9XsBjhRc/
         gETkFuG3HyAyJERfVoMsXff1i6ecsnvPNeyLo433P98YCjt0g4Ye+OSIpWFeAeH/X6ca
         hMK0j3ToRpafWYPxx8gzKjJYughn5Mrkey5uvAtZNY0xLWWo3N8cxdhWmk3K+BkA6Orb
         J/K28rF0+3XotAtGsYDEmePPE+yle70HzAi2wHNRX4+0TAiJ9PNe3vMB06y5a792sak0
         kkRb5croWDK3oRohLPAfHidrTQpczM9lTWBGIsXob7uPf3MmH2K9xft09SAN6+5LZ9cT
         KcTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522114; x=1798126914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRcAhXtoWq2Yw0lBXLzbf7EhVWXoUrD+LH3YPGg7zcM=;
        b=jgku4U/2dEZH37hz9TmQL3UZd3USLm7NoJmAWNEfALqfDGDxwo6FFv1rdaHcRHywwQ
         aaFdFhMSpjXmGJ7d6j1Q19MasLKSZAKbMlfHv1KyXsQMvYdQiFg4gbnjuUwQQ0qtYt+v
         6EOI5fT31cL+Ay6t7T7YslLPdFf8WTzAfSocGYKR59GYX2u77qytUtqhU2A9V097Zewn
         OYIS9AIL4bgFkXcGIzN6WvQYYSPasOPhjXL5wPV8cIfshNnZinv5Tr7mQaV18Y2ac2IT
         WpT3dBCwVE66grXKjYpE1Q1qntKfTnSe/s676e1T52OqolwtZk3MUMjy+i9pupIc9YLp
         6wFA==
X-Gm-Message-State: AB4q+uHXDz9NZYClnBXMNeF0Rl0FGVJC5Au0bAKC52HGlH0xI+z1DZLV
	Elr4TpaKkGwb9P5s0EiSWUksEPr8Y1tfYMD6Pzj52YcIGp0MNQFbA4/4/4ApSIgxy0o=
X-Gm-Gg: AZFdTZdez2CNZ2pBpqne+3rQnmVTfR1atc3/ArGYLp3J3yo5bVBC4hfhtjuIpYBftHs
	nUnDtx8cRjK7MF+f7etOgNcUWvagvN9me3euFwQAxXInBi62iLMhx3swHwnS4E7Rmmmlb7J6fwg
	K4iAvgOMvmyByhgXcmN567DXMCVxHyYOFyYkxFNvBKxuV/ezvQFICz+pxgUcV18nV0YD/jJNfDY
	orLiGgKS495jztqILz3qkMc2iAh3f+1gwQlklBENuV9ra6D0eT1PcFWsi33hTn9XNs/IFQ/pp5b
	9ptJkURjgI8DZ63smSlI5ZCZJubK2E+VZ7V1b6t7cThSzG2bg8441VDYahwycg+fnGgjlPaJyQd
	d8Napvevx44K3JUWhNhaFvfZaYfHYM68XbxXn4qIJgrrFiwkWAT8lc60RAq0djslRXnQk45W3JG
	j7KW/3FB2RpJnLMFJOZJZf/WC6zGTER1RFGr01iBYpPYj60QL5ArCeY+RvqfLekEkiW11xUrDSh
	R0VKJPcKkWdmXbvSV6+/AnDl68jsn3Ak18+e8Ke3bFBMjTzFqHs0ZL9eZrDK4f8y8npDVgklOhh
	kVNEmEIvZPy36L2GYte2uIUINP52BdoEGroB4yoLHwfwEGwx7L4BWjX/S2SvgABdrbwVJ9A7xDQ
	mJEGESlzy9qEY9Hg=
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr37193495e9.9.1797522114112;
        Thu, 17 Dec 2026 07:41:54 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:41:53 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc defconfigs
Date: Thu, 17 Dec 2026 18:41:36 +0300
Message-ID: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074156_176834_F206C039 
X-CRM114-Status: GOOD (  12.15  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  A series of fixes found while building the powerpc defconfigs
    with LLVM=1 next to GCC. Three commits are about the compiler: two hand written
    builtins that clash with the compiler headers, a flag that clang rejects,
    and a set of macros that need cc-option and as-option probes. 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:330 listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: BA3DA2020E6
X-Spamd-Result: default: False [-10.79 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.38)[97.15%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::330:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: nyizszdgw8trnrpadwwndpkskn1nxgws

A series of fixes found while building the powerpc defconfigs with LLVM=1
next to GCC.

Three commits are about the compiler: two hand written builtins that clash
with the compiler headers, a flag that clang rejects, and a set of macros
that need cc-option and as-option probes.

The rest is about the linker scripts. The QEMU ppce500 entry code was
placed by a wildcard that also matched the init section, and the output
format has to be selected explicitly now that the mpc85xx boards share a
script.

Two differences of ld.lld are handled once for the architecture in
arch/powerpc/include/asm/barebox.lds.h. An object that only GNU ld loads by
itself has to be named with INPUT(); this covers the entry object of
pcm030 and the entry and reset vector objects of mpc85xx. And an
unmentioned exception frame section is placed wherever ld.lld likes, which
moves the entry code away from TEXT_BASE on pcm030 and eats address space
the DA923RC image does not have, so the section is discarded. The mpc85xx
script also masks the address after the reset vector, because ld.lld does
not wrap it back to zero at the 4 GiB boundary.

All six powerpc defconfigs build with GCC and with ld.lld, and both
linkers place the entry code at the same address in every image. The rest
of .text is not byte identical, because the two linkers order the input
sections of the read-only data differently, and the image does not care.

checkpatch reports errors for the two new macros. They are false
positives - the tool parses the linker script syntax as C;
`--ignore COMPLEX_MACRO,SPACING` brings both patches to 0 errors.


Alexander Shiyan (9):
  powerpc: remove the __arch_swab* and ld_le*/st_le* builtins
  powerpc: probe the compiler flags with cc-option and as-option
  powerpc: make the hand written assembly build with clang
  powerpc: fix the place of the QEMU ppce500 entry code
  powerpc: select the 32 bit output format in the linker scripts
  powerpc: drop the sectoff relocation from the got2 fixup loops
  powerpc: name the entry objects for ld.lld
  powerpc: mpc85xx: wrap the address after the reset vector explicitly
  powerpc: discard .eh_frame from every linker script

 arch/powerpc/Makefile                    | 11 ++--
 arch/powerpc/boards/pcm030/barebox.lds.S |  5 ++
 arch/powerpc/cpu-85xx/Makefile           |  2 +-
 arch/powerpc/cpu-85xx/start.S            |  4 +-
 arch/powerpc/include/asm/barebox.lds.h   | 30 ++++++++++-
 arch/powerpc/include/asm/swab.h          | 68 ------------------------
 arch/powerpc/lib/crtsavres.S             |  5 +-
 arch/powerpc/lib/setjmp.S                |  3 +-
 arch/powerpc/lib/ticks.S                 |  2 +-
 arch/powerpc/mach-mpc5xxx/start.S        |  4 +-
 arch/powerpc/mach-mpc85xx/barebox.lds.S  | 18 ++++---
 11 files changed, 62 insertions(+), 90 deletions(-)

-- 
2.56.1



