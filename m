Delivery-date: Tue, 01 Dec 2026 11:38:55 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYLGB-005Bat-2e
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:38:55 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 14CDB201BD1
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:38:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1Bxyc15G;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=SbfafuQz;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121535;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lgVx7rvcy7dctsLyiTNa8wQw7fYcZWOdDumam7cDs+U=;
	b=QCKE/KtrNihnA3jwzRPYWaLAWRkCbiksS9uEExZyLQFV8hPhVNamoxeTIQ5/883RpICPpU
	2azNHFRj8IPTtCFsXN+yMCaotddB9WyetU/iSCECo+Z9zoh1i9nBMz0QGZaROvatFSVxQi
	Kf8pCXHJaB/MWsgvPGpcPwiWnmQb6zxuNl6zkq0CgmOXr+kbdZYTFpc7LgKA9Q0QYfbK2X
	dImoQmNrYOOFj2q8L8QXAWs7aAjjdf98FqMQPbUzVSOXq9C6sPMQXdQvppvdNRZesVSbcm
	9krRzbhwja1fjWJrIEELJGvzx4TiWfWtsnBBzLN0UslCDN2bD2fqGRoPfgct+Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1Bxyc15G;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=SbfafuQz;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796121535; a=rsa-sha256;
	cv=pass;
	b=AskhfDdaLNEd3LkmWRxeAYpCYUZ2eKfMsLvx2d19DjvMtQSPZEhYKaO148VYPHOH8BVQ+A
	XgjI6ocBkQ+5OpL4QoGfdMP2vTsON2W8etlv5flzUvv+pc5PSMa4zv358qYuAxkgD6JvYt
	gwOoCKP71a5vJpSj22WDNKeEPnvOkI15/eggc4EUip0UwceAVf00Az1D+1WlsCfvb7s/zz
	tWdXseId+VlThQbnmfd6ZOligtmgQ71KFjvkl62iiWceA7wMGdju2p3SDqBkdKrWuBs3N4
	PXHqditzrSOOfVzCAcoLonY4TyIBAh0l6Gi80K4YRvaKyJaWgggc40rYiBqANQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lgVx7rvcy7dctsLyiTNa8wQw7fYcZWOdDumam7cDs+U=; b=1Bxyc15Gi+IUL72MSIXvyr4RRY
	bEY9JpDbHfMvo3v3YNlN3Xb4K9+1L0ONdI2qeyxAeD+q8XqsAAxfE9f4YXklj49Z+ZqDZqy0FFpt+
	dOFf1AUpJfQ52HD62Ch7rnyOzWJcYzmrv/p2W6Bw3zcWptCsQGGOFykIwaxjODsIdTCSAZhC7k1zI
	bhiY6PiDC1IHpkKsOWQluiry9uELGotH6bGj6D4RdKNSCQndzU5XG9Bk5TnI7XxpMcjJymmCPt7nC
	YcQnbgj3lTvKYjYYU2D9mSducG5kKn9fWYXcREkWkBg052R5NFJyRjPE0Y31QXCr6Zps24eS+tQIx
	4V32OZlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLF2-00000007QVw-1rxx;
	Tue, 01 Dec 2026 10:37:44 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLEz-00000007QUG-2EKm
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 10:37:43 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C886420101E;
	Tue, 01 Dec 2026 11:37:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=lgVx7rvcy7dctsLyiTNa8wQw7fYcZWOdDumam7cDs+U=;
	b=SbfafuQzEk9NFodOtXcAtVaojZeZb/AKSRfyjITHgDMWzB1A5DvBEnKBCdvKqtt2Q8aV8h
	2ALOua9u52WtPWQ8z84AUv/MDSX83kcBA5WNkYhkOksgwTjuoR2WVq8z6oPBdJgL47DVyF
	OEBaeLbnJ/K7x/HwuJwYluWoJpS2ayabK+daGVDzs0RT8GbNGfV5D0xJ16B+pdXwJ8rKcp
	zslhY3V+7wFIu6L7LkkIjHq7ORNdXSZ2thz2EhZGoTIxJ5vZp+T8BaBqnLoxChAyGR7K+n
	KDmcfPKwsQ2cUH0JxnAZhl9hOvg3/ziW41nfIXMwRjliStqGwVAJ5AeGxiJsOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=lgVx7rvcy7dctsLyiTNa8wQw7fYcZWOdDumam7cDs+U=;
	b=MZgKqin9mLj8nzXH2TPY+OmI6jyuMMg1kX6FrjCq7taJ3hky1ZxLtJCJyYGPnGUFRHXu4t
	fj7oRrOgAuapDOmaS6+6/4XOyF3vbVB+MdLySBGN+BwIzpJPHoU0MDYL/BJkw9fFIQDJ4H
	5fFBc/DQwpS0KdsoxmjPMuvC6cDm6TgcaklbU/9wRZb7bhqEA3uVhM+qKelp8mYaihIrj9
	PhX6hwY8JmY4OENoRjG6E8tHj5TlkXTS/LvrGKbABsMqoBaD5sM4aUvWV5pxrsuehMyDbQ
	6+ms6GuexGqNI/Fn+WxOONuCNyKDetHd7mb98zvsyySrcA+43btpaKIMmUbMZQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.tretter@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796121457; a=rsa-sha256;
	cv=none;
	b=T73y7im9H1eaNFg3Pw4iHg2S/fx3GPmnTdbjWG3g85uhczhWTC/3o912wqCctX5AF5PeSs
	uZX2opVL7t8IZEb9nKvvCPlTcM7gCvZM36BjXcUyE/k6Gc/Bo122yUL+A6pQqoYrubF8Xt
	eCsEOXmj/vqbUeQzd76kz6DkfzlX2GAXqqDPTTS2/QxGK2vtzhXQX1LEd0yFDTquFI5DMM
	UPX6eWvDd5JsztRuIgtob4umVuNUOMEyDlGjAe8M7Mg9dY/HxMxFCbBI9GTKUZFleN55Od
	H5/V1zwjwsOxpgk8ERblyi5iqS8sqT4OnxqOH8lbiuibWu1g98BbLWZuX9vdOg==
Received: from dude05.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::54])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.tretter@pengutronix.de>)
	id 1xYLEv-002LdU-2P;
	Tue, 01 Dec 2026 11:37:37 +0100
From: Michael Tretter <m.tretter@pengutronix.de>
Subject: [PATCH v2 0/2] arm: socfpga: agilex5: add VAB verification for
 SSBL
Date: Tue, 01 Dec 2026 11:37:34 +0100
Message-Id: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAG6jDmsC/42NQQqDMBBFryJZd0qS2hS76j2Ki6iTOCCJZGxQx
 Ls39QRdvgf//V0wJkIWz2oXCTMxxVBAXyrRjzZ4BBoKCy21UVIr4Ni72VuwniZc75DL3m3A3E1
 Qu05Z11irzUOUwpzQ0XrW323hkXiJaTvPsvrZ/7pZgQRZmxs2tTGN7V4zBv9ZUgy0XgcU7XEcX
 04LMRvLAAAA
X-Change-ID: 20261021-socfpga-agilex5-verify-ssbl-4fb1af9aa267
To: Sascha Hauer <s.hauer@pengutronix.de>, 
 BAREBOX <barebox@lists.infradead.org>
Cc: Michael Tretter <m.tretter@pengutronix.de>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_023741_729293_2A42E83D 
X-CRM114-Status: UNSURE (   6.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  If Vendor Authorized Boot (VAB) is enabled on Agilex 5, the
    firmware checks the signature of the first stage loader. If the first stage
    loader loads the second stage (SSBL) from flash, the first stage [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: msgid.link]
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Stat-Signature: sc8tp1mk4hzqug7mnpw73hohnoc4bdzt
X-Spamd-Result: default: False [-60.81 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_MED(-0.60)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::54:received,2a0a:edc0:0:c01:1d::a2:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	FORGED_SENDER(0.00)[m.tretter@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[m.tretter@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 14CDB201BD1

If Vendor Authorized Boot (VAB) is enabled on Agilex 5, the firmware
checks the signature of the first stage loader. If the first stage
loader loads the second stage (SSBL) from flash, the first stage loader
is then responsible for checking the authenticity of the SSBL.

Add support for verifying a certificate that is attached to an SSBL and
rejecting an SSBL with an invalid certificate if VAB is enabled.

Signed-off-by: Michael Tretter <m.tretter@pengutronix.de>
---
Changes in v2:
- Skip checksum verification with dummy cert in authentication bypass mode
- Fix checkpatch warning about flexible array members
- Link to v1: https://patch.msgid.link/20261021-socfpga-agilex5-verify-ssbl-v1-0-0463e94669ab@pengutronix.de

---
Michael Tretter (2):
      arm: socfpga: mailbox_s10: add certificate validation
      arm: socfpga: agilex5: add SSBL verification

 arch/arm/mach-socfpga/agilex5-xload.c | 157 ++++++++++++++++++++++++++++++++++
 arch/arm/mach-socfpga/mailbox_s10.c   |  53 ++++++++++++
 include/mach/socfpga/mailbox_s10.h    |   2 +
 3 files changed, 212 insertions(+)
---
base-commit: 2cdf9539292f7f76b8d8b241913f6eebc3041324
change-id: 20261021-socfpga-agilex5-verify-ssbl-4fb1af9aa267

Best regards,
-- 
Michael Tretter <m.tretter@pengutronix.de>



