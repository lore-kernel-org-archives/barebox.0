Delivery-date: Wed, 09 Dec 2026 14:26:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHgl-000B2y-1j
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:26:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 03C4B200F45
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:26:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kGbk2smD;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b="TeTEgm/k";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Ayq6mU1S;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822791;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=coX1xQUtI8PrnsaL9XgWXj6oKcCAMu1pXa6an8bHAeg=;
	b=Mgt1AWzPBp9oqEovIKf7Ikyk+AP6lZ5sf6jytTuAEogiUuaCifKt8t1K3TmIRs7PUIkgNP
	yU7kJC+OGEkR5geOvwlyFyL3UL394l7kp1Sb+wNA8FDsqOOywj7PM1dWWC/FCw8xzw4w93
	M5syY8pD39G65cUqEj2A9RBc8FFyYE7C7cFJBh/8pq9N0tqLqZrJRYyqHyDB6W/elL7yBe
	6TBc+B3Dji9CCsO+hjbfq92UDomEbMClrJKvuXW3uycGnaGyS0bVc1Qph1b1FyJF9dfOOW
	uY1fYx8fG5sYKY/T8W4/mYJ7iFVE8yWFaCa20myR3shz2WjwcRwGVmjXfMliNg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kGbk2smD;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b="TeTEgm/k";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Ayq6mU1S;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796822791; a=rsa-sha256;
	cv=pass;
	b=VKN+33yi5oJovgDh4U7W4aOe7IBtGVMUwS0hX/O7FDzJOampkmY0hXuGGxu0PUJdywAYkY
	0+KLQY/K6xMU6iSsGTKwL688x1KcY+YY1H7plBLInf+ha9PhoZIL/Sm22YGsaC52uB11Oy
	tdn+ypwSh2GvkZ+PZjh3e1iw72S1XEQyU5noCs3KIIpugF2yXSXHViCnSeqvpGRw5eAFWv
	nXwqmcppPgy8V4CyxvZW1n7eXHXcajpO5FJBztOzdMKbx7Js67CWK9zOj8tWmldmdqTt0s
	hBK6KGX71g1INiMYK6+fddKaOMDoidZ8TMnGKq7sxRqKDam9XbKnVbVAuIvQlA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=coX1xQUtI8PrnsaL9XgWXj6oKcCAMu1pXa6an8bHAeg=; b=kGbk2smDO0HrjTKqqDI76IJU48
	fe/E3k2NP4cnJ1ZTFSA2W9IGLuT8mi3BoYWVFYRucFk87Q4Sm+1tlgGezq4vhgKmChDFLago/iDNw
	yZ1AgpJ0qxyL1ni463N1ZMp5JlG4edBCjrvwkFU6+3FGkk5V+uELfTrdsGGwiz1wFuzLIz9wZNbcw
	vOehSjy9X5ynTShQrqrFIBpNMKmwa0o/dXbdokfJXVdBljLiPzt9FVr3aUU2vWhhrdF1L8KkcKhBu
	cKBNLGkgxzXe0D/vsvYk2QkK2X5nRAEhDchLA3rZWMTkc5nyQVu7jeGe/Zg12MXkhJ71syMXtyRZU
	qQSpMkJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfk-0000000C6zI-1eh4;
	Wed, 09 Dec 2026 13:25:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfh-0000000C6xk-48cX
	for barebox@bombadil.infradead.org;
	Wed, 09 Dec 2026 13:25:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=coX1xQUtI8PrnsaL9XgWXj6oKcCAMu1pXa6an8bHAeg=; b=TeTEgm/k0xVDamzf0cuNsH7vwj
	SN8BFh0dZ8OeOMNldtwYB3ncUh8CYBeBi0V5Wv1fV/UzNPU+sgwSSvWMszkEfMAQci9dhIL3L35/h
	c/HXkQz0f4AsHT6FrwYUBUvgKuu1Zm1j5KRlBv043SXThiwdOBuyLMXcqGu7FkPtZVQsMIDB479YU
	eftftpbfbncp3gg7GuzpFlQhzOQ0ro0d9pD8wXPQ2K+GKoMe2OZCHsQHCATKUCUmkWweSnrlwiXWN
	91RUh9qyp3WkJeAyhE40BfRIIehHbsHCzwHAfnoX5MLolMWPg1GnU3Xjrks2MofLO1ZgOwzuC9xw2
	GWYy99og==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfd-00000000irY-06jf
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:24 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6A00B20013F;
	Wed, 09 Dec 2026 14:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=coX1xQUtI8PrnsaL9XgWXj6oKcCAMu1pXa6an8bHAeg=;
	b=Ayq6mU1SNGOrdt27utcxhmwvLRtIvh3oXqCHP0wmS8Z9fKAj/+L4OGPrlXiy5B89QqdcKD
	26RGjryVk0xNhtfF4isX59TOiMQMJjIwXl8px1DXwP2XRv3fdLbwbU0lfW5JT2qk4oN7WL
	iKIgEQyaj7c4ceh5mSlX3gQ/4h2EzNo275ys/Qoa04h9EoGXLHx1NSB6EuHsiNUvXDOLgL
	b5QNsZWQJO5Z02frvgTLX9WCNncWm0BYEx6QDHOGWnIuXyWJ6ZreE5eHgKK9V28hi1HlDm
	rzalE8+AuJLLpVhJ9o/pbmoYCcq2HdZnv0oz6XGmVmDiQAsybdIPOUdPxJU5bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=coX1xQUtI8PrnsaL9XgWXj6oKcCAMu1pXa6an8bHAeg=;
	b=Y2g/wfiNvqkXLrEew6RCTVIU8IbsFGYLCE3tD+AOrrEQwFHyNUNn5+RYTR4JnrIYFgGHK3
	HSo1XT4hKcuzrqXuNFD6cozhzeNvwDlzEN+M23yC3i+Vj32m8JrEHi8fafQPpQhdp9PYfT
	1awG4bsjVKsioc33QSKWCaxI7fT3biUkjq/BV7U0k8iNihPbp/ZWdPSBr2JwPEW5x/J613
	XHcPQoHBWP6ztXveYQSGL394olxn4JsEGZg3k5v6mz1sehvjn3uGMsS5zRQzOl6GGQVaBg
	fyhirPkDe1J5tmCDg9LcDidAqKOHDxt3syGP5+sxzt65wt8QTAUQchLGH15YVw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796822717; a=rsa-sha256;
	cv=none;
	b=KSXxilfaqSedb3DAKHS5L127PCoiMKQivcXG2ydN2ZegvQDFRmgbWrHXV2uUufU9Gvl7uP
	Wk07PcThlANOj1h7wHWl8Woyg6je2jZxDp35orrxgcHxPzJI2Q8BlGU3271P7qKyOynGXt
	ZNqoiywoTdZbKp5xGG/o2reFBR9/Rlaq0GbPwryCtfaqLR2qaO00WNXf4I9Ug6ElGVXjnU
	px3TUmw4Q5NRjMvOKbw4EZy6x7+HuQfCxmNJDPAxfUF5aW3vu8JpA01K9qKE/GtC6seo8f
	f4l9pRpprDlKyKVZ+Y8yt3NQFhNIUa+H8cQG7jKsGW1FQV3h2xtSZquSwuK5dw==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Subject: [PATCH v2 0/4] ARM: fix booting with memory that ends at 4 GiB
Date: Wed, 09 Dec 2026 14:25:10 +0100
Message-Id: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOTQ6DIBCFr2JYdxrAxGhXvUfjQmGoNOUngMTGe
 PeCPUF38yXfe292EjFojOTW7CRg1lE7W4BfGiKWyT4RtCxMOOUd47SHXC9gDCgk57UAP7/BmBX
 QSnAKDBoXPsAGxKFVlLasI6XMB1R6O4ce44/jOr9QpNpejUXHVJLnJ5lV7+/RXIVezYJLJoScx
 N2jfa4pOKu3q0QyHsfxBSuneC/zAAAA
X-Change-ID: 20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-19ee93f00316
To: barebox@lists.infradead.org
Cc: Stephano Cetola <stephano@cetola.net>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>, 
 Ahmad Fatoum <a.fatoum@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2741;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=T+ZwVPqQ+Kz0WeYIYqT9R30Y75y78OS1vy3Arn7f604=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7Zk2E431Sj3CV8r3lecKGB7YvLW0T89gnHZybqaPQJdB
 itqOqd2lLIwiHExyIopsqgsrOAT9fjgGTlNhAtmDisTyBAGLk4BmIhNNSPDskDR71/ZRSZbXLj4
 5V3PPNsN06U1JXhYm7NXnp2wxvL5BIbfrGu+v6xZfS337MoL7cu3FC99/Nzjy/H9aWnOeUrbFP7
 eZwEA
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_132521_256464_B75231AF 
X-CRM114-Status: GOOD (  11.60  )
X-Spam-Score: -0.9 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 32 bit ARM, memory that ends at 4 GiB makes end addresses
    computed as start + size wrap to 0. barebox v2026.11.0 doesn't boot on such
    a board, like the STM32MP1 with 1 GiB at 0xc0000000. On stm32mp [...] 
 
 Content analysis details:   (-0.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 03C4B200F45
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2001:8b0:10b:1:d65d:64ff:fe57:4e05:received];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	FORGED_SENDER(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCPT_COUNT_THREE(0.00)[4];
	DKIM_MIXED(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: okstcuxajqjob54r16pgxi5xjgcchdid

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

With that fixed (patch 1), barebox hangs in mmu_init(): remapping the
guard page in the last section of the address space, the walk of
flush_cacheable_pages() wraps around and never ends (patch 2).

Patch 3 is Stephano's fix for the end of the ranges
flush_cacheable_pages() flushes, which reached one address into the
next block, rebased onto the 64 bit walk.

Patch 4 adds a QEMU virt target with 3 GiB from 0x40000000, which ends
at 4 GiB. v2026.11.0 doesn't reach the prompt there, with this series
the tests pass as with 1 GiB.

Also tested on the phyCORE-STM32MP1-3.

Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
Changes in v2:
- flush_cacheable_pages(): compute the walk in 64 bit instead of
  reworking it (Ahmad)
- new patch 3: Stephano's fix of the off-by-one, rebased onto the
  64 bit walk
- the QEMU virt target comes last now, after the fixes
- patch 2: the hang is the walk that never ends, not a flush through
  the zero page (Ahmad)
- Link to v1: https://lore.barebox.org/20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de

---
Steffen Trumtrar (3):
      pbl: mmu: accept memory that ends at 4 GiB
      ARM: mmu: don't wrap around in flush_cacheable_pages()
      test: arm: add a QEMU virt target with memory up to 4 GiB

Stephano Cetola (1):
      ARM: mmu: fix flush_cacheable_pages off-by-one touching guard page

 arch/arm/cpu/flush_cacheable_pages.h     | 22 ++++++++++++++--------
 pbl/mmu.c                                |  4 ++--
 test/arm/virt-3g@multi_v7_defconfig.yaml | 25 +++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 10 deletions(-)
---
base-commit: fada7766edf96c47eabf554373b055d77b2188ed
change-id: 20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-19ee93f00316

Best regards,
--  
Steffen Trumtrar <s.trumtrar@pengutronix.de>



