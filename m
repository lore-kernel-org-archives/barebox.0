Delivery-date: Mon, 14 Dec 2026 12:43:26 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd4Sk-001sQd-1k
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 12:43:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0C5C1202ADE
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 12:43:26 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=B1wXSa4u;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=eLiDV3gY;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797248606;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Skwn/GsTsvVpGYuvlY6QdsEgz6INaA0vHBLhPIZ1UeQ=;
	b=c6xNXYaaXpWxgAuTJ7sBkfC6+U904txPp+s1hQqWo/GUg/SIMEMk1u1n+122e0o70InzRe
	v7naUiA9yBlOX5Wo/oxueQuZvvj/JeC5fj2fyovBtaYr85tFBv2+4xzv6Y6e+D9m5KNvM3
	/j3mOErt167lHiEFLRyfFw4136HuyWYNXGb9Pre/ZDhxU3fZOOAs6mfWKb520KVtGBlhSI
	X2rfRKpW08IhZvj+BC1St+YEKkUoKxPq//SrYlCTEszmFq0XsTmR7NJ2nqcXWGZafIxuAr
	awqqwmBjzGm48wwdovt/rThZYrXYF2Wr6JfsUsi9VGg2NH9E14cwhVlRUHeE+w==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=B1wXSa4u;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=eLiDV3gY;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797248606; a=rsa-sha256;
	cv=pass;
	b=W1IpYBYlQ2dm4X5TZYdvmPaT3hEmKsS+NWGnkChTU8fjMwNu6Mdpcp9EIumbBpvLMQzfcK
	VFFlc/f2UBF5uWnzE81oEvHblKK6yHOhyNm0zv9Xlb02CZKgJjwvvlCssnzVPalIq82Wdn
	xHghHbD5ixObyEBUQW6f4jk23L6QJW8c16w1CDeWQZvMOJYWrMmF7dhQtFNJ/7w4+kcIK0
	THv3p5xw7PLhxsKmzdf8nvInmzzmpJtQClbVDYeJRSlmJzTM1Em5QMXMdda6fDyvxVPo8N
	h/hlh7CovVEEh7Mq+qJCCRFzk09HOn5cmt282Mvj+so8qN6D8K+833qwVn/4MA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Skwn/GsTsvVpGYuvlY6QdsEgz6INaA0vHBLhPIZ1UeQ=; b=B1wXSa4uPDjiCi
	k1x39zi/83ju4s9L67k0IU9sF0OPwD7qhM6U0jXZcniY58lMXslT+2wFWi/hPWYwL+U+ssN/4KQ5+
	7HR3ciMG4hBDCwEKQLJ8hPa+TSomkKVLtYBSwCAmnWDh2cBeRv5QBl8/UflbpqG7wcAFXck7Nb8zK
	H7F/E2aGKGfgG1xlHZt6pbG7g5pdBQ3xs4MiT4qQHYwWCw7lmP7DRO53D5aNQIuD/HDZb8inM6IKO
	Lyd2G5jNiYz3hAXmpyeYKpgVRNm3WNRHoZUvhNhZsv/pExHgWSWmTLOAykyXmIKU/TydBVOsglzFL
	U/mzu5MrIP1pNnpmgjIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3S3-0000000784C-3iek;
	Mon, 14 Dec 2026 10:38:39 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3S0-00000007831-3prP
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:38:38 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 22D0E201A17;
	Mon, 14 Dec 2026 11:38:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244715;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Skwn/GsTsvVpGYuvlY6QdsEgz6INaA0vHBLhPIZ1UeQ=;
	b=eLiDV3gYA81+sWt7r51FErj6BnmdiKA5qmbovcqiTjibdV7XdG5VCdA6l+mF0+98Pga+Iy
	hnb/LOwtNwuOJi/1jZ3Q5Ou8lJNrnTgr1bYHHWFSNwTvdDqBEuaPNMgHBpyCYilJZEPwHT
	g9r/7Pany6ntWcFkDg2nMRvZnhShxTkPAxy6f9yU+TrRH65BCQT23II5bxI3lF/2UgOIf/
	sgdGJXHDm7GNfg2kN4EhW0VAKnHbrpJFuTWVHmcBVSVolYiQmZ4MRWKD1slH4l7M8elv4V
	uGBkxyd5pQWllGYuzWJ2YPkUFw6Bf3qAV4A8MZO17t1zg6yqP8fa3j97GjOXxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797244715;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Skwn/GsTsvVpGYuvlY6QdsEgz6INaA0vHBLhPIZ1UeQ=;
	b=epVLQXvFz+Ww/o5vdxhhqOP7dz3Whdngz8mjPrv8bVLfKLBljdFM7u5BVEFc5w9QAzDXTl
	mbhsgw/0AGCzM5U+u3G0Fs6Yie2GjYFZmj8msxFcM5vK60TgiiLT+v+RCuvHaSN4CknL1K
	jjL4YXc/jevYJJDb7Snl5HCCqxBR0zAS0k4tUuJv8Ww3Ntbtp6rFmxONnzJH72phmP1nia
	ywDCSSX0K5/0XhTv36nViMDWWlEkGTtlNXoOgTltzWaVkXJ9Czk+hpIK80OAANTXA07vk6
	CMpI9iQAeaNV0t66G/Vx6MGzTX87Qzp7NNC53alCWSiT2/YOwROGTVC5x/oSiw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797244715; a=rsa-sha256;
	cv=none;
	b=DXJJN8pTpVq6jtTqMJjNoM65bbgfktN2ShXNmV/IRsAQoPoz1+nxJiz7JvyHZ6IjZOdLmI
	zhyElgIraDPRoCfh/DyZG1J/rxAUTxVYJPjgIbBiKYIuc++nz6D5ODi4T5s6wjrfvn+WEQ
	iesZ3XO2UUqu69pUeeHWcahYUwkLWE9BgJ1ebphmkpUtHreUB6Vjn6yZciM71V7nt93Hrv
	LCli8Rx3EbS/d65CbRG0IPXY2sqHYQ54dSBNdhwFVFi1jHxsoAaKH9ij5jSkhTsl03qLCe
	dXoJuhJp2PO0LmRPkE9cqE9FvDbu7AEh8/N/xv+BH4IQSGLPdbInAtED/Wt8yQ==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 0DFC4FF873;
	Mon, 14 Dec 2026 11:38:35 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207085256.653218-1-eagle.alexander923@gmail.com>
References: <20261207085256.653218-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 1/4] usb: ohci: fix wrong variable in debug printout
Message-Id: <179724471503.746080.6105312956687584839.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:38:35 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_023837_113737_034C6AD2 
X-CRM114-Status: UNSURE (   8.56  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 11:52:53 +0300, Alexander Shiyan wrote:
    > pkt_print() prints a dump of the first bytes of a transfer. The trailing
    > "..." marker is chosen with "i < leni", but pkt_print() has no [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 0C5C1202ADE
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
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
X-Stat-Signature: qcerq6a8w7p7usjkj8wgp3uj67uoaspr


On Mon, 07 Dec 2026 11:52:53 +0300, Alexander Shiyan wrote:
> pkt_print() prints a dump of the first bytes of a transfer. The trailing
> "..." marker is chosen with "i < leni", but pkt_print() has no leni
> variable: leni only exists in ohci_submit_*_msg(), several hundred lines
> below. The debug block is compiled only under OHCI_VERBOSE_DEBUG, which
> line 44 #undefs unconditionally, so the build never caught it.
> 
> Use the len variable that is computed a few lines above for exactly this
> purpose.
> 
> [...]

Applied, thanks!

[1/4] usb: ohci: fix wrong variable in debug printout
      https://git.pengutronix.de/cgit/barebox/commit/?id=0d2c97f85056 (link may not be stable)
[2/4] usb: ohci: register the host only after the registers are mapped
      https://git.pengutronix.de/cgit/barebox/commit/?id=582ea9dc77f7 (link may not be stable)
[3/4] usb: ohci: put the controller into reset from the core driver
      https://git.pengutronix.de/cgit/barebox/commit/?id=27c241f8c7ac (link may not be stable)
[4/4] usb: ohci-at91: make the num-ports DT property optional
      https://git.pengutronix.de/cgit/barebox/commit/?id=a0a1b8d4683c (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



