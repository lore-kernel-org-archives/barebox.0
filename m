Delivery-date: Wed, 09 Dec 2026 14:26:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHgl-000B2z-2T
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:26:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4054E205BB9
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:26:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ErbMfFTB;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="IgKXr/Eg";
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
	bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=;
	b=Pubg4mYP4wzgtgKZBRGs7fQNaItEaGCmtToNa0ZIO3AbgNCAV5vMLKQyTFZmxEuhe/+OFW
	lXJThO+LoigVR66IKw62JsuVJItw+u0QT8+T6ldlCXiSNi7emj3+57qFUyKckdWvwMfY+7
	UrE18AubPLZNGL3qTHVlNln2FwqMRVUn/1WjYCekU4//uy1uFzbK4XJTwr/6hDRaalJqED
	j2KNguSlTSjafWvwfU7c0VfcpZsJmTaR3t/O7Ric9z8sskTvPdEAhOP7ysQvt2TiS2Blmd
	BJ+0ZuLjLUdYdbxyg09IDdN9mJhHK6GvGupjOoLFMjcMIkZrBkkNlzjAgw7Fsg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ErbMfFTB;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="IgKXr/Eg";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796822791; a=rsa-sha256;
	cv=pass;
	b=HhNAhQn6TKrLT8Yj796f9ZYfUEFmhoE7M5EYp7Eh1ZZ1wrMysc3OGxzdYevSFN5vnen4On
	/5hQWD7wwwntiXcmVxK2DE4KQCpB14aQ8kP23vAJhyphwiowZ5FLSwp8M+CbhAXpt7E8FR
	9enlf1uLhzBkFaLP1PJbsMacQg7T/DM27Gf99GbqVLZAZioj8HBxDMAvhmDDOVOxpw1dIx
	uorbuEZpDgbkOWibmCa+5JTU2QxrSnxdd76O8BrSDaYyAXr2ID47RUE0GM8jAQpTi3Ujvb
	B3JnVUZNzP1cuFznNcNsWw/smzDL7jg42zy/CqavxdaUE1bf8Rnd8aAqiFljlg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=; b=ErbMfFTBkPoC7u
	NM6S2QYorZELkfumpL7Ng4wRlkrQtgz87Gh2tJuzTkdljy1e4qlOdT5gDCHId0xeFuVpqiEH3PrQ/
	d1M5IseoFTQNhdcjwXRcWa/9F6Sa0bYaOR6jcjOYlnLR7aleoRrsNGCALL9TWFFJk+7CIGB0AbeIb
	Ma8osVpimWVss6tpqfy/hTEsFOiwJFQuuVcVtKy5NkCxhfqpqClt40wAd7nigMvmJpVisa8fDsXgq
	015wHBfkfITX/BjbWBFpvmLD9ye6pa2+Boyu6Zj8f33v1Dkmahda+k/5VFcA/HbmI0a1xMP/Cj2OY
	oGgAqGIb2uItHN8u87sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHff-0000000C6ws-39P3;
	Wed, 09 Dec 2026 13:25:23 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfb-0000000C6w1-3dwN
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:22 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 906E720025B;
	Wed, 09 Dec 2026 14:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=;
	b=IgKXr/EgnI4PyM/drmxFwXDvU/Vrk+fyix7QyGTWGq0RyQ8zos/t5nnfBpfxUZtKdN1fdR
	NIAc4gqQ0AbiFL0rCkH7mbzLHtJYDLfX9/OkVMMrvxNTm82JwsVEGHMdpnYkfwjq4iV2XG
	6H5CvOvIxXFyaXfBR5wCqMuKqYEFWl93SpCOfNT3qPxnSRIM7yaq+U6Qn1s7f1QugaOs23
	+tjjR5Ps2MRvqZDMnSjMJUbav5RBD4w3fpukmEnRmebemtSvAyliZ2JqBDBERDUKFdBQbW
	fUgkxZRUhHOSjeJIHztopojk5bjdP01r7+NJb/qDTg+T4FbLWp0nlnh3FfpFFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=248EtgQe1z+malw+XNMN83NzM4OKdzFnpExda+JWHRA=;
	b=GqqIeg2Skh0odkzkNR3Lw/13tS9glrLcEbIbgeisSv1s7MYqYHlVrLjx7FQLO8WkwHnhjm
	2RADgRFcSWqLtiYv3XyKiDxAY74ocvvufOOkGtshZDJwwgm+PfV7gGaRYNzmxXIMpsWKs/
	Iczq1xNgWRr//rnbqzui0bGs8NaBUVCLM3NxAW9dLnZQcHx5ZwfWARd8qtHZYPxUGC0Acx
	IDqZ/ETOvMMzRND3vP3NDfocBDJ6TosbV20GJ5+ASpLlGAU79RHHpFnyCTKfHKzKJSIQPi
	KwqUgwg2I5+li1XHFfkkShJY5E/r0nweoPuIxe4Y+xI4Y2N/lQn/oxSOvKhJEg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796822717; a=rsa-sha256;
	cv=none;
	b=F0v/YzsQvfDR7CmVpZ26TBdGUAf9ZVK6R5AohHhjKuY8K+ZeisUw6h0xN60swubtWaqKAd
	odVq2HrFmw1WIzJSDVfcjnOiw6r8RxtqXw/skcchbbXBWu9SzcO9JPkCECgBHOWfif96mA
	cdTHZD4+0lHSgGgyagxuT9sR4ifZipmdsRnEii/dmDl+SFxvi78DApvOCE3hz5c2o5K5AU
	SvNRjD20XjVN7AeIvxtOe6TblQz7DyZdecBzq+RNWJhwbs5/P8zOMf5u8bEhihVui5yyOp
	fsL56a0qoY+Te6yITE2GPzth0fznDniGJDXmlQXT0E4kfcLFaEgxjyxtPxiMxw==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Wed, 09 Dec 2026 14:25:11 +0100
Subject: [PATCH v2 1/4] pbl: mmu: accept memory that ends at 4 GiB
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-1-db0cbf7b8bf4@pengutronix.de>
References: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
In-Reply-To: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Stephano Cetola <stephano@cetola.net>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1379;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=/umb0fabb35OKYzBHInzKB8hSB5MNKT5Op5TYpZRbkM=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7Zk2B41toTn6TXRv57u2ZbDwvot3anOL/LZ5V0SE/lVj
 v9VFS3pKGVhEONikBVTZFFZWMEn6vHBM3KaCBfMHFYmkCEMXJwCMJGb+xj+iq+d/NpvC8unxPUN
 T8qfiOWUSN5/UP3hwa3NXPdN90+Sv8nIMOtvgZOoV+/Ffcos4c4anTpeL280f/F9yzB92UzdOIl
 0bgA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052520_896455_F03C3581 
X-CRM114-Status: UNSURE (   8.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  pbl_mmu_setup_from_elf() checks that every segment ends below
    membase + memsize. On 32 bit, memory that ends at 4 GiB, like the 1 GiB at
    0xc0000000 of the STM32MP1, makes that sum wrap to 0, so every [...] 
 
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
X-Rspamd-Queue-Id: 4054E205BB9
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: xzr3f6f6duou36rexte9rzr1w13tz781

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



