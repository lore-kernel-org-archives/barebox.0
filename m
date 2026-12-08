Delivery-date: Tue, 08 Dec 2026 21:40:28 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xb1zA-007mto-1v
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 21:40:28 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0855B201AF4
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 21:40:24 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=R7J9QwZJ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="b3OJi/HO";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762424;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=;
	b=JsRbHqqzaovVmUctdZfATsIMSWYooPeflhWchFHRLXJ265+bIN1DHJ+oYCea7kWM3hRgqE
	q1tLJzulaPtCy5EubxngP+9YRAWRl35gwBMQ4xMFZosER8Mo/rie+dt9kVwsr1auiYM8Zp
	SR7wNePa52DhRE8k73iPdhelnH9c/DtWmnzr19gKPr3rk5wynQ8McG40S1CwimjzhhrYKR
	i0wYr00EPWf4NaUJbJ256g6zgRwhM51vXQnMLWBX4e4HFtggFa8x9IB8MmEuuuQTnpxQcS
	/0HP5SMfAf+vOSGnEl9YwSo0z80tQFZgWg/ZnRnHVQtkdEuR8ih40GkokEjBsA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=R7J9QwZJ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="b3OJi/HO";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796762424; a=rsa-sha256;
	cv=pass;
	b=JlaIAox9BZpw1YF3VL11NI3iZaLmFx9QtZrdr5LVhVPeWq37hRGtwigbDAxVcJfmXKd96U
	IPmvak9If6V1zq/gO9hVpFIkPMTtPvmB8hXi0TPgaQiNOAJ21VkGmG5QS41RyTzisCrGnW
	83hrC7Qg6/7PPIttm2nuAcRm7YuLqtlsuyUekT0YyLBF/pFUDneeBeHtDDfuKrMWi9UaYA
	WjxRMOdiWURcbo0HV1yQVvqYPfycEyJgKcc7a5Gov2x51dGeWMazH0fF32MnKLnNh562kW
	R9rgTWAhbkPR6fzC0nx45FLLBmgIvXdt0lSlAU8UpwdTcZZiZmw4U7zNDuLNXQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=; b=R7J9QwZJAxbUkh
	FjT/NMnW+F8APqrn3xQvm62E2C+78o0I2d+L0bm7mMFfR+1Yxt6039HOJ0kK3lgGYtHcy8AtSV/Uz
	4GSb+NnWcbG8FwrRkKAaTEOUwd2zzbUFnTHJpXGazWvQ3Db++flTkF5MvuDU32IdmrFWvM1GlXNeu
	XbX3OzIlMggGmERW/YtF2LiUSwLqFduM/agjt55Gu/44cnF6XAbCyWhacF+qTMr/Sxf+zxk3wkRAo
	t310zZqspjtTXogeRztKolek6DTPNwxdewxaj0aOvWWiqII4fC1CCQK5CQaqt+lkJLB/pZzeG8UMC
	CkPmoqvchPoj/f/dJgwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xk-0000000AHWW-2blp;
	Tue, 08 Dec 2026 20:39:00 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xh-0000000AHU3-2jCW
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 20:38:59 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 73B012021DB;
	Tue, 08 Dec 2026 21:38:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=;
	b=b3OJi/HOUNuH329OGzQ3jBAapx3LHuvtb0WFBYyCH7DAkvX2oFCXn0BvTR+5S6Fjaqf62l
	ADDzWbrRHgBtKPK3y54/yHEvVd1Dlc6qVcM3g+XMYpevsWZFcQH9jjy6Sqg0sWMenJ11iE
	2C9tyvqEy3HB1GwuCKl6kn9v9d8sJPSOF9gqlwM0I3r0tlsNPI/7DpL+gK1G1C3qUbwR+a
	LW71SvPQS+B3FSIqtEuGRqv9pqrIL9IhHn9i/BIJPnDkOlgA2P4Yq/WClTTKPUWtz1O25K
	TmEHoZhdAv6YFPqNgv9le1bXQwBgYZBS387tD7M9R8pLkYn4z5mLIHH+GLvgQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=;
	b=CM7qirbuoP3P+4uZBuF/sY23VO9icW4iXBMsoZbeC2E0vLJzZN6uhz/iLdx3/Bl85CCaqj
	V+c0rNQ+6fcGk/6NuDjL2Wid6PIAGEu8hBAeeZjdp32IZqw8M9k4BW2IVlT60PJTpBfLWa
	3U2XY52I6mgOQDvfPxzPmSQzzt3qJC/KNHC+1FWLQ+Hn0fZS2psw0l+G1yqWLNFUNCAr7Y
	s3dglp73qnLcPf7PT+PL+Zl9mDmpdA3obaUAOL9Eh0/eG5EzjK9TKIMeL67yJNynjjySCt
	NL3qoeHwJNQnxFWp5ivZrdzOFUCqM+em5M9lqqGK1I5o7MoejGmCYQu4x1s2pw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762331; a=rsa-sha256;
	cv=none;
	b=KvLPmk65iNxtSWtxdNI28gSeAPLgE9aqb/STJ+uzXhf8YuLO/+n7TAKq4+Dpq87EilsuzK
	/CNiSMKy2In5L5XMW64fM0c6I2L+JFeeeRnUDfvYgrJodOIUEIOK5LHr1oava5XPDyOGDC
	5QD6s1dJcmWyRYunQ+Ewy2DzFWtMOlUK3eIv4tz6yqjWPJhwF8epRoXvU42VH7wOhnFUGc
	k+WJFu99svbnJpSggrox0JteNcm3yAgOrF68uSQy6OtfNsq0CnvvsVW/cvqgiN9mfQsC12
	s+bBSeLvBHiJ55GH9+BsFMPGXG1uR+HkgsUf4d/4DHqhrTaofc2Nde1egCi1ZQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Tue, 08 Dec 2026 21:38:20 +0100
Subject: [PATCH 2/3] pbl: mmu: accept memory that ends at 4 GiB
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-2-8fbc2d1ccdac@pengutronix.de>
References: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
In-Reply-To: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1379;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=/umb0fabb35OKYzBHInzKB8hSB5MNKT5Op5TYpZRbkM=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZE1qWrlW9+SKUeSlgy23399pyrRx7fULB92Hu8qD+v2
 zFwQV5gRykLgxgXg6yYIovKwgo+UY8PnpHTRLhg5rAygQxh4OIUgIlov2NkOFHgJB1bXdy6Xqq3
 4ED+3jMZd++Uc006NNlu55oPJjXrTzD8M9fM+Z7Vrle5xaN42iLxefeYKxbqlGo+3pm3o2Ifj9l
 WLgA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_123858_018421_353CBB39 
X-CRM114-Status: UNSURE (   8.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  pbl_mmu_setup_from_elf() checks that every segment ends below
    membase + memsize. On 32 bit, memory that ends at 4 GiB, like the 1 GiB at
    0xc0000000 of the STM32MP1, makes that sum wrap to 0, so every [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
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
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Stat-Signature: 7bbddmpzg35uxwwpek5sg4katu9khraz
X-Rspamd-Queue-Id: 0855B201AF4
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
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]

pbl_mmu_setup_from_elf() checks that every segment ends below
membase + memsize. On 32 bit, memory that ends at 4 GiB, like the 1 GiB
at 0xc0000000 of the STM32MP1, makes that sum wrap to 0, so every
segment is outside memory bounds and barebox panics before it starts:

  pbl-mmu: Segment 0 outside memory bounds
  Failed to setup MMU from ELF: -22

Compute the ends in 64 bit, where they don't wrap.

Fixes: 6cb7fc2edbb6 ("ARM: PBL: setup MMU with proper permissions from ELF segments")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 pbl/mmu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pbl/mmu.c b/pbl/mmu.c
index 897221c53f..a4247318e1 100644
--- a/pbl/mmu.c
+++ b/pbl/mmu.c
@@ -72,12 +72,12 @@ int pbl_mmu_setup_from_elf(struct elf_image *elf, unsigned long membase,
 		 */
 		unsigned long addr = p_vaddr + elf->reloc_offset;
 		unsigned long size = p_memsz;
-		unsigned long segment_end = addr + size;
+		u64 segment_end = (u64)addr + size;
 
 		/* Validate segment is within available memory */
 		if (segment_end < addr || /* overflow check */
 		    addr < membase ||
-		    segment_end > membase + memsize) {
+		    segment_end > (u64)membase + memsize) {
 			pr_err("Segment %d outside memory bounds\n", i);
 			return -EINVAL;
 		}

-- 
2.56.0



