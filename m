Delivery-date: Wed, 09 Dec 2026 14:26:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHgl-000B30-2U
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:26:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 44962205BEC
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:26:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=AaLTMkkY;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=SMCOPAqH;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822791;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=7rlsAUrp5vNkpP7Q8DO0f6Q5zXs2BuBYZ6fuIZASTEA=;
	b=DHwboB0T+ggesGNebNhawp1ZH9FYLlizjlIqvy74Kis+5j1wkaig7Dys4rCZEppleLgPpe
	rwt22TrtFrG6qAvDsCLBcnVP8fpUjJPi+9zj9zH2XalyhXM4lDaH4azS9zFIY0F3sAJUxu
	HXCkp0/1ajt5kUtxbwIQ6JATYB9rD9qZ4GJc3KpZ9w08+adGpAXUoS+0Co/gskWKdJNwsV
	mPsHL6bi+mxnQViKQFraR9C8Cg+ciKrkVe56tE23+uk0eb9/fSxZAcTnorlxMbUN4eQCFC
	klPvbruSpFwNkByzgCovtTvzoRpHTuPH0MOfWwqOzavlOwHaNyPheme+yTuzng==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=AaLTMkkY;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=SMCOPAqH;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796822791; a=rsa-sha256;
	cv=pass;
	b=VxLl5+3VUTUWZ0ES3Sm/Iwa0phFouPDsnoahr47Y/LkbqiNWuIzqxp1CXE+VIdLT46W3SC
	ilGD6jhvegfhnY37oJ71LfxqcVkUcLDLSfP9V+SGNdySwe7eP4aXE7kA6QfVVWk3uxe4GD
	ZMSK26xLRrrcnFv4VC3hFjt1zRC58Z+DyZn2No1oY4JKRDsCdxI3k/+d0mBtaMFrdNH4Qg
	9nZ7j1ULlnVEQe8OqxUgaY70GfowGxdwT/SdInZmIJLLdC3TCgwhv6UW6QUeZORnffvRfj
	Rt+21/aVrpmM0KwALWjOvrb3xT0kv/zhjGHvg9sFgRq9i3P11I4BSkFqMpN1aw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7rlsAUrp5vNkpP7Q8DO0f6Q5zXs2BuBYZ6fuIZASTEA=; b=AaLTMkkYpX0362
	NrYLw2GPl4G/F7YhCj631fXCOWrE4skTWN8QMHg41y45gXx2wNq040pxXZuLZ3hLGLPDhcYJ+nUmI
	qqt548Pp53QVqD1GzcwI3B0C0rHU85UCXWRH28yeM0udrkZZkY0e03+i8HbeIUlXNrdbGRvP75IAP
	NwX9mf4+XiiIkkVt5L1Tt1ff9uYyjiyFGrWo5owQM+DaHTqcEYzdOoqX+3TGKulSHsuRaCL9MwNQZ
	G5Psw8vY7HqcH4T6QaP2HoHdkOESuTLjk21uHs4+sl2TrGR2nQVBhvB9QxoXTHKlfsHbY+7lTZafQ
	8g30oos9ola4WFV5spVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHff-0000000C6x4-3Y1G;
	Wed, 09 Dec 2026 13:25:23 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfb-0000000C6vz-3fnY
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:22 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B088E200F45;
	Wed, 09 Dec 2026 14:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7rlsAUrp5vNkpP7Q8DO0f6Q5zXs2BuBYZ6fuIZASTEA=;
	b=SMCOPAqHY7O1cJACIZGhm/SjYkbIMyxqz+wDiwRZ0qJh1Cm/06MD1AE5RqHZOXMZulWxbn
	hpkk64fSEVa8d/7VRyNiKFHYuAUSuhLqocwnZZ9sivcyE3vkrY5dqTpWzpVDOsJ2gL7F/i
	b9mV/DyhXmMF4MxB5pf7/tjIqO5Ld7cVx25W2gAidWE0RY9/rWBoukWMROm9DO+OThsWXb
	2gnqJQfO/tU6gfLCRbURdloVe00ZWkIQdEogRfUILuV/fSFUkhxUfVVjRV7lKIT0deZToA
	Xg0yWcJCrA+/rqlD6EH38WV9NOXzx1Xa4FTIZaLIDqRuHc2DjTLF2O+y/0d5hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7rlsAUrp5vNkpP7Q8DO0f6Q5zXs2BuBYZ6fuIZASTEA=;
	b=eKymOWFXi9lzLqjkj1W8QJ6aa9uguElPGbuauUqeWnSvWgxaWf4BQiUQnmtme2KOIVnNiL
	M5SrXWFI2lCjZQ2jq7TPrDkkwEe0dp4YyGZ28+hlTLajkXpT2s4MYUgd3nsh471b/I8NBh
	KydelHPoSxLumDCrbZwUDcNVeS5PMWQQUGFxNJOpJaDM8/jjWF/kgxDxVaY2uCBNX8lPYG
	9VlSnan/OWoMmmJoQtnf4C7bUgZvVXXTDGZyva6UJtHfEpXSUVMJoGCR+TYCalQcQ5qAQP
	sissyMPHp8BMvQ3dBojAJ/IkrdX08iPvg3JVGqB2Z9IAjS9vBpoauMPcSi8Q3w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796822717; a=rsa-sha256;
	cv=none;
	b=S7gF5+2fKb0jwmy6mivrtxvPhn4kYqW6lfRhYP+6gYCANJhPyT+Z4kW69VB8EnLukGsZJG
	Lma7Zb0+VrPD8GWcGUo1br3uWMRwjNLavkXPt6VuZ+/K6p6Y3MumLx9RUhVRC1e+J8yG4Y
	9sojuTWjgmaRyUesUE4ii6uh7xPeIju2/fDD/01SoM1+pVBNTm3vEIbOhAMQHDtGh+5Ww8
	QGgUa/E2P4t0qI6dbyJ3kRcwUyIEMl4S6IGue1qqDMcDeivSycbofx6lUYlNQ6vcM2tyKw
	iiZlZRocbV35YIHoFI675g+0Oni9L5xt6gc4+oucvx8ZCsJ7olrsbJfJMksV8A==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Wed, 09 Dec 2026 14:25:12 +0100
Subject: [PATCH v2 2/4] ARM: mmu: don't wrap around in
 flush_cacheable_pages()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-2-db0cbf7b8bf4@pengutronix.de>
References: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
In-Reply-To: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Stephano Cetola <stephano@cetola.net>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>, 
 Ahmad Fatoum <a.fatoum@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3065;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=5hTy+/CgszxWXa4ue+89D4nkZOiP3FBR4z5d3hQkx+0=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7Zk2J4NSs5VtSoTDebOid+ctpZZ8kzHEv3NCsxX/80pL
 hY9n/Ono5SFQYyLQVZMkUVlYQWfqMcHz8hpIlwwc1iZQIYwcHEKwESeCjAyzDu5bbeQB5/ZvQ+a
 Bn86kp3frooOEZlycPXu2RYluX6x+Qz/S+6Y6LTLTpiyeMO0mHXFUz2TzfY8MTc8uVZ4aULFAyV
 mHgA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052520_901520_5273685C 
X-CRM114-Status: GOOD (  14.19  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  flush_cacheable_pages() walks a region by the blocks it is
    mapped with and steps on with addr += block_size, starting at an address
   that need not be aligned to the block. In the last section of the 32 [...]
    
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Queue-Id: 44962205BEC
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCPT_COUNT_THREE(0.00)[4];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: d955mitedn1yt4ne88jh7ynu7diqgufe

flush_cacheable_pages() walks a region by the blocks it is mapped with
and steps on with addr += block_size, starting at an address that need
not be aligned to the block. In the last section of the 32 bit address
space, that wraps to a small address below the end of the region, so
the walk goes on through the whole address space and wraps to 0 again
each time it passes the last section: the loop never ends.

On the STM32MP1 with 1 GiB at 0xc0000000, the guard page is in that
section, mapped as a whole by mmu_init(). Remapping it as fault page,
the walk steps from 0xfffd7000 to 0x000d7000, and barebox hangs in
that loop.

Compute the addresses of the walk in 64 bit, where they don't wrap, as
the PBL now does for its check of the segments. The mix of inclusive
and exclusive ends in the walk, see the link, is a separate issue and
left as it is.

Fixes: ec878a557bfe ("ARM: mmu32: flush only cacheable pages on remap")
Link: https://lore.kernel.org/barebox/20260822-send-mmu-flush-guard-v1-1-0a8c8f664b08@cetola.net/
Suggested-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/cpu/flush_cacheable_pages.h | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/arm/cpu/flush_cacheable_pages.h b/arch/arm/cpu/flush_cacheable_pages.h
index a5c54864d4..6534bef316 100644
--- a/arch/arm/cpu/flush_cacheable_pages.h
+++ b/arch/arm/cpu/flush_cacheable_pages.h
@@ -23,8 +23,12 @@
  */
 static void flush_cacheable_pages(void *start, size_t size)
 {
-	mmu_addr_t flush_start = ~0UL, flush_end = ~0UL;
-	mmu_addr_t region_start, region_end;
+	/*
+	 * 64 bit, so that stepping beyond the last block of a 32 bit
+	 * address space doesn't wrap
+	 */
+	u64 flush_start = ~0ULL, flush_end = ~0ULL;
+	u64 region_start, region_end;
 	size_t block_size;
 	mmu_addr_t *ttb;
 
@@ -44,7 +48,7 @@ static void flush_cacheable_pages(void *start, size_t size)
 	 * windows being remapped being small, the overhead compared to
 	 * actually flushing the ranges isn't too significant.
 	 */
-	for (mmu_addr_t addr = region_start; addr < region_end; addr += block_size) {
+	for (u64 addr = region_start; addr < region_end; addr += block_size) {
 		unsigned level;
 		mmu_addr_t *pte = find_pte(ttb, addr, &level);
 
@@ -66,7 +70,7 @@ static void flush_cacheable_pages(void *start, size_t size)
 		 * We don't have a previous contiguous flush area to append to.
 		 * If we recorded any area before, let's flush it now
 		 */
-		if (flush_start != ~0UL)
+		if (flush_start != ~0ULL)
 			dma_flush_range_end(flush_start, flush_end);
 
 		/* and start the new contiguous flush area with this page */
@@ -75,6 +79,6 @@ static void flush_cacheable_pages(void *start, size_t size)
 	}
 
 	/* The previous loop won't flush the last cached range, so do it here */
-	if (flush_start != ~0UL)
+	if (flush_start != ~0ULL)
 		dma_flush_range_end(flush_start, flush_end);
 }

-- 
2.56.0



