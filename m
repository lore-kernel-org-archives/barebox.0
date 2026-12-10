Delivery-date: Thu, 10 Dec 2026 13:43:17 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbdUT-000Vu5-2z
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 13:43:17 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 63543205C5D
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 13:43:17 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Pi8tiuYM;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=aK6m7mWJ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796906597;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=S1n4yWwv5rc+7R5wCA5omm0z90kUo7ulpszKuc4XJKA=;
	b=WUhWJLKYSMfMoWDIk4aws6crkzJR96Do2u97u84LMnmAstg453feQ0oTfaK7WeX15O16U9
	c8vYjhHsNqiBCuYxFS6E00N3Eh3QlsHKM3q82mXJe1r2jQ9klikSler2L3MJQE2KEVRKud
	abXqcbBI7/WMAvA539W+/Y6dJo1Bq3NnTKybL5TOdvZAS7ux7RVPkxWl0ji8UpBunjocPN
	wSHYUyKqU3rx8THRs8NTWujswZYDzRNkcGTWF7mMk5Hxt1q18L7Tg5ZdZkKL+8FNmvLptk
	EDTuZkuUOeTn78UZyrVAQ3avWOu+kKYN4G2Y6rT2Y4Xs43j7DfEw4PkIhzhAPg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Pi8tiuYM;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=aK6m7mWJ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796906597; a=rsa-sha256;
	cv=pass;
	b=aWxl0rpmRken2d2SERA9v588ZDFfUp4gEG027y+OfmxeLzTpueybMvRF+ZLYLuU5XeyE6N
	unQNP0JAF3o44/obY8zzAe2uNJcO2K76siPOmhrjpWK6/RlmVppNFu5RxpNgMi+IuBqebf
	KMKGFpq9B3KFkQwZwFJ2BrN+5ihJvdCbYvjhuGEUcv1eAcej6cFKGpzAnSgCYgqEJ4/bUb
	MMww1WMXYmK+HJEW1oklgLo0QP+WtP05J/wq+jHV6JwpiWVteRmeC1y01sSzIzIANd+n2z
	woG7WuAor4aMYmguX873+BefW3VaZ9j8xqUkLX8oR34jPvvuAmSJ6zL4/040oQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S1n4yWwv5rc+7R5wCA5omm0z90kUo7ulpszKuc4XJKA=; b=Pi8tiuYM9ame48
	sB/cr31WEzoCtqOuEJXAdnQsyFSi43A2/fYJXbLpALcNs5ND8FF/EEvHMfOWx8Q0NJjWqlZ3jChbJ
	LsDHLdE+xkZiSf6oAHOhJlfcrZsCWo0/n3XaLdooQYXFzp91XXFg9VViDMC8Xz8tx7p5DkDsZOgiV
	MsMV6SkLOuNaN7XhinXctLCGrg54pJCSw6ik1oN0EAbF6jcjLf74pa/fblfHJuj1K8kPrV+8MYUFi
	seKdV6VTTyZNTn9VgvGjJtPOeaRZ06bsvHr8mm/9Dvx5003MltBejiyzaWxSA/KXJuGMO1kHvuKQT
	yER5W80zZb38L+4rRIKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHq-0000000Ejab-1HuU;
	Thu, 10 Dec 2026 11:26:10 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjTz-3D81
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:08 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8D2BF205C76;
	Thu, 10 Dec 2026 12:25:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S1n4yWwv5rc+7R5wCA5omm0z90kUo7ulpszKuc4XJKA=;
	b=aK6m7mWJCenq1MWibiIJME/0NbMYr8iEQdqt/cLDUSA4eCfHa8feOd98aAcGt7aAndk8e2
	dN0dLMEvi8CuPaP9E092a6ejIjeaXS1o1vQJX8PaQgouE83mqQo2kdkgGau1WdX9kyYqJQ
	Y6yGI5g5Fb8Yi/aJr858wT0N+NchEacbTmSXA1wDbXgxeRAV27HIq9PJw+b1wbXS2ahgRV
	Kc0WHLPHKp+l34F6+JKOdvBNCcP2k0BtWDdbXNbDBPruobVJ+nO0Sp13irJ34PD/W/PZ/E
	wPvtobelakAzP420zOkCY3lVqhQi6QHGSEP5z1VPyxtjEC3IRsAIwxfn/9xnAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S1n4yWwv5rc+7R5wCA5omm0z90kUo7ulpszKuc4XJKA=;
	b=S9C6j9okhJ6syW3TQWIzcJTx3qZR/NGOckUtjH/EXQEL0kvIbEj0HSCjYXFgi65oePao63
	lNmn05F31zuhshzxlxIO5kXbezXx0t14POQ9oZv2Z4UoJQofW1e8mxMMjX+G1fLp/ScjxK
	G8rpMbD8JmEr23Ol+iD5WEoWrZyN7JCajmkn4RKP9eqiemxPxFh9KihAuNZA55AwG0aLC9
	xFR32QcNVGXjeESaBl0rCwb/D8fgApYIOv0K8uSyhXOLL6KVP+1+78HKf7jPytnp9L2pzi
	cHHY6tsofxPXnL7zHfW+fckaZavvK8PvIExIspN8oMWgsIDFdE4Gp3UxKVYKbw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901959; a=rsa-sha256;
	cv=none;
	b=bXsqL1QMzbrQF6Fpm3HZr25OkVmlS+aC8EAomV7Z2fd6CrMeMcR/aQ2GlwxyBoF8omRfo0
	mKbfCXlkQv/tmMtqYdO/UOZnECvJP/a5lE94xjI6Lp9PB3faR13lw3i+EnCCmubSq/4mlJ
	XLEd6lRLdk+yZu7KoNjDI17E6SCkcV38t7hfmtbB1qUhkFmhucvLMLESB1GiEW2/gbqr2P
	dA3LJ+C6p9dMpQ4aX1z/F+NegrAiflCXGyw6nxzrTZ6sH4qF5qiiI9emviDwYhUnTaxEv5
	NaLaHQcWbEUqhtoDQGnmVMx2XRhi5dK7KxIzE3WUETOV6HllWCj6YQ/0+qI5Tw==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:32 +0100
Subject: [PATCH 12/12] ARM: configs: socfpga: enable the PBL console
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-12-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=842;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=8uUI8JQUC1jCsJUxFqoV9z6ZYFxodjWxGLpNs0BvLug=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj+vcrjn35Q4tdWTcJOVt9u5MlsSVm8avn5zJiw722
 MPyyFSgo5SFQYyLQVZMkUVlYQWfqMcHz8hpIlwwc1iZQIYwcHEKwESu5DEyrP/QsjT93xKDa/86
 OO8nLZhzn+ct94eevjMczIyJk/+/+M7wh2/BdpnShF3semZfWWYnMjWycEWWZMsEnpDZobPlcOM
 sfgA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032606_001915_029498BB 
X-CRM114-Status: UNSURE (   5.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Let the Cyclone5 preloader print where it loads barebox from
    and why it fails, without DEBUG_LL. This makes the preloader about 3.8 KiB
    larger, which leaves 5.3 KiB of the 60 KiB the boot ROM loads fo [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 63543205C5D
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 699gydehf9xgkf79m9117eraafmbe4ti

Let the Cyclone5 preloader print where it loads barebox from and why it
fails, without DEBUG_LL. This makes the preloader about 3.8 KiB larger,
which leaves 5.3 KiB of the 60 KiB the boot ROM loads for the stack.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/arm/configs/socfpga_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/configs/socfpga_defconfig b/arch/arm/configs/socfpga_defconfig
index bd57a59e46..cfc8978d02 100644
--- a/arch/arm/configs/socfpga_defconfig
+++ b/arch/arm/configs/socfpga_defconfig
@@ -23,6 +23,7 @@ CONFIG_BOOTM_VERBOSE=y
 CONFIG_BOOTM_INITRD=y
 CONFIG_IMD=y
 CONFIG_CONSOLE_ACTIVATE_NONE=y
+CONFIG_PBL_CONSOLE=y
 CONFIG_DEFAULT_ENVIRONMENT_GENERIC_NEW=y
 CONFIG_LONGHELP=y
 CONFIG_CMD_IOMEM=y

-- 
2.56.0



