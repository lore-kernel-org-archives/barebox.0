Delivery-date: Wed, 09 Dec 2026 14:26:34 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHgo-000B40-1O
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:26:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E12DF200F45
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:26:33 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qQzlZhIL;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=E++UnYKQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=fANTQgwS;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822794;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=C+G3VqJP+Mbk36bAm2cBeI0bb5zyPQ4BIbhS4qlmJbU=;
	b=Vqw32lZiI5cByTw0j8qgIEpIpKHkXqJwISsn34D3bUfRhDj6dK4iGaah7GPYS9HFNbc1NE
	STPfdNwtr9NCeV8IeoDAqniUATOF3Kuw2Ly86QsEhyOSjBvdCALh2f4zEsE3W6tWiLSqJM
	b4wKJerBP2TMkKvZZN5Kl9EeneWXPhrmr5Qepw79FUZfXb523VrW+8Bem5XpuEsBYxzq29
	03S0vlemR35MmjTtz7Rz7YDTjejlM+sYx8ZK0cYanJzPyJkSAk3IGvI5BZVx2jPh38uCEv
	Fc4zlTd6gV8kwXjrVhslGmdCCXBwMQbMU8PfDINCI3m1yCXyW3lqECBv4hpO7w==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qQzlZhIL;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=E++UnYKQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=fANTQgwS;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796822794; a=rsa-sha256;
	cv=pass;
	b=I9Nqg3hfr7R6wiAkYDLHO4sivaPcASQyYCBBsZk/F4pkiBvFxs8jWFuWWjxLwigiZY4iJE
	VsgT0exQy+XXzTQNBCjBjQTlWZRiA/9ayE/KK5k0s4+bS5WTXWrDkeIjwV8Y0XhVDOKpBg
	yxbiS8deHPdjKXUrRmZXmgApb0+E445bKAxPLwYVGwGbA6DScTmF2KAUJGz8zayd7f5Tv6
	VdmmhqK7ohdg0HdQBWJGFMnSVxc0NetRgq7hHGSYSfmhyQ9TRe60gn9wLF3rjONaYD+RcC
	YEL10h+aGzMRyeG4dHdI6iX7Ciko6JHaL31bFzFu6Yw1MDllB4l3fLqStLXL0Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C+G3VqJP+Mbk36bAm2cBeI0bb5zyPQ4BIbhS4qlmJbU=; b=qQzlZhILmMN2Pk
	btrMCbN8HRcZ8HCifjxTKYZWInYyX2eUkk8kN0uwMJLrirFWvETgiXcT0N+IA17Ta7HTZSECEVNZb
	fZGxuU/Ke/BQZCVgfvIfeGqH89Zma4lmxym2JjkYonE2It2Jobxp3n5UZbsPcCl0xcmiG1C2iRaub
	BYFtLALjsb2nmEhqLXPKLxQIk5m5vRH0Rm1ML2ZlsHy4niyBDbWLUxdluFKEXaGpjbq65sFFewWWF
	oD3Jbx+U13F48qZKST18ZHnXFdoyKC3ympHNQOhwnX1ulXNnSzflS1I9L+g8q1nWYlrSM+kwBv/nf
	FK9UnaYXCqlgKnLw+tlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfj-0000000C6yS-0H8G;
	Wed, 09 Dec 2026 13:25:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfg-0000000C6xB-3Fxq
	for barebox@bombadil.infradead.org;
	Wed, 09 Dec 2026 13:25:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=C+G3VqJP+Mbk36bAm2cBeI0bb5zyPQ4BIbhS4qlmJbU=; b=E++UnYKQAr+fS+6zob6e/zAlM2
	H3IzlLbZAQ0BEvrh3qh8XXVcTztb6pjx3xA2/wVsZj94qQqvPNEunMP15lmJ2plqJrkhYjVz5o80Y
	CqYB11FHu32deu5oikIvH3WO/WmIgIEHxJ7zPsb+8HaMqOMOruTafcpB7GtvT6lKcrB7IPPa4ioeY
	FgMNZbcusz3+FllLhkQVVPp/AjhM3hk4zWQChSE9hgAnPt1Sht/y/u6M/S3TKPdHrSOci2sQy47Bp
	+42mWZ/pMeOx55VHUG+udQ4lFqAS4hQx9feKpk7ImkWvYJuMSp+Pv04nzr+psbEfY+EEYBFXoZhzQ
	n16SOSZw==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfd-00000000irZ-0MT9
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:23 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D6588205B83;
	Wed, 09 Dec 2026 14:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C+G3VqJP+Mbk36bAm2cBeI0bb5zyPQ4BIbhS4qlmJbU=;
	b=fANTQgwSHuwidshQXtp0BEQLNbIX2IBL4DN3syiJa3xYfSoafKKNb9SHguV3m85LzdEB3L
	R15m7USjZPBWViD2FkpaLxS/4UFf9u6xMkmwCgVO9eVID7z1BSWXQtbmLI18H3lCI14Ji1
	6mPOJ6ivdCFMcwKR+UNayDck07sbQ4Z0mA6IpjAUW0L5dVRok9OO0yMZEwAevq8NJ6ZNIN
	bauVFedHuqEfg83pA999s70BVJJG5cxt4kKh+pFqtq4r4E/JbuMMW9P3imAPUZRhGZ9D0O
	SZ5R3oGGNjdArhJb8SFz0HcLFqT/eXJpnuwzlsCAWzPpXVO0KPT8ODvgjWqLUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C+G3VqJP+Mbk36bAm2cBeI0bb5zyPQ4BIbhS4qlmJbU=;
	b=W1v1iUvNMmc4KJ8SNaYMPAkDL23FNJoRCOOP385e+5jQA49e5AUTvBVlVZ00QP1dKkQDsh
	RdMg2EjA+POuLEcLOiRPaePZm5l+ILEaqZBIddelDum7ZgEHRP6N5RkjHkMgI+7Mk6A1e8
	/lS9WEmaSoUCQRcfN6wVm/6oC8GfVutmlDsfiOWIswwzgsKXtF7jhZe858D+XWpEZmruYT
	/W3Qct4pT6s0cc+/nK4sDliuR05vpcuzaEihRZhNi+gtmjmaByXLYvTWDROgw3sxzhnZiA
	hyjmxbrUBGtLNo0FeA68GY5LIhmFPEYCOww5nxwEdV963LayQY+2XRaKxbVEhA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796822717; a=rsa-sha256;
	cv=none;
	b=LK63CyudBu/sosFJVKh5lCY5iBJuuCkzdXMbJqGn6CL+bWiBt0auCNPyu8FlwxSXm2dYT4
	632hW5ff8TO1nchEyBeVQXbNXmPX9EcRvcFzKtzKRdSIE8ePVuHLfvTxHbaCK9dmaCGOsH
	VhvMf7fQual1i7PCBwoHtlSjspqwH3B9N60JxASRDyVHV990Uazp8uqFYK0A04lDl11kkO
	xZNaDFfx1PYmx85KGGyZX7v1ddzBShbEeZQB8XI6N7ntHDC9kQ+5dHuJof4IQ2oz4W8sLU
	7ocITHwj78qy2M9K+IQgNhvffvCHQ7FbOI8aeuFTF1Ha+0KRe3eun6+7Jeqg3g==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Wed, 09 Dec 2026 14:25:13 +0100
Subject: [PATCH v2 3/4] ARM: mmu: fix flush_cacheable_pages off-by-one
 touching guard page
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-3-db0cbf7b8bf4@pengutronix.de>
References: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
In-Reply-To: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Stephano Cetola <stephano@cetola.net>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3353;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=RtF09LwcXsUasTDCeRl/xjvVsfjdhdocbzdVSvuDOJw=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7Zk2B6XrcU9S/buW/wj6Cyjc930HQk3jrw5fWDd//2t0
 WdXmtyV6ShlYRDjYpAVU2RRWVjBJ+rxwTNymggXzBxWJpAhDFycAjCR/w8Y/kqpf4nMW8gwqf7+
 vfe7P86x63lm1uprKzA77Vpa4nJO3kCGv+KOAh+78zQ5NkY4hVivOn0kb0PJQvc0t5cCWq681+R
 Y+AE=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_132521_228249_80006756 
X-CRM114-Status: GOOD (  15.83  )
X-Spam-Score: -0.9 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  From: Stephano Cetola <stephano@cetola.net> flush_cacheable_pages()
    accumulates contiguous cacheable page ranges and tracks flush_end as the
   exclusive end of each range: the address of the first page BEYOND the last
    cacheable block, which equal [...] 
 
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
X-Rspamd-Queue-Id: E12DF200F45
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2001:8b0:10b:1:d65d:64ff:fe57:4e05:received,2607:7c80:54:3::133:from];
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
	RCPT_COUNT_THREE(0.00)[3];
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
X-Stat-Signature: cgjzkftgr7k9nxg4q7hcp7ri1u3rt5df

From: Stephano Cetola <stephano@cetola.net>

flush_cacheable_pages() accumulates contiguous cacheable page ranges and
tracks flush_end as the exclusive end of each range: the address of the
first page BEYOND the last cacheable block, which equals the start
address of the next block. The flush_end == addr extension test relies
on this invariant holding everywhere flush_end is assigned.

Two places break the invariant.

First: when a non-cacheable page (e.g. the stack guard page) creates a
gap in the middle of a flush region followed by more cacheable pages,
dma_flush_range_end(flush_start, flush_end) is called just before
starting a new range.

Second: flush_end is clamped against region_end via
min(flush_end + block_size, region_end), in both the range-extension
branch and right after starting a new range. region_end is computed as
PAGE_ALIGN(region_start + size) - 1, an inclusive last-address value.

Fix both by keeping flush_end consistently exclusive: make region_end
exclusive as well, which the 64 bit walk allows without wrapping at the
end of a 32 bit address space, and subtract 1 to convert to the
inclusive end dma_flush_range_end expects at both call sites.

Observed on RK3588S (Radxa CM5) during boot-from NVMe bring-up.

Fixes: 04bfef82e33e ("ARM: mmu64: fix benign off-by-one in flush_cacheable_pages")
Signed-off-by: Stephano Cetola <stephano@cetola.net>
Link: https://lore.kernel.org/barebox/20260822-send-mmu-flush-guard-v1-1-0a8c8f664b08@cetola.net/
[str: rebased onto the 64 bit walk, made region_end exclusive]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/cpu/flush_cacheable_pages.h | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/arm/cpu/flush_cacheable_pages.h b/arch/arm/cpu/flush_cacheable_pages.h
index 6534bef316..4053241c12 100644
--- a/arch/arm/cpu/flush_cacheable_pages.h
+++ b/arch/arm/cpu/flush_cacheable_pages.h
@@ -25,7 +25,9 @@ static void flush_cacheable_pages(void *start, size_t size)
 {
 	/*
 	 * 64 bit, so that stepping beyond the last block of a 32 bit
-	 * address space doesn't wrap
+	 * address space doesn't wrap. The ends are exclusive, the first
+	 * address behind a range, which fits for a region at the end of
+	 * a 32 bit address space as well.
 	 */
 	u64 flush_start = ~0ULL, flush_end = ~0ULL;
 	u64 region_start, region_end;
@@ -36,7 +38,7 @@ static void flush_cacheable_pages(void *start, size_t size)
 		return;
 
 	region_start = PAGE_ALIGN_DOWN((ulong)start);
-	region_end = PAGE_ALIGN(region_start + size) - 1;
+	region_end = PAGE_ALIGN(region_start + size);
 
 	ttb = get_ttb();
 
@@ -71,7 +73,7 @@ static void flush_cacheable_pages(void *start, size_t size)
 		 * If we recorded any area before, let's flush it now
 		 */
 		if (flush_start != ~0ULL)
-			dma_flush_range_end(flush_start, flush_end);
+			dma_flush_range_end(flush_start, flush_end - 1);
 
 		/* and start the new contiguous flush area with this page */
 		flush_start = addr;
@@ -80,5 +82,5 @@ static void flush_cacheable_pages(void *start, size_t size)
 
 	/* The previous loop won't flush the last cached range, so do it here */
 	if (flush_start != ~0ULL)
-		dma_flush_range_end(flush_start, flush_end);
+		dma_flush_range_end(flush_start, flush_end - 1);
 }

-- 
2.56.0



