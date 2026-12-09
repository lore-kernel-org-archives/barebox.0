Delivery-date: Wed, 09 Dec 2026 14:45:19 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHyx-000BKc-1G
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:45:19 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3BA4F200207
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:45:19 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ELsuY62r;
	dkim=fail ("headers rsa verify failed") header.d=pengutronix.de header.s=20260414 header.b=cIF+7IFB;
	dmarc=none;
	arc=reject ("signature check failed: fail, {[1] = sig:pengutronix.de:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823919;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=;
	b=KHMvatCW6JC9kjd5pJw+UqRdrJra3pWx9YoMRKTGHaEQks2f/yrVFrog7aFrCbeDNXZ6Z1
	QwbHH8a5kfCVEONJ/Ia0TUA8EDUNm6ojaEMcwKUIJwyuGkjCAjuTL/+Iaepm9QnVl/JW69
	BzJ3T85E4JoR/HpS6rtQNnBrEdVMJPpchXnF7MFQGcWW2yjUkaipUNd0dhI9Kac7N0FUG6
	O6EsjphHj6Y9meqW8NhT8J+ny4zFy1dlrUygDvs5LquIa48hDWtscAteWwScGr93HxHsV/
	230wr6naGOJthNIOz3zUkUUMoB1isC7zfD7AGQfAchv7dhTMk0Hlhf3dzypdnQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ELsuY62r;
	dkim=fail ("headers rsa verify failed") header.d=pengutronix.de header.s=20260414 header.b=cIF+7IFB;
	dmarc=none;
	arc=reject ("signature check failed: fail, {[1] = sig:pengutronix.de:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796823919; a=rsa-sha256;
	cv=fail;
	b=YHBrvOUxv4L6rwMPUAPiQLvyYQogpTEOwteX4Dp9HeRuq0fhpQTYB2dXFkgQ7d3LiKk+qP
	DeeP9nb5SknK1s1/h3EgHEsaUpbLX39BGY+pHHh4lTZ/wmE+jTS6hBPdSho0zawP+5vStF
	bEKl9O35wlBL3sd97DaUkiIhjp8pmy3ufpMdldNPGOwwJb4HxE+AXi+lMl/pUK1J31+4dL
	ftB5AkRscHlYud1kq0heZBoJXJDjej8R1jeZp6ZNaCr9wnBJQoiVPos6Ug9hrXXbIUx+GB
	RloJ2RZIa46GlCjQeu7zfQ20Daopix4yTZJDqhnn2eynMY4TmxIJx4+dNU4vyg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=; b=ELsuY62r7B0VbMecG6uwKp1svA
	auy7DZm/G4tN7dZ6X9epVG9mcKnTvCyAa+nd65Ly0433wgpo1Ep3jRRUePsM4+4t0wUgrn0m96mA8
	gIDF1+KS97a5iPR7Cd9MhMRMHrAIpA5kWa27O7sOBuCUg0d3b99wnDS3cMsqm+CML7eQOOHreAM9T
	32n9ZG2njn2z8bVx2VE17OU9rdO7J0v0jt9AvX+wDVenW1LsOZPOyHgXE/vtV6JwwdzOhC6kjf4Y8
	vHBLtiJ6PI0npniaXFPvPDboIFEMeC7OqNT9160EGD7kvFE2U0w/4iI8eV3Q+Vl004haEw3+emgjt
	zvd+E1GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHy8-0000000CAWy-1WFa;
	Wed, 09 Dec 2026 13:44:28 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHy4-0000000CAW4-0LQ5
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:44:25 +0000
Received: from dharma.fritz.box (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1FD73200207;
	Wed, 09 Dec 2026 14:44:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=;
	b=cIF+7IFBfPJSPX783fAPpX2AMY5lKgU/OaQDLXTb/2nR9vEp5Zc23xPMEtu3LVH4Ww9Xzj
	9Ym54FKmnKN5poxXOKo0dH+qL02cL9iQuLXJNas5M4H0Ez/pon9jQBYj7n9wcJYUsb/Iom
	YkHLl1GnGh8Wq4RgvWihCPaby5Xz8Qrmn/h6yIN/iJyg74DqLezBO9tqyNflCuwlw3Z4uT
	qCMV7R8FmhxpsEzO1YhCaGFDLWaQIrpWbj273yHDXXMVyVnQHlyHnoevd1oUi+MsMB/Fm5
	E7iDBeh2rSM1r0e0l5N8IvVkoVo1zpLBPzZtdAt+8t9uisWXjvo3ZEQTnlFq2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=;
	b=PtO7jNVPnjaxN+k9lzePVlKg3tF6cdxfalbx8AvEm0haX6bXKW3/v4TWPpVe8OUhaHav+H
	Yo4PW+WvqTdPNGucJLKGAzv93/MwZu7QlV6v238AjM/nINPNUSwvCTdeplgLChYs/uUlDx
	F0AV38HC4RvMaLDKXQm1qW+ziTGbrTe5MtoEedxuF05sK/gU+pTu1kE5DwrG58CaIgmGmF
	eQPdOhfO/Cd+DDSH1frYV3rcbjObwV5OO4R3IJ8FtS0jIXo5TiW3Q1UsHl4QrOd1qspGvT
	KAD4mxTUsv+5DvI16wbDbjuIQljqCaKG/1UCbWfK8vDykXUxN3uPw+c0gk6laQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796823862; a=rsa-sha256;
	cv=none;
	b=UsQhB7qgfnNqUgFMgFKcV5YtCjlJBuCA4eyrou827GNm0v58hXoNmuKuAmDTGwdoKJZ5AS
	l2vJRqZ8UgraKCsdcmSMCkNLEeIzIWhu/LG1GKewx7Tc2Yd1ubHo3/ry6NCohSIlqi+pJh
	nQMmJ8+DlP4Du/44hZyNu9sfmEvmA3IHWjc03M6VznB1Awniz3oijRSWjAkwSITILVwJ5F
	QU2s9oPxdkZZC+hhhz5pZXxxq8joOptdOrfW9NsQ4iQjHLqvnUb0Gq3PmeWJbZuJJmvD7g
	1RktS3SYu3A6MPslCleiYHGrDz+9xKLfcGLMx2AN6HKmtij56HFmSM+9ump54g==
From: Sascha Hauer <s.hauer@pengutronix.de>
To: Barebox List <barebox@lists.infradead.org>
Subject: [PATCH] ARM: rockchip_v8_defconfig: enable Rockchip SPI controller
Date: Wed,  9 Dec 2026 14:44:19 +0100
Message-ID: <20261209134419.2754789-1-s.hauer@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054424_264485_04B4C24D 
X-CRM114-Status: UNSURE (   6.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Radxa ROCK 5B/5T needs it to talk to its RK806 PMIC. ---
    arch/arm/configs/rockchip_v8_defconfig | 1 + 1 file changed, 1 insertion(+)
    diff --git a/arch/arm/configs/rockchip_v8_defconfig b/arch/arm/configs/rockchip_v8_defconfig
    index ef2951d133..d37def482f 100644 --- a/arch/arm/configs/rockchip_v8_defconfig
    +++ b/arch/arm/configs/roc [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: 3BA4F200207
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-59.01 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_REJECT(1.00)[signature check failed: fail, {[1] = sig:pengutronix.de:reject}];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DKIM_MIXED(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER_MAILLIST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:-];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	R_DKIM_REJECT(0.00)[pengutronix.de:s=20260414];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	TO_DN_ALL(0.00)[];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 6ehhbdhjmms861fs64ozck58s8qycsh8

The Radxa ROCK 5B/5T needs it to talk to its RK806 PMIC.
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



