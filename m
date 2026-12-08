Delivery-date: Tue, 08 Dec 2026 21:40:41 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xb1zN-007muo-2k
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 21:40:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 51149201923
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 21:40:37 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X1Om7l4T;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=BaKuxSaP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762437;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=CK5ExeL4lXyFJ6C94APbd+Pam4E2X2u8ZKH+RJOCEGc=;
	b=H0+6Q+q2QmrwCqrW1dR1ilEdyyEKnK5YUtVO75j59Y/LU8WEX2vPPAUW+iwPAc8dLqTD+f
	Me2cnvOZIqKG1em5tBqMV7MMjM5se/zq+wVdtJqEM+tdtx5HQGuXMqJiwgi4Zp9KxZOv7q
	FwRmQNiKsGugeCS2AUQgCkfbJ11uRua2Dblf6jDauVCIOxwhxg6o7dbSv82Gh/97ELj/A3
	4DZMs5d84ORx0joE+k4tHuhjryCNg0xxYkiT45vkNaesCojNHTXtfdZXQ+TxpNuR5I9nGz
	G1+LKGL4vi+kkWcGbii+ZwJKaH9a3I4AEESy7L/aAnLX4q71dVm7cGuoQmPQqw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X1Om7l4T;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=BaKuxSaP;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796762437; a=rsa-sha256;
	cv=pass;
	b=BWtIjulIMyrMrtAVIei4p5hjKxSmdKLzb97Nk/oLoh9Fgbpgj4t8caJ7VxpchMZJUw28or
	RKyzDoHuzMs+baf885Dti4FIO3L5Qkph+GCQi976CGUueuKCFPuque2XrW43z57Xq9pSHY
	CqdeL4GEe8kpJsduOSphmzamxsfDxgv58MZIZq8M9fiPAiUvDhSv5E2XzR6IOIqOg5TCWZ
	JP4zis9JSb4kA1EN1iMfl0rpEQTQPTEClJn2S/ASaw7JFXIMk5j3eUFFBJFt0EButeugW/
	A1G7zBJFyymJXWB/JvPufvY5iVf/+we+NhLUWuXP2Jf2+Ukx+NknzRQlw/vRbA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CK5ExeL4lXyFJ6C94APbd+Pam4E2X2u8ZKH+RJOCEGc=; b=X1Om7l4T4G3yUA
	ayfuSIqGsY7I69/ZwMtE19hW0/fM2jJJi5D2/JjAUnIdbsGZilT369cKeW97oLxBa2LwavSeMEPXy
	FcOWZndNfBW8BQOBdKqbpFuneDVfzQPhrJM2Iswdl5J9QZRhAQiJglTJyWqR/mkdG9Fu8Uy5+VHQp
	eCyvu9/7YTcpwBhKQlqqHFGzG7Ib7Iz8KcvtwewrEZ+Ab6zWRRf2x9Nh7zNrYKm+2sOj4iTFdp0Ym
	zmpm5p8ECSwqlYPjUPK1XTXfuiIvznPR0dbXWsyIGg0O6p2kI0easNoZbqYJ7pj8ldP6AjFyvtkbU
	7g0bgZoQxBzG1p8+rIkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xo-0000000AHYC-30nw;
	Tue, 08 Dec 2026 20:39:04 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xl-0000000AHWS-2HkD
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 20:39:03 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BC4C4200207;
	Tue, 08 Dec 2026 21:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CK5ExeL4lXyFJ6C94APbd+Pam4E2X2u8ZKH+RJOCEGc=;
	b=BaKuxSaPwz3oJVNZABAktcdw9S1u2N9UH6evA6dbLPQOY0x7zfIX8fJ/ydwtN/uNv7vU6C
	OmmHhnH2sJLpj2GbuAw4hn6RkNcCXszpM36YQRXd2lZmZ+qPdlr63yIiPtI7JLm0X4HwrZ
	PXei67Si/wqNw8atyEibaCCY3o9O2Y27zoN4vNlgt1GB9VkFlVONEn36EWRwoVp/HmSSGW
	rKAEY9VVBYjhIXaPR113kEfknJyw4U5ALDsqdKFqJlGIZiYN7QH/rRyIVHii3xXuNb00GL
	6XS73J53k/EXvhlnMFRd5aCViONRLW9qusuMYP5bQE1APAVd8qiq0HbHtk4abw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CK5ExeL4lXyFJ6C94APbd+Pam4E2X2u8ZKH+RJOCEGc=;
	b=UHQP4KDZziyxs0GDU6RHGuXkFyhEKVxg0yN9yjbVzLXCE5Gg+DjB+A1Ba3pcqxP5OKRnkx
	lT+Tl9j2hcHmfGPDRtkiKChDWJPVWEw9K9gs7yd775wGFWDp1qhULkW1FfXLantvi2dzE0
	sX1r2He9ByTOn2z9bG1GH7CuaABv5cfNhxoEJBeSOsjuMFAsUESmczr64P0A3ce1pWQad/
	WzWfybSJj3k9ptTtouDX7HPEFWe/3Snj6wnT5g1DacdhsD8SU2TLNmfwqf/4VfTORbDhIu
	c0lZHnuIsSQtQoh/wSiHcWeK3oWmf92U0zXWwq5J4PnoaNFeNyc3Frxkr26onQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762335; a=rsa-sha256;
	cv=none;
	b=AAVK0PorFnHpWAe694la5b2Eog8JhTmv1xs+rUViy5uEget0vvTemCExFej/CLNJDB5to+
	oI0PlzvFZ0IYvMiBX35r7hhrazljhVbLICPn1Fjvkef4IjwmvyQv4cjXJTSFBayUk0f9yu
	dsFIE9z/VAvrmQNcq6hp1YTr9OZziG6sJwWgZ7jkouMhDZcrx9l+W3uaneIvjyHuz19xTG
	R6nAQCJDyL+SirGmNFLglQDAvAVyOqJgpI6cxyHiaFTsdheWQh32JVsvTCSYQNmoGVSBUU
	cdfmQZ04hHeDufoerVuF3I7JUelRe3MafWow5XfiqNjdjiDJ2aSP5AP9RsAwwQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Tue, 08 Dec 2026 21:38:21 +0100
Subject: [PATCH 3/3] ARM: mmu: don't wrap around in flush_cacheable_pages()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-3-8fbc2d1ccdac@pengutronix.de>
References: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
In-Reply-To: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3297;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=/EJ8YloJbsR15+X3Epft9HkvwrP7/WAQQ27kBhpnoy4=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZE1qVKjp0si9nTmWL8JhgqbJLJyQx7ZWHUZj0l2dTa7
 em+MJWOUhYGMS4GWTFFFpWFFXyiHh88I6eJcMHMYWUCGcLAxSkAE8m9z8jQWpH+wLY8PL5jW+M7
 64zcBjFzscWymntCNn5jYxXfv8uf4Z8d49FDHqcUtqmsYW99LOjoJT53zaqpawu2vubp601t0mc
 HAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_123901_747699_445D4254 
X-CRM114-Status: GOOD (  17.08  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  flush_cacheable_pages() walks a region by the blocks it is
    mapped with and steps on with addr += block_size, starting at an address
   that need not be aligned to the block. In the last section of the 32 [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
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
X-Stat-Signature: qut7e9wmidcczxigjnt1so4awa53wk8n
X-Rspamd-Queue-Id: 51149201923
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

flush_cacheable_pages() walks a region by the blocks it is mapped with
and steps on with addr += block_size, starting at an address that need
not be aligned to the block. In the last section of the 32 bit address
space, that wraps to a small address below the end of the region, and
the walk goes on through the whole address space, putting together
flush ranges that wrap around as well.

On the STM32MP1 with 1 GiB at 0xc0000000, the guard page is in that
section, mapped as a whole by mmu_init(). Remapping it as fault page
flushes from 0xfffd7000 to 0x000d7000, through the zero page that was
just made a fault page, and barebox hangs.

Step to the last address of each block and stop at the end of the
region, with inclusive ends throughout, which don't wrap.

Fixes: ec878a557bfe ("ARM: mmu32: flush only cacheable pages on remap")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/cpu/flush_cacheable_pages.h | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm/cpu/flush_cacheable_pages.h b/arch/arm/cpu/flush_cacheable_pages.h
index a5c54864d4..365cb07ff4 100644
--- a/arch/arm/cpu/flush_cacheable_pages.h
+++ b/arch/arm/cpu/flush_cacheable_pages.h
@@ -25,12 +25,15 @@ static void flush_cacheable_pages(void *start, size_t size)
 {
 	mmu_addr_t flush_start = ~0UL, flush_end = ~0UL;
 	mmu_addr_t region_start, region_end;
+	mmu_addr_t addr, last;
 	size_t block_size;
 	mmu_addr_t *ttb;
+	bool done = false;
 
 	if (!size)
 		return;
 
+	/* inclusive: a region at the end of the address space ends at ~0 */
 	region_start = PAGE_ALIGN_DOWN((ulong)start);
 	region_end = PAGE_ALIGN(region_start + size) - 1;
 
@@ -44,21 +47,30 @@ static void flush_cacheable_pages(void *start, size_t size)
 	 * windows being remapped being small, the overhead compared to
 	 * actually flushing the ranges isn't too significant.
 	 */
-	for (mmu_addr_t addr = region_start; addr < region_end; addr += block_size) {
+	for (addr = region_start; !done; addr = last + 1) {
 		unsigned level;
 		mmu_addr_t *pte = find_pte(ttb, addr, &level);
 
 		block_size = granule_size(level);
 
+		/*
+		 * The last address of the block addr is in, which need not
+		 * start at addr. Computed without the end of the block, which
+		 * is 0 for the last block of the address space.
+		 */
+		last = ALIGN_DOWN(addr, block_size) + (block_size - 1);
+		last = min(last, region_end);
+		done = last == region_end;
+
 		if (!pte || !pte_is_cacheable(*pte, level))
 			continue;
 
-		if (flush_end == addr) {
+		if (flush_start != ~0UL && flush_end + 1 == addr) {
 			/*
 			 * While it's safe to flush the whole block_size,
 			 * it's unnecessary time waste to go beyond region_end.
 			 */
-			flush_end = min(flush_end + block_size, region_end);
+			flush_end = last;
 			continue;
 		}
 
@@ -71,7 +83,7 @@ static void flush_cacheable_pages(void *start, size_t size)
 
 		/* and start the new contiguous flush area with this page */
 		flush_start = addr;
-		flush_end = min(flush_start + block_size, region_end);
+		flush_end = last;
 	}
 
 	/* The previous loop won't flush the last cached range, so do it here */

-- 
2.56.0



