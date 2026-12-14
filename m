Delivery-date: Mon, 14 Dec 2026 08:13:07 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0F9-001oZX-2O
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:13:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 8D39D200F8D
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:13:07 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=JpGrQZ8U;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="X/QM4sDf";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232387;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8rUEXpL+asP533puWPQeeSu59H4OdiNt5ZorQ7drvaE=;
	b=CZ37TV6RpcgxpfTzYPHbvk6COGWLVOUkQhmIyU5fIuFgWQUbAsQ3zu4Y2FXgPPVCN7PGYQ
	OvyoBQvqErIC1X+xyRyOSTo2bzDS4DCiOKZ5Lyqi53jthb6kxZRBGfo0QaThV3nZn7/l/c
	ZWmV7lUTOiZTTgmjwGb8VzUTWKiZZRVNsCGm+f89jyfDg7bubYwfLJLajsY4DL50zUcKwh
	zQ5fV5nd1GABidyTDzMUO2qn2DnJ0OfWhdnM9CiyJxhs1VXAdgUTbqQncHhlVlwZmL+Ro+
	Sn1v4Z7bFUrTmwKYK01//wEtn/vpYSscsKSCmVwpDDplNXvuGuzmgMLVp3IEyg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=JpGrQZ8U;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="X/QM4sDf";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797232387; a=rsa-sha256;
	cv=pass;
	b=WuS/BXSZLIqiVuLbXe5ipaQykHii+GV9UCkfae3AGM3MiX791OlrQT2iRp3etsZVba/uwG
	o9OAe4oRQhh6pC/LbjBCuKrUa0AJOborJoVDo+F7s+if8d2AYI+VJRqX26ezZmVqMW2j1V
	nJgl67d5Q99AbKggf3LYc0p6gFMxafstb5SxKDniV0MBf3Zrvd4kylB4ps+HqRfVa/1ySr
	hSrAFQ5Qiy16sv7hs7hZPK6ZDZv37RhOaOdN0S9I5jHk9J3DMoHo2sZuZrLWTLKd2O2lWb
	7rJigrf7Odsg33r8i9ZpMGU9VFr49wAnUKnU1TaiG2aKveQEX2eVru99XUtlgw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8rUEXpL+asP533puWPQeeSu59H4OdiNt5ZorQ7drvaE=; b=JpGrQZ8U+X10ur
	+WGrM4FMNy9b5Lm+Xvy0h+ybF1KP9ncSvb3pHkzbQY4HdwiIPkgVGg2f2rwF/rysqHnsVY4XoaVwk
	yqrrQ34ee0EwKERixbdpUFm3kS1VXnh5v2m7sMJP2z7T3g4KLjkdOWag1TPgyHsJ8qkoihYMe8wo0
	t3b3FyGpzN5jAo+vpW9em7KvqUfzpMU40HCDyMWkzPmgkv6sqEzsmhpZRWC/+h9rZXtdbudM8wvby
	jCVpTXdXGeVU+e6gLgBaqGEmKOJfq3dPL040w2r9aORlOOerCfx5zfqI2GFUgeBS6k3For9ibBM5V
	8IV04zsd7pecOX6yRxWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0EG-00000006P5d-455q;
	Mon, 14 Dec 2026 07:12:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0EA-00000006P56-3F0v
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:12:11 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 25A742002AF;
	Mon, 14 Dec 2026 08:12:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8rUEXpL+asP533puWPQeeSu59H4OdiNt5ZorQ7drvaE=;
	b=X/QM4sDfaMbtngeLmE8W5gq+LYPxo2Pnkd9RHDvlD5zYo/JRyFgcTNCiPa9bAMyWDe89tU
	NoYWUdC58N+37ZEKAvCd89PxDfRQPP9ay/b/gZUDbAygPig9ogfUbuKRBtHo2LeIY2A4nw
	J5wqSWcyBQuDr0eu0UBYnzTYDoKuUr+EKheZMdNRgWGgBNsPzPP3vcUR7D7jkjqeFb3WlN
	MVB0IzZGRGgk42m5z5e/aHk2+1BiRynU7TAThOfEMYRKsQZk+uJAiLf8WK++BfvOf2+0tr
	uaJxHjtcedw2wfffLABxtmDDeYPnLc00ilrqS4fD8+O1sQrPr3tkJHo2L8v0xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797232325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8rUEXpL+asP533puWPQeeSu59H4OdiNt5ZorQ7drvaE=;
	b=ERmhCi+3fFgOHMGPonG2P3l9XqqUcFrnJ/exOolwWmPzN1WdEUcuTlJANJJyKGBoNbMBfU
	Yx0AmhhlXm+nq43W9itVNWmKCHK/Hw6943qKtmxKGUMI0IrQ2qp3JL64GqYnwfhDNHDk79
	mGbVCvUNzEE3LHpYcpRs5i9bkTqVmUVJLESwKtrvyhpbIdLt/Aqd3QrjJThfMg5phcey75
	PBSiFEs+CID5LrA/moOfQwtUbLnAYnxIAOE9JWf8HkPedyKBvx3dkXXczkglslSMcxH4a/
	MGrm7OEt/Ea45k/EpfINVXcOTBm2maMRMS6nRYuIB+q7CVpgSMWeN72noBTHVg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797232325; a=rsa-sha256;
	cv=none;
	b=DyMYPwsPmS0Co2iDdIdeTsXdZdtyqExNsX7pgd4/PUJrvGWVEIogSi/gacfp6E47F5k6il
	4/scBtaKQNwe1142eUEOgDpVNfiYwqZeNGzrgwa/wA875vYd0yjDUSLpK6kKTuiHSebQz8
	EWw37AZf5L0NfPwvrC07dUHFuMUUC5E37lMhDvTuIWEePe6TPmelR/l+/IMYXEBBhMBAut
	l6GO7iIrvqT1V6cCMbrp/AmQKroyRDwVmPz1Hpcap6eJYIDLyHmC6oF+uXqpfARy+0/1nN
	uqC8pfgtp6d1e8iQ7Jxgcrn6ihAdTMVQ8nXCplPAE1/iM37DJgBXWWCcpenyWA==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 0EE0DFF89B;
	Mon, 14 Dec 2026 08:12:05 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261209161034.3266392-1-eagle.alexander923@gmail.com>
References: <20261209161034.3266392-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH v2] env: emit the default environment into .rodata
Message-Id: <179723232503.707007.16816264076112140806.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 08:12:05 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231206_974914_CB858925 
X-CRM114-Status: UNSURE (   7.18  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 09 Dec 2026 19:10:34 +0300, Alexander Shiyan wrote:
    > The default environment blobs are emitted by scripts/Makefile.env into
   > sections named .bbenv.rodata.<name>. Only arch/openrisc lists th [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 8D39D200F8D
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.50 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.96%];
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
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[4];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: hrbjdnjg68951zmno1c9f6ry6gmaywk8


On Wed, 09 Dec 2026 19:10:34 +0300, Alexander Shiyan wrote:
> The default environment blobs are emitted by scripts/Makefile.env into
> sections named .bbenv.rodata.<name>.  Only arch/openrisc lists that
> pattern explicitly in its linker script, every other architecture relies
> on the bare .rodata* wildcard, which does not match it, so the blobs are
> placed as orphan sections and their position is up to the linker.
> 
> On x86 EFI this is fatal: the orphan sections end up after _end, so the
> default environment sits in memory the allocator hands out, and on a
> 64-bit EFI build it was placed at 0xc2540 while __bss_stop was at 0x9e700.
> 
> [...]

Applied, thanks!

[1/1] env: emit the default environment into .rodata
      https://git.pengutronix.de/cgit/barebox/commit/?id=fff8f892d8c0 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



