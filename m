Delivery-date: Mon, 14 Dec 2026 10:36:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd2UN-001qVd-2E
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 10:36:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 247D2201F1A
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 10:36:59 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=VbtC1UrF;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=N4HCRnea;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797241019;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=YKLjj8LnxdOeYc6aIZOKVf1lQ4+xwFiuDwpp1d8Qf24=;
	b=NzFFSJKMH/xD0cN8E+IqiQewC+3y0UIBvu3n6xtG+bHWZGgzfd0ctApCa2Gs9azbar+5zQ
	W/XOoeR/u3/hCzUyIRUMTR5yiy/MBX3peUYlrHX0ffZRGeYGbUtmP479SLHJU/upXfv5m+
	RyRll9pIWPKOO5oxktw+kD3NOYSH513guMnym1/bUASN3m09KiZR2GaCnlHDG45opfozpf
	kmoR8P6ZpeAfv5WHTJ/XUeeONpx+N7YbcidR6+kZR5esj0KYGDeA0V1jST7ERKqzh3U1Cv
	gR7rv3/wZTDAR0x0RBMDl6UpJluNAE0hJD99IdTE2+of1brlT5/I/WFitVRdSg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=VbtC1UrF;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=N4HCRnea;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797241019; a=rsa-sha256;
	cv=pass;
	b=OuefCChpOGowWGRjWYV8V/YV1aJ9dJe2IZZMLhnrVMF+7U6t0hUP6Xc7wCAjCaF1UeL0St
	PaEUVMN1XEEzjwsfDvovpqBbRz7JyjdmcTAOZHQbNNI+JJg1+UOyLIykXZ4jkxe4UwDvWr
	AmOU6ZvJZdRV/rtKUAeYUGMkNk2XUpQfntmDGT8wKwPerUV6zUyAa7ryLcriWDcOppUPOG
	Y2iCg6ujnI3mQeI5hyfimg0phyyZv7ONPNwEHd2tgVxzOY2QFZAYtE7KHEt129/cLL/sDH
	y1B2Kq8Ck2nBnQx1Ckew+r9dwpa3AL7Hlhspk1xhlNnte3QS7WyiOc9cy9atHg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YKLjj8LnxdOeYc6aIZOKVf1lQ4+xwFiuDwpp1d8Qf24=; b=VbtC1UrF4F/CfJ
	8kyAAF4UPTFcScyHeYEXnuOmvc2bvI/+zKHCgUkUp9Zyi6hqiUBnn4uZiSfBPQYZx7yWz/pF8/KkQ
	ke6d9AZHXl4p3Me0bSobuZOn+Ao1a20+GmE/6SEzL0CTn5kfBTonLiLhEiq9Gznt2nZvMA9TCw/T7
	2aBr4w6xcRMB6BcchOFf6R0E3BFI+fYLB324pjjLDHWaMKsfoiCzdIe60zKcHdEG2j5zyvpSSbYOt
	78mA0X+vkDBJ1eaD+skGKgLUAaajbK33Aq+nWBlSDmBs/Djt7mxIZjh0GKeaEGig4SsRpwHXX6pGQ
	BMW3xQlkxAACnvMeKhyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2TD-00000006wHl-1ulC;
	Mon, 14 Dec 2026 09:35:47 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2TA-00000006wGn-0hJq
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 09:35:46 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5CC152007E0;
	Mon, 14 Dec 2026 10:35:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797240942;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YKLjj8LnxdOeYc6aIZOKVf1lQ4+xwFiuDwpp1d8Qf24=;
	b=N4HCRnea2KM6JPB4KOUJ2CknJB/rDvzBeZo44nH28kTULX/ILwbvPqgs41m5smpjJQVAHP
	EDcsVwNx82oAukyr5PN0HMcK98cD71MHonI6IB3tulDfDUdWKuswQro+24qIURB/d2glPe
	9hDW0uf9apuzvH2CsU0gGUJd6yHrwEvDORSzUbUJjFljsbTU/iGnrDQQU392IS6WKfP8bD
	sS4op0xFuS8ix3Qv9Q1DMlqqpo64z+R8zUpTM/8C/w4OGNefBBWNEENNHPUFRT4bbwJ2jY
	x87YL7h0A2DO4xscvf4hdLYPDOD8WGfyAhSAcyzbtkDBwlstmEjXed2aK2W7TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797240942;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YKLjj8LnxdOeYc6aIZOKVf1lQ4+xwFiuDwpp1d8Qf24=;
	b=I60OGFno31azuMrpUm9Dw1UWzdx77t5M4RJ8cJN0tR2aiVNfeXBzf881jwSNU2GTQxZadl
	erHi6w5nj8DyDAAkUrJuxGnxeVXYatlJ/4BZV27HJw7pwTtWKhRDQZV1noo+0sJRiLmelN
	+dIz2bhhqI1JMhH41TCdBdAOr2XvYcnzzgqEVI0PGGB9Co+FMlHSjGXnJwpus5XkSyoCtP
	d7nRh+EPCaxf5HrlGb38iRSJ0crNEwE4TVmj4gMxZjKOn2sL52dCjuMPmu7MIv6umchNdS
	j+I6LZPws5kPBvhA2Uog7lUk95+4RcSfmEMsDAU5ztZqAcOnAIg/uPZ69SYSaA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797240942; a=rsa-sha256;
	cv=none;
	b=WTumKbc7hKEehlMcFcKdSWYUPfHvjj3IlZtM1U2mTuOIVDUhAG78Bt8YWrp354buxFlf+C
	TxUWjRZv+Qw/JzseHWLRgrzkYmBK8sSyFOuR36pQ45ckBdtSNSs4NOa7YNOPR/f9XQhAbt
	yhgpmohc+BaXJDNYXm1jhyEDbhakIx3/c3tLaV0nctIPvV1K6Yre6U84aowUpbvTZtJnV3
	GmFcH3GRQ/jS6TlSyysbKKnwqvF2FSJXDJ7PkD5lqnmsEJmk1RfcxHjrLx95WozZ1IvE+r
	sUKvZASNkH98SvCSgwU9fpKzRIxztSxr8s1TafGf887e9KZgRfok2Fr4vQYPIQ==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 51385FF87C;
	Mon, 14 Dec 2026 10:35:42 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Stephano Cetola <stephano@cetola.net>, 
 Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
References: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
Subject: Re: [PATCH v2 0/4] ARM: fix booting with memory that ends at 4 GiB
Message-Id: <179724094231.733364.13482777816479633572.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 10:35:42 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_013544_355326_B235FFA2 
X-CRM114-Status: UNSURE (   7.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 09 Dec 2026 14:25:10 +0100, Steffen Trumtrar wrote:
    > On 32 bit ARM, memory that ends at 4 GiB makes end addresses computed >
    as start + size wrap to 0. barebox v2026.11.0 doesn't boot on suc [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: 247D2201F1A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: kqnmz658pj63qya3er8yk4kpw5cexck7


On Wed, 09 Dec 2026 14:25:10 +0100, Steffen Trumtrar wrote:
> On 32 bit ARM, memory that ends at 4 GiB makes end addresses computed
> as start + size wrap to 0. barebox v2026.11.0 doesn't boot on such a
> board, like the STM32MP1 with 1 GiB at 0xc0000000. On stm32mp1 this
> looks like:
> 
>   uncompress.c: memory at 0xc0000000, size 0x40000000
>   endmem                = 0x00000000
>   arm_mem_scratch       = 0xffff8000+0x00008000
>   arm_mem_stack         = 0xfffd8000+0x00020000
>   arm_mem_guard_page    = 0xfffd7000+0x00001000
>   arm_mem_ttb           = 0xfff80000+0x00040000
>   arm_mem_ramoops       = 0xffd80000+0x00200000
>   arm_mem_barebox_image = 0xffb00000+0x00500000
>   arm_mem_early_malloc  = 0xffae0000+0x00020000
>   membase               = 0xc0000000+0x40000000
> 
> [...]

Applied, thanks!

[1/4] pbl: mmu: accept memory that ends at 4 GiB
      https://git.pengutronix.de/cgit/barebox/commit/?id=ab3bcc3560a0 (link may not be stable)
[2/4] ARM: mmu: don't wrap around in flush_cacheable_pages()
      https://git.pengutronix.de/cgit/barebox/commit/?id=99a28d5e4a57 (link may not be stable)
[3/4] ARM: mmu: fix flush_cacheable_pages off-by-one touching guard page
      https://git.pengutronix.de/cgit/barebox/commit/?id=49938bddfcab (link may not be stable)
[4/4] test: arm: add a QEMU virt target with memory up to 4 GiB
      https://git.pengutronix.de/cgit/barebox/commit/?id=787b689e8ab8 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



