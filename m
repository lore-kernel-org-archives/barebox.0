Delivery-date: Wed, 09 Dec 2026 14:45:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHzD-000BLI-0l
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:45:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 10D1B202155
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:45:35 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IRK52Lmx;
	dkim=fail ("headers rsa verify failed") header.d=pengutronix.de header.s=20260414 header.b=anOlsj0K;
	dmarc=none;
	arc=reject ("signature check failed: fail, {[1] = sig:pengutronix.de:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823935;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=wMhSFCHiXKxJ6402twvriOPxRzebi7K9xNiLwebVEqc=;
	b=FHFMx4eKFrUrctHs3JCTAZDOUDU0MGUda7xubeEX13aK8VQuiZnXkhCbwrBMEy/f67uzxj
	rqT9DwK/tlLKajZ5WGC3PjLfUicFNSve3kyJdsnKeGY4eP9hLCM0duWDK7COmtPEecea3D
	FbJsEu0yUDliTGw4DPMKlVvJrpNxuT+eC5fAgqQzYDuNEHN/1iRgxdGkoxZzNVWfq+Xgro
	BZSC7tll1X0BPf+YSb6QxBKpmeAnHIhkVeehOe3XwNBZZAyhPgKjqzprxZHagfJxzXTK17
	akxee/KUQpvTkJhE4k2RbwPyXXr9uF4dvB5smaby6EkXXO9SB0FHHvwLPiaKXw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IRK52Lmx;
	dkim=fail ("headers rsa verify failed") header.d=pengutronix.de header.s=20260414 header.b=anOlsj0K;
	dmarc=none;
	arc=reject ("signature check failed: fail, {[1] = sig:pengutronix.de:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796823935; a=rsa-sha256;
	cv=fail;
	b=PEUt5Vq/5rTbcEE/DGhcAy+wLcHfCU14Pw00L92/1GQA24c9PX0jip95pSNAKlMlZKifx0
	EUZdPkKBQYfFqrTZvV3ysBAZNPY/bsXPUs823ajlDsFEFnntUKv10j0xLJtvYYMVf9s+eS
	xSKgDQfxfKuyw7Ib5yktHu2N40PPtow7WifEmhEOJpQ9IkuxVdWgH+ToY4yB6+DYUY8S6G
	N4cbjjOfyWCAPjLfNRbSGQEOZVTM/MXfk6sLODVjiL/e7+dd9JhqmSrmMCSojTjM9LEG8g
	1NMyiSMdI6MsOfWw81aKs3DOiBZigCytGRpVfxzPLlFyfNdfqwpL2Bobx1DWMA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wMhSFCHiXKxJ6402twvriOPxRzebi7K9xNiLwebVEqc=; b=IRK52Lmxqadg3IDzwLiPAvFP9w
	45HF+Qoi7Opkoyd98jWMmMAS1cDJiPrtwR2vyW+r8XdMjtNBmwp2/QrGq972WEPrZELTzX3yTsbQ1
	RdHdaMVR71m99yzozr96CraK0Z8zMnox9EAUHWIEUGOpbs+IsHREVDg5xymdkIskaHSg3NAhcRpqy
	wp2rIZ+RKF06vRb05jobcSZ3mYmD5Iy4uvyq/Z1iXGgClnJVKIijRpYyszhPH2Nv7NrjyiFWE6j7o
	1F4rFhntu4PeVARAKqMcCqMfnxzTB6X4r8uhnaeAvGH8PLPOCyFJfgrmmVgvvHF/cParWJ04IPms4
	LBuUYWBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHyL-0000000CAaG-1yfs;
	Wed, 09 Dec 2026 13:44:41 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHyG-0000000CAZO-3H4o
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:44:39 +0000
Received: from dharma.fritz.box (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2174C205BEC;
	Wed, 09 Dec 2026 14:44:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823875;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wMhSFCHiXKxJ6402twvriOPxRzebi7K9xNiLwebVEqc=;
	b=anOlsj0KjPrXqNKRdAQNEWuQ4Z1fy6Ob7OWRwyCaE+9zf/xLYfc+2exsSzMrEriMWlbjFN
	j3hts/LSJo5RfVhW6y86HyOeAuc6TE4KKtQrOLaMEVp7aOf6GMCnclAOCkC5mjLDNRlVkF
	eQLqjP9qBQu+ITqq2OqNJ+Pgr1+PtyhRFZa+iwrMIPMwpPCa1yqOc02HP9ky3KZ9pHrzIL
	VyYCquLbyYf9nHzVUjxdJFO+Hs142IxD9I6wVypRJdKitF+YWw8/lRrX0PmpGndMminlxn
	IbQChZSg5/4FNdTn6axCWH113sUYR3/iCyAQpJ8t+dyRR75ggrMs0DFX50gFbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823875;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wMhSFCHiXKxJ6402twvriOPxRzebi7K9xNiLwebVEqc=;
	b=Wn3KedsT3ShgVEecZ9vte6iqhWL7hfg96173GriHHMEaJhJV4JYDZJ+0BwNeWxl39dRw5D
	flNQczLsduYOiJDbT9X/y5uRzs1/EE7r+uhtXFVe1BoquE7OeCY2xHZ4ZgMMNLz/Afzh8I
	zRhwTVdNZCwNVsHTbK/BP3mVQSIPnih/hguhSr0kawjnCMU3STUkEONkHpuHu+AK9i8KsJ
	VxaxMl+D1Pfg7F5EzeeNU9F5h0iCtHjOd1O/lEGUtd71aR50zTYdqIQK1wQ0vlLtZw/XA2
	/quxPfgUs9isAiKUK9DHPl24tEtgbACCmUopMC4C3kFe+swmX3RanScIKAIIqA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796823875; a=rsa-sha256;
	cv=none;
	b=E5eKH650YCXOS00W4+VI7yzNsZAM06O5o2nqYqqaXUjBmNl4MYnLiGeA8wbvUyCoeuc4bs
	27afKmvWig8xvmiEi2c65v3mP3yDcShsrDnQNtgTU+jrZKAvTfnKsXKdy1ZflcIQ4e+mIE
	KGUDWQYkgImXXRcz1ogpv3NxJK+2hMBqo+SuqHDiYm1op/SQW4CQ74F2oBgfBdISfNjK/1
	3j5A3HVzRBxLdYhPJZ+Q5FfUIHG0RFWS5pRzpGiMY2JVFczTaHhMqq+g0B3A/hJhj/NXXF
	aBBqT35kX6Ho6AuK66wV2H9Y3wJhVXaaiUBlJG0fwx05dXppq7QVSNX8HplnAw==
From: Sascha Hauer <s.hauer@pengutronix.de>
To: Barebox List <barebox@lists.infradead.org>
Subject: [PATCH] ARM: rockchip_v8_defconfig: enable Rockchip SPI controller
Date: Wed,  9 Dec 2026 14:44:33 +0100
Message-ID: <20261209134433.2755073-1-s.hauer@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054436_965369_4A97E0DB 
X-CRM114-Status: UNSURE (   6.23  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Radxa ROCK 5B/5T needs it to talk to its RK806 PMIC. Signed-off-by:
    Sascha Hauer <s.hauer@pengutronix.de> --- arch/arm/configs/rockchip_v8_defconfig
    | 1 + 1 file changed, 1 insertion(+) diff --git a/arch/arm/configs/rockchip_v8_defconfig
    b/arch/arm/configs/rockchip_v8_defconfig index ef2951d133..d37def482f 100644
    --- a/arch/arm/configs/rockchip_v8_defconfig +++ b/arch/arm/configs/roc [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Queue-Id: 10D1B202155
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-58.91 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_REJECT(1.00)[signature check failed: fail, {[1] = sig:pengutronix.de:reject}];
	MID_CONTAINS_FROM(1.00)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DMARC_NA(0.00)[pengutronix.de];
	DKIM_MIXED(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_ALL(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:-];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	R_DKIM_REJECT(0.00)[pengutronix.de:s=20260414];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: zqsny39xekhanxdoios6g145ir3dq4t6

The Radxa ROCK 5B/5T needs it to talk to its RK806 PMIC.

Signed-off-by: Sascha Hauer <s.hauer@pengutronix.de>
---
 arch/arm/configs/rockchip_v8_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/configs/rockchip_v8_defconfig b/arch/arm/configs/rockchip_v8_defconfig
index ef2951d133..d37def482f 100644
--- a/arch/arm/configs/rockchip_v8_defconfig
+++ b/arch/arm/configs/rockchip_v8_defconfig
@@ -111,6 +111,7 @@ CONFIG_NET_USB_ASIX=y
 CONFIG_USB_NET_AX88179_178A=y
 CONFIG_NET_USB_SMSC95XX=y
 CONFIG_NET_USB_RTL8152=y
+CONFIG_SPI_ROCKCHIP=y
 CONFIG_I2C=y
 CONFIG_I2C_GPIO=y
 CONFIG_I2C_RK3X=y
-- 
2.47.3



