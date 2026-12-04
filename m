Delivery-date: Fri, 04 Dec 2026 07:57:32 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNEa-0068cV-1q
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:57:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 64205201E6E
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:57:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=d+I6apAN;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=WNBknijI;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367452;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=iPYky+iPCn90fpmrCQrpDvU3q6PqCknm+fpWKsTwlSc=;
	b=Kr1+oHZklG4BCp9bCriAC7Ejh/CgIggp7qvrRb356gCjb7xauKKsyr9KqUZV3+dudHwMlH
	IOD9F0TdsgZtIq9KBditqJ7zwVOme3R3kKdsEAbZ7nG2kr46QQyk8C0CWLlaLUt7Gl+cH5
	/yiYLQRFDZjDbQxm6x+EwrloUHEaSi58rfTXJRi6eGpVg+18DttHnNWj1LfYickl/JL+So
	/BGYFEsFlsxbOqnJiZjtcTelBzgbkgSZg4XCwlcdw13a9DyC9sPMKFVCkNgU8+zb6tfgci
	BV1a4Ab+2I6JFYu1gEICpg9YwXVpDf/ENtDTGikPCjcAJzEAbTMgVbZ5BMB9Cw==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367452; a=rsa-sha256;
	cv=pass;
	b=bVBba8TmC07oYgsZmK3cbDHXzxvNaWQxkP7H1M26gLItuhFGgxRcHbIpwOB4KdivfA8Yyn
	6RIERmJHPaklCcRYY4JvhmmNUSw3s3EQJ875ZxtFBuOv45XoLafGDdcEdtTcgLvOVT5Ge1
	RWMM/kQU3erjGnkCmamweIo4JPvJ6ykk17T8ICutF1QQpeyrxQM7NIvhny5ejsqZICQlZy
	xCk7/MAZlCdkUrZ55S+gP5JjvbfPypiEy0CO4CVvTrmSwA78jALZjNx3ptj9wyhCy+PZlD
	xs9mwj/s0F7mQuuItmEIRTBGLBNp32s+h6wi2kHnNbNlKzGwfYH/E8Act9euWw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=d+I6apAN;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=WNBknijI;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iPYky+iPCn90fpmrCQrpDvU3q6PqCknm+fpWKsTwlSc=; b=d+I6apANhrcJf+
	XYR347molgrOQ2ygc3CcGHXbGHQfxEe41eq6PX2B+tG6M3NExZRKR0bg96uXubdYF71N3KsvY55cT
	lz2Hvt3sCHe8M3wWK1IytVGvfy9TPxdtkinB5WMd396PzNg1v6LPI1A+CBw2CI6zKk8gDSYo3iQrt
	or2gDx3JI8zo84WkBCBqPnQ8b5crDFIYOw6GB733Lop7JQPYbwsHW92tVXe+1mgkvsUEOUj44D8X8
	8KYy6lzUdCqf1n+PAOm8MKUMa/oUfIjY6yEAAJz2LMga+lKQN0JnM4DQo3+n2rXwd8xMyUCAGtJ+D
	f2eqWKXuMth2M+JMQhTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZND5-0000000GrCh-1NA7;
	Fri, 04 Dec 2026 06:55:59 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNCo-0000000GrAK-3h6e
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:55:58 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 19BBB201A3F;
	Fri, 04 Dec 2026 07:55:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iPYky+iPCn90fpmrCQrpDvU3q6PqCknm+fpWKsTwlSc=;
	b=WNBknijI91//UKZm/IVvmfAVDWdBC3PU9tmZPwb0f3jHGVNlr0oqnXl1+nyP5JhAsSSMFS
	eBPBOzAj+oi01t7Da7b1yjHEfWIqZTQPNXrqB//Dp+23/87SYU7NdUtRFqgImXZaM3fkK7
	fojlQzzP+K3JjSEXWVH1tn2148eas7SVC1jkNbGswaqdlKrRxEml00/yi5UaEeVeurThKg
	epk8N7QmelLppSzAKBbci7AvkcnkbeedJq+1iouAFAREca54cxIPm3muLrvRxQzjx3MGav
	z0L9caDURJ2wRMj4S3+zqxULoIfK/ERoz1w2deakjHcNKVvPQxvmCMENzQndiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iPYky+iPCn90fpmrCQrpDvU3q6PqCknm+fpWKsTwlSc=;
	b=XiX/N2n/OLV9bL0S1L5CHP52H4PQOIu3XmTgN1Y6nBqpNLIfiKOX/NHPsbmDIPMt2+m886
	svBkaveIUYrsyzOQyXBfORCrtWtQJ+uvJ4odD2SjbDcnJdpfKTi49Ngf2kfQOupkT/npku
	V7McQDDTbEF/6izkSSLBXZqRf2O+SH0LlET+b00Co0Kfg4yRrJYh8CtWMx/2KekRUVMTMU
	N/kSa9OAt+2kkmFluKVlnXJ689gJ6QcQCBiSAyBlaMHuDnGMSV9i9MtuoccXPjWDxFcWA0
	UOjf1QMrfZDhoPdTKXs15XK2NhI9Qd+4WQs6l1B6yxdZA0brYlpyv9UHPdKg1Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367341; a=rsa-sha256;
	cv=none;
	b=PLtvYnrSZwcSpNrdGpjqKqr/X8iiHCzOI39G6eDcGERSQuP3R9KaUnYRcXPzKQxseB0HjO
	2emK+DKCa7dTWBWCxiLJuFaXEfcnxCcecjOoM47i+tx5IMw88DIDTTpANbo3e4U66MNa8S
	GReh5C598Vbn/mGkz9F2I0jr+jBvtW8oX8FVHgb0Cep7b5oIDoef7f9HL5i+oEDLS4eH2C
	RVlK+tbDBQfOIS0xUyltpIFnIle8My0KyI3agLf/rnwzgEiSUuSfl4JU28l27QHKFF3Tax
	l6gYCxexak+KStpF+SnyLJNwMWVw/Oo54NVb07hgzANK/GlnMVOcOJmt5hbawA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 09ADDFF86F;
	Fri, 04 Dec 2026 07:55:41 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261201114019.983860-1-eagle.alexander923@gmail.com>
References: <20261201114019.983860-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH] phy: rockchip: inno-dsidphy needs COMMON_CLK
Message-Id: <179636734103.1233736.9106136870904120760.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:55:41 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225543_978955_AF89B402 
X-CRM114-Status: UNSURE (   6.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 14:40:19 +0300, Alexander Shiyan wrote:
    > The driver embeds struct clk_hw in its private data and pulls in the clock
    > provider API through <linux/clk-provider.h>: > > drivers/phy [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 64205201E6E
X-Rspamd-Server: mx1
X-Stat-Signature: d6u9i4ag7ayacaat64to9ij468hwm9i7


On Tue, 01 Dec 2026 14:40:19 +0300, Alexander Shiyan wrote:
> The driver embeds struct clk_hw in its private data and pulls in the clock
> provider API through <linux/clk-provider.h>:
> 
>   drivers/phy/rockchip/phy-rockchip-inno-dsidphy.c:218:31: error:
>   field 'hw' has incomplete type
> 
> The header only declares struct clk_hw under CONFIG_COMMON_CLK, which the
> Kconfig entry does not select. Reproducible with ARCH=x86_64 randconfig +
> CONFIG_PHY_ROCKCHIP_INNO_DSIDPHY=y, where COMMON_CLK stays off.
> 
> [...]

Applied, thanks!

[1/1] phy: rockchip: inno-dsidphy needs COMMON_CLK
      https://git.pengutronix.de/cgit/barebox/commit/?id=d4bec270db37 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



