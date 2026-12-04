Delivery-date: Fri, 04 Dec 2026 09:18:40 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZOV6-0069zt-2w
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 09:18:40 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 8F2A4201E6E
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 09:18:40 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="AO3cVPz/";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VI17thB8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796372320;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Ivc4Fx3SlCU9H6iXRM2IGw3vNgQbDg+23jgWBku4XpA=;
	b=TmVZXZ8lpdTr0huGq0YVCLPwYniC3MbAPQXYDfLVFJCNMCUTSRWKBXiY2+1hBENRqwMlMb
	s5AbFP2sXrBNqrAkPqy701zYE7cdrmTYIEIG4ypKGyaqzLivdtShQGtgxkHg3pmxHcGx8b
	455BEl9EciwladsR5HYByyDW+pb3VQjsD49vidcfp8y+NZqsfLYrh//lia9ltxkaVEY3RZ
	VXEL8SVjwn3p0tyF4tbbyLwDameoeT8RKYcl3Woa/WPFz1yHh8ceQd1gpqXHfoRwxwYNYj
	3bbfxxSoDxCKLDhc2TnhDf4Wd/q006/+k/IwErOj6eGkC/+pugTlcDEP3MSKMQ==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796372320; a=rsa-sha256;
	cv=pass;
	b=HrG/m0VHfpB7q0g3g6cPbAipjxWWqI1iG4GqsT+eRnR+HaDqXunyMc9/6yWdrTtXgDUi8f
	KFjb5mNkxGXGX/UXuR1cOhZ98E8MAtyTqoZb4jY4GuFAqdRP1Mor4FOmBOwEn2yv4QpGny
	IK+B1KMaoJ7AE58wTs0aYWFFvBWylcbou+wCIDlsPfk151+CBnickNWYLm86omMIXh79sY
	j6FoptBTdLKW0yWZ7QLZDhJ1NTouv6aOqw8DfjV/FTl+ae/waqNlinJnpJen/j1L9b8A9e
	W+m3NeeGoV5atrE0t6Vr/1o3C5TbEzLDJf+cQRwHQGZtfUfsyig1DdsitLTTQg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="AO3cVPz/";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VI17thB8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ivc4Fx3SlCU9H6iXRM2IGw3vNgQbDg+23jgWBku4XpA=; b=AO3cVPz/8L4+Zu
	yzZsEfI2oOdHaNlpE763Oxt6OUq8gsMhYGTVj6V9r0ZMxWJfJpZyDaWL2XKskeKbG3i7FjZCse0ep
	qNV2p9ieUkEjIlKuE1gkYmuQx+khY0KIo+hlCiVzKFyNmIeqAZg4Q4pEbHEyL3NQ25ICtBHZY/M8x
	KDK19G1b0wKYwyADA1cNiAutQYXSB54wMJHfpgoxzTrduLCRojDs7iiMXfQB2HMGwnqo+T416u7Zb
	g43XIPHdFkS/9tNYZmLn79WQVgTJKid+ApQlkv1Vc2iRUEgAPiY6XZ/Qqgxnk8e98a7M0eZHOXhUu
	e+NHA3TqLJL7185Rh99A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNZh-0000000GuNr-2C1F;
	Fri, 04 Dec 2026 07:19:21 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNYr-0000000GuLM-08s4
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 07:18:39 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 35810200EBD;
	Fri, 04 Dec 2026 08:18:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796368707;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ivc4Fx3SlCU9H6iXRM2IGw3vNgQbDg+23jgWBku4XpA=;
	b=VI17thB8HAr3o5ckcnct9di512jUv5wdTTcVeX/01YUaNOEqqiCk//0wpUZ9q9a5D1JB9k
	dQrlI3F4D8liKfJ5q3FEuj3hLv24YghSiJFSDN9Er44rhNl/olGpqZwgc1uYee7G5Ou0rn
	cI1ZJIn4QjIIK4efmZ/cjZ4aYtGnQ+HiM/UZT7bNIfhSkjnrqmLGr9Vs0D6GHbjnTV/mQI
	IMazzxHsPV7efSXzHBpdkwCuW4yB/804Jmmb38e8MNvWYzg2kwC115axc38JkX1yXBDh9D
	hUmhXI0+tiPzVzQEa+/VON6okO+fNYTCGwJnyEJWtnV74EzziuIQdfX/nQ3rrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796368707;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ivc4Fx3SlCU9H6iXRM2IGw3vNgQbDg+23jgWBku4XpA=;
	b=IbWzAZyMjJhWUBeFFcBN/qQ1aD9thuPx5CJ7HRG4EheyHW7gM6Qh4yLIG2pW1+rJ7ad22r
	u+c9c/sM1JnwPfa9Jr4yYVWTOBcuyS3NOn/ewwqyhRymo3KqZ/TIuOYTv5WKWA/36uuoHR
	h+LgQdGzAovTIepvL/E2Y9cIHaoMesuKn8P4s6+OTWCgRRIWdzD3o3sMzvw7kDFsr/Mc9O
	ykdkRa6BmayeGq4S9Pbt06bMyvNqOb/EjNCNaFgQODjI3NcehGQz9o/Wn6e8+CLEv4t+l8
	7VeVH0zJjyIc5nMn2HSEYSzP5HlMMmfsn5CTrC3bDpoH8Yw6kee3P6/W0TleNA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796368707; a=rsa-sha256;
	cv=none;
	b=CwMenLAFiPCsaQCNBObss22cNR/FIBjwXjFyKWBQUM7ZqthckbQoO+kd22bLdfGIqCodgE
	pmHmEDTl7p4/e95zL3ODtUVRTc6O1IusjLeaaa6GLS9kQ9nvxBV4Wx2DiqBRNfSLoWA2TB
	VoImC1cZ34w+DF5tt+ETcyg5xx9rRElJeWz5nXHfIVj7vzTrlvAQqyGr+u0PiybAA8JGib
	VAXoIqx/cJS50B6Mgu57tqsAEGTdPL7ITK/xhy8lTiWnUsg589vLZVbIm9reONNrnIACPP
	6Q9nSWIV5St2pTiSGyGHoomZWjvHy4/p8JcsVdLcRjb8EhdwaF6nSRvWD7QygA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 20882FF92C;
	Fri, 04 Dec 2026 08:18:27 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Ahmad Fatoum <a.fatoum@barebox.org>
In-Reply-To: <20261125173348.1514894-1-a.fatoum@barebox.org>
References: <20261125173348.1514894-1-a.fatoum@barebox.org>
Subject: Re: [PATCH 1/2] clk: add clk_hw_set_rate_range()
Message-Id: <179636870711.1238608.14426348010950647037.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 08:18:27 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_231835_625758_A5371BD6 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Wed, 25 Nov 2026 18:33:44 +0100, Ahmad Fatoum wrote: >
    The barebox clock core has no notion of a clock rate range. > clk_hw_init_rate_request()
    always initializes the request with > [0, ULONG_MAX] [...] 
 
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
X-Spamd-Result: default: False [-64.60 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.96%];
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
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 8F2A4201E6E
X-Rspamd-Server: mx1
X-Stat-Signature: uteyxjtzmeg7ig8zok7d6dfbe786zrpq


On Wed, 25 Nov 2026 18:33:44 +0100, Ahmad Fatoum wrote:
> The barebox clock core has no notion of a clock rate range.
> clk_hw_init_rate_request() always initializes the request with
> [0, ULONG_MAX] and nothing ever acts on it.
> 
> In Linux, it's possible to restrict rate per consumer handle and from
> provider side. As we do not have this separation in barebox, let's for
> now implement only the provider side of the rate range support:
> 
> [...]

Applied, thanks!

[1/2] clk: add clk_hw_set_rate_range()
      https://git.pengutronix.de/cgit/barebox/commit/?id=d3fed4b99a3c (link may not be stable)
[2/2] clk: scmi: limit clocks to the rate range reported by the firmware
      https://git.pengutronix.de/cgit/barebox/commit/?id=2920d632abb1 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



