Delivery-date: Fri, 04 Dec 2026 07:58:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNFX-0068dj-0b
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:58:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A57D9202853
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:58:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3Mw6zAx6;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=cjU4Bv7z;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="E0t/ACma";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367511;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=FuS62SxzFcS8zbYskKEGgMWg/LsjjgqNl9opB0Z1vos=;
	b=KrBE2WqZwN4HMZUAqqzX/2Bfgc7gr6FORPxZ3qdTWTYPstFq9itdV7hGzS7VokOA2xBd+t
	YPsO9f+LQApevHChQqkNhOhpOqcvFH4MdLF8Jo5EgojZ+PYldsZvjlr7wkTzWvHaL/ABAF
	dlvOdnTfWcwtrK/WMEHfLDD6Hn5qr9UCQBElZby28mFhjFlsA352uGVh6AEHpf7BC4S0oK
	7Lb+drnLeilXI7KibG8gi9chwnsoQzpoFkkWccPVqqCFLkH47ISDU6nBrLq+KGj80fuLHd
	ZsZryWzYMkGG98CbmM34ySyfLrzj4vc0bDAnk1Ny/Y2v7Gh500kPY04L12mIwg==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367511; a=rsa-sha256;
	cv=pass;
	b=KgtU2vb6GropiPnlMQLAMXdvBdsva3CUF/sDgEKqQ58k8oYK/9Gd2VdSOC8T7kKJBoHJFu
	MDEokoQmTeThFD+IMglkFs4OVq3JIS95qRJpZq25+TubNsjUhYoLCX9BQBqMkyMXOI8ePZ
	mgKQOg+sGMOmmCJrWgU3EuaLnazlXfkZVgmoZexLpR3c7li4B2wCWR/4qXSetWOumQUT0R
	RjQIQM3OPDKYnd5aP3WNfu7C4Eh9nXjhmedv0PWAdsyHXMlRaAqytXV7m6mKMo9X2Xau0f
	SS0cV6poK+oTT8paim56pFkUAJVM9fjfvRphrguIsSr2xdc6qQQTHfppCt8Clw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3Mw6zAx6;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=cjU4Bv7z;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="E0t/ACma";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FuS62SxzFcS8zbYskKEGgMWg/LsjjgqNl9opB0Z1vos=; b=3Mw6zAx6JmNL7E
	HSvrijqoySLMFWfJh0qhfeX2d+VVpcnnvvlKMm6XvV7yF/DJ/yQI3k0YZtzAXDXyEBygAFhTJN+SB
	+F1G73NZqoxc5wvMRqtKKUhT2b9HKWbuMX4ntpBwAJbPfZexAEzFVnrbeteC/JB2jmVhRdKuWEzlB
	0yAWA1ZbA1cxn09OH+lm7l9mIk/Q9EIxJtnPhtwwNawYXRyj3R/VyySQxLjMLb8agLsrkygqzj6+5
	DweWGHLusyxhju2JLL2ehZYD5VUPi7f3D4VadJLgTgEbpIYCMl+zcRQiyNUoe+RHQGNnowgT1AJJH
	ozlIJHJ/gH1CaR/Q8vNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7o-0000000GqTo-1IiJ;
	Fri, 04 Dec 2026 06:50:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN7D-0000000GqPa-2Gsi
	for barebox@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:50:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=FuS62SxzFcS8zbYskKEGgMWg/LsjjgqNl9opB0Z1vos=; b=cjU4Bv7z3Jd7dOlsXbXaH5dyXF
	pTaOB9kow3tD1CI+jgnPZpQj0fas23zB4B3MAiiv0P/LVBtkwjn9mvX7pk9MGoc1UBDWu8ZO1sbFX
	/TM5ZAQAw07xUa4bDUQyPi4BVmauI7PDarpzeplq52wHKKtYxwO6FTRab+OyZG4JMGHBwpw5Du7Os
	wthsJyerJ4QuEFnXOygHqmeWRAsvn0k6XFnFUFR0TWJsU7CBnwb9ZzwgkTpDNOJjseLf9zlPN8EIX
	zd7AIm3wgD7ugzm3NpwmXL8XFDmHQgnSYApYLZyjJj1sWDiccgwC89vSW3hmY52VzC3eIR7/WfBBx
	cNiL1+pg==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN78-0000000E4fY-23rd
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:49:54 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A34FA201838;
	Fri, 04 Dec 2026 07:49:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796366986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FuS62SxzFcS8zbYskKEGgMWg/LsjjgqNl9opB0Z1vos=;
	b=E0t/ACma4uv3DB/VnzO5Ym4HwQnYmoICnsLQWdLiXGOvC77mmToElJmaFdmeHy9M6tOlQh
	5bI8uOu3YcSu5E/1iSo3Yq2EHJBebKD4xAAcVyURYmTuaztmJuiAI/kSDTq16G8ebNVxpV
	YA/TJGLK/2yH5hFp2j+BDijkV1monU3epiRsmj9/CIQrPabnRrOzC8iFXUWsDAA8TFTafU
	jY6UoquTIOzRqCKtFvjGN4fdjMqLpmWaigN5gLaI8jSeUrB0OVOEKYsSDADq58CCUfgK2w
	SOoQJkaOa8rDuHqdA7j7yUPGmfQs3ZPAZ8yovWs81wkqr6JVYs8aDN2oVX2Edg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796366986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FuS62SxzFcS8zbYskKEGgMWg/LsjjgqNl9opB0Z1vos=;
	b=fbpmyZOav0goLoUdxMW8W4jX2hNqsIoCjkEsKVdnhbfDxVYDQwAc77Yzfr4BRHSYaQYBWv
	7vwr+laHen6e6mMSciVpJfOKAO+63BH/42CIXC2PXDxYac8PGU4U6gCUuLyjKTJboA9s4/
	/wefLaiWn1r1mTl5I0ypZk7HwqXFXomIkWB4xu6QS1c8jZM6T06hDnqyJzeNhoEazqirlb
	gxYDDMkwt+Rfek0VWCVAXMSAXTTTej4hi+whSfHp7nCbGHTE9wnfwlmZxtKlZJ3cyJO9aa
	KgZT5+GNjSj+WAYn/0+xFGBXz6WECVnjtOv+/ylgE6A8YAepN4/PYKTErm8kNA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796366986; a=rsa-sha256;
	cv=none;
	b=YK7ZzJ76tUlcvC7a4m8Y6IxsdgBTGnbVADV9R4O18nOoVDnQn8RUzECVQB8XS2yVJaRpYH
	GjQurdQwoKQtLC5pXHO4pqfTM4xnldHyvGDRhJRKeiUxsJvt6FXE9fPha+7tACJ7WcTGUI
	POQVWcXDOkA1+XJxZef2oN7qOPLkje8X9YoBJ1sqmC1L7vAtDBfcWuO8bQNgAuQWwTrJsw
	7v315894VoJyIlPV5be+9XwAA/4PlJPq0lbyWpMtUe2ldORKqyEKdPXB835b3wfG4WwZrs
	pRSu0wkma2VvArBFOh3mTUiP13ZXK+k66tU1yP4l2VGOKeELQ0hdSjOXZC6DWA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 8FD4CFF86F;
	Fri, 04 Dec 2026 07:49:46 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, Ahmad Fatoum <a.fatoum@barebox.org>
Cc: Tobias Waldekranz <tobias@waldekranz.com>
In-Reply-To: <20261126161025.1929975-1-a.fatoum@barebox.org>
References: <20261126161025.1929975-1-a.fatoum@barebox.org>
Subject: Re: [PATCH master 1/3] dm: verity: don't let the superblock
 override the root hash
Message-Id: <179636698656.1232845.14842189321021316637.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:49:46 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064950_725357_BB1A3338 
X-CRM114-Status: GOOD (  10.59  )
X-Spam-Score: -0.2 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Thu, 26 Nov 2026 17:10:21 +0100, Ahmad Fatoum wrote: >
    dm_verity_config_from_sb() pastes the hash algorithm name from the > superblock
    into the table unchecked, although the superblock is no more [...] 
 
 Content analysis details:   (-0.2 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2001:8b0:10b:1:d65d:64ff:fe57:4e05:received,2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:barebox@lists.infradead.org,m:a.fatoum@barebox.org,m:tobias@waldekranz.com,s:lore@pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	DKIM_MIXED(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	RCVD_COUNT_FIVE(0.00)[5];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: A57D9202853
X-Rspamd-Server: mx1
X-Stat-Signature: houadko3o8ztugjq6rw5qbxkf88tjrdq


On Thu, 26 Nov 2026 17:10:21 +0100, Ahmad Fatoum wrote:
> dm_verity_config_from_sb() pastes the hash algorithm name from the
> superblock into the table unchecked, although the superblock is no more
> trusted than the data it protects.
> 
> A name containing a space adds an argument to the table. If the
> superblock has no salt as well, the empty salt column removes one again:
> the second word of the name becomes the root digest and the root hash
> given by the user the salt. "crc32 <digest>" fits into the 32-byte
> field, so veritysetup open accepts modified data against a hash tree
> forged by the attacker. The name needn't be NUL-terminated either.
> 
> [...]

Applied, thanks!

[1/3] dm: verity: don't let the superblock override the root hash
      https://git.pengutronix.de/cgit/barebox/commit/?id=882411364e43 (link may not be stable)
[2/3] dm: verity: don't read past the superblock salt
      https://git.pengutronix.de/cgit/barebox/commit/?id=cddd80e8ffd2 (link may not be stable)
[3/3] dm: verity: support superblocks without a salt
      https://git.pengutronix.de/cgit/barebox/commit/?id=6baf73ab1224 (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



