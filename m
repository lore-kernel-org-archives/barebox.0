Delivery-date: Wed, 09 Dec 2026 16:15:28 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbJOB-000CkW-35
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 16:15:27 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6D50620052B
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 16:15:27 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MEA3dt3K;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iL29ru8I;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796829327;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8BBzLjPzmdQ0ie89cyBJ1LC3XoJqXlxfVah09CjMVUE=;
	b=blE2/I2tIsXeBkldu5zrvFi8kbjvysCeUUAbfIsH5Mdvyby5Y9K1p6QSVF/wuj09E5bQts
	qB09EhwoxhmjXJ/QrUqVYUzP56NYYqrmeC/o0ZZwW8oAwAzIjXZq4idf/DKVHfbbbNdHpt
	hksypb3OIXtylsmbfzN9/m1p5UgScrkf9POG3ofupc0ewolz9i/41wBqnTjH404ToYZFFd
	XyG1Dk1cPfY9HbMsr4I6iTW+3/gxzxk5kUgdns8vlwOBk2YE1KIQB0ViI34BuuFUfDT49C
	U8pL0+33Rxci47n7zc0jfR2UYlgNtyx23Njnz/mdDE/EkwzYH9NrcIRRNcqwAA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MEA3dt3K;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iL29ru8I;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796829327; a=rsa-sha256;
	cv=none;
	b=H4KdQ32UmeNQFl9BGtJMr/hVDFdoog34EAH+YPLw0cve9T8GBIj/MBYeZgWlC0AJiFnx0J
	i962j289HrhCZc5feDUnza4M47AsfLX40ixMHaa54APqq+SDqWRoi8oo5KVHYb+kC9rFz4
	CfGL2qXZsJBd3ppkkz+WDJOJJ8X4WAAKEOBBvPksU9ANt35Rrp3qzfGEYdtJNg+COfsUMp
	/1waJZFEXeSD22uEBKIZWoOnbYzTMOv9qORf7yMO43ZUSv37EHyVGJDDkc0CRXGkCp5uky
	G65qvHs7gLMTkde/mTCcBioR8vd0xb3igNzejFyETlJqwwFAS35+wF1kWhi+xQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8BBzLjPzmdQ0ie89cyBJ1LC3XoJqXlxfVah09CjMVUE=; b=MEA3dt3K4ZbxyjLbcME6GT6Ez0
	ZLBkjr0X/tUFDtyuJMTsWQ1lA7SOLB4gBHles+pRkq5/Y2UalvtJXC8IzSE6pasEfA9JQD/Dr5T37
	1HEPkMGvBHWQshZoZPggePJZyYkkBsx7MZL3pKW6F8yHX1hzLRSAa6NepmJK2VjWB2C/YyCAf5FWg
	oc+q/jkTIlq1UqC/awuyEIwlD7WEzsvFmM8d4TWnY3oZZcwdP16rYLqW4mUzCZ1VKpBqp9P2pEsn7
	kyYnkNIMVeBwajADdSLnT8a0xqy71U/7P/jonS1hVeDZyYI5VKl0ueOeJ1Ns9x6DQkK53+22Y11lt
	ZeyyIBcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJNF-0000000CPRZ-2tj6;
	Wed, 09 Dec 2026 15:14:29 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJNC-0000000CPQq-3ZPF
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 15:14:28 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso9871771fa.3
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 07:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829263; x=1797434063; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8BBzLjPzmdQ0ie89cyBJ1LC3XoJqXlxfVah09CjMVUE=;
        b=iL29ru8Itl20vWJSQ/iBm7TcbN8GoKKkM0o/dFqLRJdNkCw3ZkerlxJPhknavbSkiX
         +s67ZBpgCA8YSyGktpZ61CYsj5Gb1pkkt3MZVoOMqQbaJ8Qpi0LGAI8vDHEhrUh2F4EV
         a//MUZ1yDz6DDbCnX6RTHfvH1Xtsxazi0tPoJTWal59gor0959Asumsu9gb6k0zPhBpU
         ChDG9Dw69jzDF/zjyu93Gg1DN59N8rA0oZ3LDuGdiM0dmxZnBB9oX8WkHegOWxQ+HXuu
         /nZYoQxdV0AHEOBkTqNI8kmGdt84mpWymZkEoN4GmKVtLOBBZrTS2TmATYOZcjnzBxHy
         PYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829263; x=1797434063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8BBzLjPzmdQ0ie89cyBJ1LC3XoJqXlxfVah09CjMVUE=;
        b=xVcgXOwcizeXORJGM0jvBis7P/wNP5k9x2sPCZ4c7t8YGdpZs+h3arEJVSXeW5OjUc
         hU9wuaEL5CDjUtRwLD8G2KlaUjplix8WkrDI1ye0lctxx+n0cC4PDvp+ckkuDHLTjUkr
         CeItZdvjh1Z/omlOu2s8X8R7QpPPmKAuKPgGsfmswlrO11L6Dx3xKqX/4GNGAdCkA0Dy
         ddtgc5E6W3hlnTYGc/Gw+0NONiAH2ChqeSEuVqLFeiC2HEnTUnTy2p8Che+oO6wE3dJ3
         aSwbPa2WE0iKqUv+ZpF7gDcIldVo8hpru/9apRbrVtJav5B3d+Vp5yaiSLWW9rqLK2za
         rlLQ==
X-Gm-Message-State: AB4q+uHiijupzOgVaPwamXgDl12P2N4xxVRWSE+tvOX3EZqYltCglEds
	UbzoFuHFHdv/E05+jrCITJFgdH81rxPkmU0qDm/tbzsoeoXTsIQPTzM6uCjMY2rs
X-Gm-Gg: AZFdTZdw6dO3WE3pLZHJO5+uc5Jk+5wqB6jHQzlcKBAeVkQA6GlTVvClEgLo+vP/ynN
	M4xhOpbmWHTUz7rYV80z5uvX5zLJ64QXnBPZ+6EZ+91pAgXavYfEyz+6w/sNzFoVLAQHh56R8ab
	qQ3E7GxK2Wq79ww1JkopXmm0XoGYwC6GKIXHdPP0LAPbqaiAqJJc56Stm5tIp+TUFOItMiACQxx
	Iw5Ihies4zdsr5C1Ot+fqpuGfh/+32dOvBzNOpIuFxvq1CwP4pFaOJckVHe+HfYWVTHEZfqDpmn
	U8VA4IbCm4q7PqOQMtxo7hxlMjp1cdPSQeH0HBeiqBXtlxdFuqiiTIeh42NefjSEC6HZ/X0sHEr
	7s0u2/wp4l7t7xqIIKPAu8NWO5WFR/Wvelwl6MJ2Ocvb/a/HcGhLtlTNKVnbRs0jm5la4Y3ruCg
	t8eDVjDkFs8yiBE1qTuMQsskpi1M/JV/NgbaF5X0xbNL/LJMgs+YmfXs5BEjO+8x/ytJrTx4qPZ
	AhKqHhElB6BZVRTG1h/sYZeqvvbGPct2e7Gf3K3v5eCdc7p20Ew8+B8Z9mslSE2IsD1vmL3mXj4
	guC0riSJbJ7TL3p6G+8dGrbXYj/HyJ0kSw==
X-Received: by 2002:a05:651c:a1aa:b0:3af:fe52:1b87 with SMTP id 38308e7fff4ca-3b044a6f268mr8786481fa.28.1796829263124;
        Wed, 09 Dec 2026 07:14:23 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045850e05sm5463741fa.14.2026.12.09.07.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:14:22 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] x86: efi: place the default environment into .data
Date: Wed,  9 Dec 2026 18:14:14 +0300
Message-ID: <20261209151414.2888359-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_071426_956980_C2AD05DC 
X-CRM114-Status: UNSURE (   9.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The default environment is emitted into sections named .bbenv.rodata.*
    by scripts/Makefile.env. The x86 EFI linker scripts do not mention that pattern,
    so the sections are not attached to any output s [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:235 listed in]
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
X-Rspamd-Queue-Id: 6D50620052B
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::235:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 9riqk9sf1i7btxbx51qg33dxqm1xakbm

The default environment is emitted into sections named .bbenv.rodata.*
by scripts/Makefile.env.  The x86 EFI linker scripts do not mention that
pattern, so the sections are not attached to any output section and the
linker places them as orphans after the end of .data, i.e. after
__bss_stop and the _end symbol.

That makes the default environment invisible to the image bounds known to
barebox: everything after _end is considered free memory and is handed
out by the memory allocator, while the environment content still sits
there.  On a 64-bit EFI build the sections were placed at 0xc2540 while
__bss_stop was at 0x9e700.

All other architectures that build these sections list the pattern in
their .rodata output section, e.g. arch/openrisc/cpu/barebox.lds.S.  Do
the same for x86 and put the pattern next to *(.rodata*) so that the
environment ends up inside __start_rodata..__end_rodata as intended.

32-bit support does not compile in this tree, as noted in arch/x86/Kconfig,
but the ia32 linker script has the very same problem, so fix both.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
 arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
index e9b820de00..a5765ee776 100644
--- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
+++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
@@ -38,6 +38,7 @@ SECTIONS
 	.data : {
 		__start_rodata = .;
 		*(.rodata*)
+		*(.bbenv.rodata.*)
 		RO_DATA_SECTION
 		__end_rodata = .;
 		*(.data)
diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
index 3b50715c85..3357ac3283 100644
--- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
+++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
@@ -41,6 +41,7 @@ SECTIONS
 	.data : {
 		__start_rodata = .;
 		*(.rodata*)
+		*(.bbenv.rodata.*)
 		RO_DATA_SECTION
 		__end_rodata = .;
 		*(.got.plt)


