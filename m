Delivery-date: Mon, 14 Dec 2026 11:45:41 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd3Yr-001rYg-34
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 11:45:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6D7352021DB
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 11:45:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hfR8wHs4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QgMud7P3;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245141;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=JG1nPZzpOqhPYpft1TlvugfK+CBl34f41Y+IYYSbbjE=;
	b=e8lg3uD1CHuegOOlZuAD2I4uNAQNacmyT2vqHgxVcEXnZzaFqfnPKns64RJyiTDo1+91+K
	juFYlymsc2jl4xp9Rs296N1ITHlG2ztRTyN6KbTsnSqfWAnO0Tu8adm7c/ao+BK2ua3ViV
	5fvWp9xDYh1RUTQD4yxOkQiDWT4tCfLpsHoWlGfU9GsCdLdxwPCrIEvY3K578Djx1GAK1x
	Ov4PtsCFNyZxgnk2J5TXmhKwO5bMi0vsswDEOf5OJqqTLNqxZKFROZy+qTn37wPgogP6DD
	4KQqLkSETTKRBQQLhgtbrwzQSFJrU1E+sZDEqglSXkxizApdplWyJrT4QC7/WA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hfR8wHs4;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QgMud7P3;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797245141; a=rsa-sha256;
	cv=pass;
	b=QrUMzBaCCUtSUQrj2UqEqfmlI4QBWTtjEs5ctHMrejgI6h4QpEh0CiC53OSAa5FFaqYRG8
	++pCY4CrHe6F2fkuz3u9qsYp8BLm1M78/0eEKG+dgJahn59BdWK67cf1In8jxkCwBIJAed
	27OcUPKp/YL4cQHQMlHdyHPabqrUk5suh3Sp4KSLRTQs5N2UJeNaLs0is8shnQR7rq5sT9
	M8o7DksMNTbkX8oKFxj0/qVGIhHgouhS4plO1Gc6gehYgGPjCTCpYfXR2pvspowVwLHxcD
	2caJqfBH4e4Cp1OfNV3b5/XcEqkHVGXxz+zaCAH0tKcbqf+BZ3JYaQy9S6YZTg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JG1nPZzpOqhPYpft1TlvugfK+CBl34f41Y+IYYSbbjE=; b=hfR8wHs4QUr78e
	Vu7RsBhEB/kMkarnpeODDEQvdhGXudVJSwkHIEyDKU0AoN5M6kkInTVr3b5IHaeB9Q4+02yCNa92S
	EeNA44VuMbmXX3VM09no4/0FrgZbQ9CCwGzyAinE/cwQ0Zh9+e9ap9yBJjkuYKdkkltdMLBCOZzFu
	7MtcumPBIL96RBgfdi4EcmbRpXIzXbcDKwUbIKMxCu7+9TYrpdZAMcrlbPbhXLyQB9QyV+9nI7vni
	XjNsrXr9urHpm/CtSU2t3ZiBKEOD9h+9jXzd87l4D+Qio0eos+nxm04+P9Knyh0uxe7F4RfAREgtO
	KpTrOj+QywOwlYEgHqWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Xl-000000079N9-06l9;
	Mon, 14 Dec 2026 10:44:33 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Xh-000000079KX-3Jt5
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 10:44:31 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 09C55200591;
	Mon, 14 Dec 2026 11:44:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245068;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JG1nPZzpOqhPYpft1TlvugfK+CBl34f41Y+IYYSbbjE=;
	b=QgMud7P3Zfpx3h2qot6N8Wd3coecfKXS1XqcgCjkrmTnP809tAKthOc5PWh/OEFMbTBebd
	6KYrWvfW+rx/7EEJZewc4dORnRWPDmTafJBlW8hXcuLFRpsDShoZoF7cnmUDX8jvNgbPbQ
	NQ5hFbASdAyh00bDvxCMGpV/7/Pr53CgJO8T0TOB8xAptSZegpoS1UotvESMtQheChjLKG
	Xhq6umLFVrD5kZ8veK84X9vthUlOM78r9HIde+tXrLLg7e1XYsUJ6ROsuCSMwEBdJI6s53
	buo20wt8U3uXBBwAyPxvcukcLqTPEEtxt4CeM3oPJIfKoTlkmRNdd3PwB6ppHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797245068;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JG1nPZzpOqhPYpft1TlvugfK+CBl34f41Y+IYYSbbjE=;
	b=I/zp34QsTbzsvjh0ejGskjwXQRgiOUji2/Uk7eWweofDaxvZA0gbEeaM0R0SPH1l+f1UIy
	+WzdvUkQtI8XhYyJqZM9K+K5A1bDMlGtpfNRD6QWfOxmUoayFOuJU0n5YEetUGqJ934dWO
	KzbPmaEj6q5T0p21KL7zic9oAkFfEATVXH+x6W6W5rN0ewKascgsN2TxmCF5wx/B42J7VG
	6IvL5ofK5jmeLyd2+QyU8xxzCDfYY4qTH9zI3hLl4B/vZE9UCE3JlGYBJniZwy3vaT64JD
	345H/iwhZJX87EEfTeO3FY841FJ410NyWnIS164+guUTl2dM++0KUq+rfgwyJA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797245068; a=rsa-sha256;
	cv=none;
	b=T2VlQgR72FhRi2NoM0wyMj58+HTNBZ7hUkjxWKwpB0EAj7cY/3GiLxoX1d4JuxCKJJvvST
	snHfjW/Q+emBtghIsBwCnxr7fiA6nZyPzPOksbQz3l+rlKGYZ0n5qcyfnW7umjaOQsUSKa
	XhQsE0DU8kdcuPm+KrlSRUZlPpIFytQwsRpECQ0dEUb4R9ByDKUF0p2+winJATobt4+HjJ
	L7F1M4bK5yhUuWT/zBEiMf8y4z1aLbyD05UCipdarhCT4qhEin7irTviiZBGpYVfDbyzSI
	RYvge1Uwtb7DTQvpAwiTFDIlpteprHJGW7YEi8NfUDPY+0AYb945pNzX92ksEA==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id E4253FF873;
	Mon, 14 Dec 2026 11:44:27 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261207082939.451885-1-eagle.alexander923@gmail.com>
References: <20261207082939.451885-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 0/3] kbuild: fix compression of the default environment
Message-Id: <179724506791.746323.14285052035098132916.b4-ty@pengutronix.de>
Date: Mon, 14 Dec 2026 11:44:27 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024430_003180_390731D6 
X-CRM114-Status: GOOD (  10.95  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Mon, 07 Dec 2026 11:29:36 +0300, Alexander Shiyan wrote:
    > Testing the fixes for the x86_64 randconfig breaks exposed that the > default
    environment compression is broken in three independent ways [...] 
 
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
X-Rspamd-Queue-Id: 6D7352021DB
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
X-Stat-Signature: oxhknnm69i89rmkiryy6yta163rhprws


On Mon, 07 Dec 2026 11:29:36 +0300, Alexander Shiyan wrote:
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
> 
> [...]

Applied, thanks!

[1/3] kbuild: restore pattern rules for compressed files
      https://git.pengutronix.de/cgit/barebox/commit/?id=8398944c382a (link may not be stable)
[2/3] kbuild: fix CONFIG_DEFAULT_COMPRESSION_BZIP2 typo in Makefile.env
      https://git.pengutronix.de/cgit/barebox/commit/?id=f1f299c3f76c (link may not be stable)
[3/3] kbuild: compress the default environment with xz
      https://git.pengutronix.de/cgit/barebox/commit/?id=1b22c988d3af (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



