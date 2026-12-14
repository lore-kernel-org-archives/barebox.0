Delivery-date: Mon, 14 Dec 2026 11:48:10 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3bG-001raN-1l
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:48:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0979F20215E
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:48:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Ei8SX8tC;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=FhDvQujY;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Zn8DUEjM;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245290;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=QwyjVm09/O0OQlPuR3S6JQkc7PkA8l8qx3J0YCI8Gjw=;
	b=IzZ7/X0V+2qcca2v56vWbUZPYZWqxjliZfZVdb7P+3Oz/cNI3HI3eBQVUdCt+wOgRHY7vd
	SX+lkN/QTBTcY4cCFxNXy9ElohD6NM3oA/riVa7U2xN125aJKAGiTgsq6dx2MQgjuKDVQJ
	74gpIS/JUoJ9p/h5P4FIJD5vR6A/aSV1WH5CfnY3QBpcdLQ3/VEfeKyM6CGewQIeAzAXZE
	CcpljxhKxmuwp70lxMtn69EUuYinwRFYGlHkQQc/2uptkybnIRx6wJsdOpHBl9V5ZeaVcp
	7+T8nVXsj29tOcEXDNLTIr5ypGUC5sEU84ZykptEohqpE0m7g3p7R70clzTaKw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Ei8SX8tC;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=FhDvQujY;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Zn8DUEjM;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797245290; a=rsa-sha256;
	cv=pass;
	b=Cghs8gu7Gvzz17/P7VEbebIGO+cTcA5Upuu2JMm+1agSCGhrVPJOMXMPH3eH3cRk0YZmtN
	lTlml0iQIPSzcj9WI8ADWiYELpM4stiPGrkcr6mBBY1G/UQ1hEZZeAFkXARbQnp7dxogHY
	t9iSrEif7RtrJFBph3kbzK0MgOym9cNKKPwmuI0j5SUC73nzcbjz7i12gLrSCH6wvWnPzT
	EiwsLdLBtf6LnXKIM37cIuFgnJg36mgMHuRrcytFufCHNfysU4xMWbtLqBzpZVkeki7Kmx
	rtKNdLZU0VSqRhqzJnW4ZLhIfmsccHKy+hZqw6CbxbAuNSuhefOU1lW6XKFRHA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Reply-To:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QwyjVm09/O0OQlPuR3S6JQkc7PkA8l8qx3J0YCI8Gjw=; b=Ei8SX8tCz8fAJBMBiFd8krB+Am
	qKP2mvlamw75cjf9DHj82g3Qfgx7jM7dRoMseMOxPgdlp5sMwPB0gSttHHYpz8FMhwK64r5YK1DJa
	3CHw4p5BsBpNFngcDCPX+O4J9NyBeM8FNjMybWq8mNt0+0Cquh427uBR2BoEuUv6m+HZbCynG1RcO
	WwG8go1brFSOBjzZKJ9EdCRF+sIbKmU/EI0S0ABJMLFGDotsWOvyE0C4CMtXtR6M6EOtVtAlXDfHw
	ANFxgtKU4ufXoqwGz8hdO6re7rIG6kcT7Bhya/ilfW+L1bhLR1EJ2adSfD7ZK4/xtKALQ1ZsEZI/h
	muYYA99g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3aJ-00000007AR1-1kro;
	Mon, 14 Dec 2026 10:47:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3aI-00000007AQc-0DJ8
	for barebox@bombadil.infradead.org;
	Mon, 14 Dec 2026 10:47:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Date:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Cc:To:Subject:From:Message-ID:Sender:
	Reply-To:MIME-Version:Content-ID:Content-Description;
	bh=QwyjVm09/O0OQlPuR3S6JQkc7PkA8l8qx3J0YCI8Gjw=; b=FhDvQujYMoSZLMMZZibLPwTBly
	7+YhwAO0uzl5L/UKK1Fhd+DTp5bBlIsLJua7xNs5SwkwKcAxW7tG4+nZ+iIBVdXHlnuPpaUJrejgw
	TZBBo/NAOhP9xDitgBe5YYVsKI5Z8TTPxMT+H2R1lHkxibB4WKhiEzqT8ku9dJ10KDVHJULQSBKAW
	1K459tEAQHTUUT+d88h1pH36KD+/7AHa6xAxJPOR1jto/m+FFI/n3cKY4MzK8J/QcLGvGuPh52tPs
	Gb+mocg0AFVM7pSrbX/UN3m5bhKON/F67OnZr86zg4qP2MP3/THRSmmOVSotICGOc2ILTFaSdRLt/
	udNyvzDg==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3aE-00000004YZd-4Byd
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:47:08 +0000
Received: from [127.0.0.1] (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1F43E200591;
	Mon, 14 Dec 2026 11:47:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QwyjVm09/O0OQlPuR3S6JQkc7PkA8l8qx3J0YCI8Gjw=;
	b=Zn8DUEjMVgjKrVwlsm6OYeNiWdUeF9tt4XWGk0wS0jLnk6J2G3uk0zSLiYj3o9WlOrrXva
	ydTq4b/F6DiTIrsEeMYAd+/wa1RUzpHtdsSOTI0xIqeY9jGgCht8fQD87HZQP5+rQ1lwiu
	tk2AxXn+NspBQy/JIFem0z1mDaSHUuTw12HtYze0lrWSjtOlfQro/Hh1yW4pqy8V5WziaG
	UX9/pqYGQupCaUiRMKc8kkAfpU2b9w/U1eXOTMISCk80msakp+Spw354wkUiZddNJ0ITTh
	4+jRBk/aK6kA9bpT3OCGP0Chuk7nfHqOOQtK3CMHmv5qxLKbutDC/1SIhRs78g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QwyjVm09/O0OQlPuR3S6JQkc7PkA8l8qx3J0YCI8Gjw=;
	b=Hnh6HCrILu7vTpv5lmuZzqb7pectx6X6kLAUEZPXbOiBF82w2WLbV0LujNEJ6fiW3F9ZR2
	OpV1tk7AMQyIZLWi34ApwbqRd1XElkkic/UuaNFTFRglo+26SK383lyJvUc4Ww0ci8vioE
	oFVr8VYwVBMbyNXo6jag2K5iSxSuoE8H+pV5tX1qFex7hvExGrj3CJBW2B0B2FjAgCFKJ+
	R3TwixAKIDABdmxUCgnRrGzxgtstFBggFZEH7Pg6L0E1RN9FPm2OvGaic/HJGuG/d6X6Sl
	j5tF5917nrDGknat0SxLh6EOvgJbYdD61J12e87Wg/lXIsGx7aeJH8fhMo5o8Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797245225; a=rsa-sha256;
	cv=none;
	b=SiGTIq68EReDQQWdnCrs9wXs5iU0mbgQ5UdfGNgguIhhJC3KqiJVJWxgi1OF6P18OYGgVl
	j8fjK9MKvEZM0MQzJN303a0s9O3ga2bgYfQWkDFaEpkwpBp1w5Qi+0QIBXEEaGi14ik7Xg
	T+7YqTdH77e4jcLfXEy87YvjJg/yTSSi3puAae7TlwRkfeY+QQuhx6wXCAGSkm6nBkq/W5
	temOh7VA/hyqcqkV+u7I+r+fjYDTK6YVP4MwQbqm77miWmy4MVDhqSsS6uNFsTXGXe9HCI
	aXZJUuKr1ILE9SdNihFTOsC07YQkSZVLdClO3mNs23k7y/T8oBJDJTL30MB9lw==
Message-ID: <36ff0e24-b5b6-4b81-9cde-1c377098eb2a@pengutronix.de>
From: "Sascha Hauer" <s.hauer@pengutronix.de>
Subject: Re: [PATCH 0/3] kbuild: fix compression of the default environment
To: "Alexander Shiyan" <eagle.alexander923@gmail.com>
Cc: barebox@lists.infradead.org, "Alexander Shiyan" <eagle.alexander923@gmail.com>
In-Reply-To: <20261207082939.451885-1-eagle.alexander923@gmail.com>
References: <20261207082939.451885-1-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:47:03 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_104706_950895_295901B3 
X-CRM114-Status: GOOD (  16.35  )
X-Spam-Score: -0.9 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 2026-12-07 11:29, Alexander Shiyan wrote: > Testing the
    fixes for the x86_64 randconfig breaks exposed that the > default environment
    compression is broken in three independent ways on > top of nex [...] 
 
 Content analysis details:   (-0.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Queue-Id: 0979F20215E
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-62.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	MISSING_MIME_VERSION(2.00)[];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2001:8b0:10b:1:d65d:64ff:fe57:4e05:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	RCPT_COUNT_THREE(0.00)[3];
	FREEMAIL_CC(0.00)[lists.infradead.org,gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	DKIM_MIXED(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: e8uqgscquifj5ga1s9knwxft6qmbfg8b

On 2026-12-07 11:29, Alexander Shiyan wrote:
> Testing the fixes for the x86_64 randconfig breaks exposed that the
> default environment compression is broken in three independent ways on
> top of next 2cdf953929. All three predate the current cycle and none of
> them produces a warning, so the build looks fine while the selected
> compression is silently not applied.
> 
> 1/3 restores the pattern rules for compressed files that the v6.17 sync
>     dropped. Every configuration with a default environment and a
>     compression type currently fails with "No rule to make target
>     defaultenv/barebox_default_env.gz".
> 2/3 fixes a typo in the bzip2 suffix test. The symbol has been
>     CONFIG_DEFAULT_COMPRESSION_BZIP2 since 2014, so the .bz2 suffix was
>     unreachable and a bzip2 environment was generated uncompressed.
> 3/3 adds the missing .xz suffix and rule, so selecting xz compresses the
>     default environment instead of ignoring the option.

Applied because the patches seem to be correct. I wonder though if we
should just remove the support for compressing in-barebox binaries this
way. It was useful when the barebox binary itself was not compressed,
but nowadays with PBL the barebox binary itself is compressed rendering
this just dead code.

Sascha

--
Pengutronix e.K.                           |                             |
Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |



