Delivery-date: Wed, 09 Dec 2026 14:45:12 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHyq-000BK0-0P
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:45:12 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EB5E5200207
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:45:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="X/hbTQha";
	dkim=fail ("headers rsa verify failed") header.d=pengutronix.de header.s=20260414 header.b=Qyn6bEvg;
	dmarc=none;
	arc=reject ("signature check failed: fail, {[1] = sig:pengutronix.de:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823911;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=;
	b=G3FxRQYQoMgTT/F49nnBZ49S5ZSxXyKTbm4x5s+/ztxilcUln+MbL6jjWBNG29sfcpGQDk
	PQiFdsW68Yq4JaSoEkREJOUH0qWd8qoUfUh2QRHSsGDJbmHhzZohvfRiNpBMdJv9Bwr+Uy
	qnnEFP6xhoMNdPu24JaEoKoJN78Vun1ivHpaJ/z4Ys4+s+Zy5nah2weciQmjoFF2U1RP5+
	EcoMGYptKZupm8dpDXNm6d/AT8EJm05L3Kr2FE9lD8wLwI9xVXeY5sZUYw/uQP2AnEjF39
	7xKEOmkvzJ/SkzWSGlv8qWI1/cMLZpNfnuQf4C9RNxmeINO9FP1PDjOXnoJ05A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="X/hbTQha";
	dkim=fail ("headers rsa verify failed") header.d=pengutronix.de header.s=20260414 header.b=Qyn6bEvg;
	dmarc=none;
	arc=reject ("signature check failed: fail, {[1] = sig:pengutronix.de:reject}");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796823911; a=rsa-sha256;
	cv=fail;
	b=R44vnuQqMLMgcyoQSBu9RoksF4ijOntsJenwIACe+eaSVqyDosbrJbwOH3Sph3wbvAz9II
	yEAL/WR350qnxD3DKN/aMDjj0KLUUOu69UfeTOWZ4kxYpCM6pDJw/t78AILlXvmtUGRvRt
	WRSbwzDYWpNct1vkbExtSEafQAIDW3QvcjqJjR3oy69rNtUmYoa8XWWnv592ydsRuhYGmN
	ZPtPwXtEmtJjUE1mAvApX4jcqme1Bjqw4DPzpm/TuCB7JeO9pYR1QeY8m0pgyKRCMxLeaa
	XNMK6D81nSpuNrRm9fuig5XHjmF4Hjo0GbsxzKHzmwtriwX9r4v4d0Qq2NPPGQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=; b=X/hbTQhayhr4qOnSxB92lUvXVG
	5rX8vFoK8Vcrm5PyolbVthKTRInFQjx+a7d8SmabGNT7EHqWmEiMAeM+A3rnDoxTuSyc7sxeG4Kzx
	XXX9KLWfntlAVMdsXPb2r9m4Wy5jfQ6Gj3k7EArYtLfLakLEGID2ixdJxEQq8Jjlmqng//lkJL801
	mEyqKkkuozlIQkrmboASzQ9cWD+n6LPLU3g6Ivzoh4Fx4PiYBb3ywTZIemSOr9PS6/CS4SvraXV53
	xbxrP3TZ6TVnRu2e63Glo3yoJZC1S2fJjFR6aawxvoPGbmtMYMi2tkTB0vGRngG+goPR6iycYdo9w
	D6bJqmDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHxq-0000000CATF-1RBP;
	Wed, 09 Dec 2026 13:44:10 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHxm-0000000CASB-3RPU
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:44:08 +0000
Received: from dharma.fritz.box (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1C554202BA2;
	Wed, 09 Dec 2026 14:44:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=;
	b=Qyn6bEvgUl+GyHfpS+VULJqn3ZUn+rfXRTsHhtH86ph1t0xikgOFuAcIrhQhRYvk23W1dM
	ceZkC+4tw1bXvdvdJeHWBmZLp7oKY9ISIqkWyaPFhWzPf9ytRqMDKdsBOomj+dNlNwq2QS
	IZAAObbNo8L+l0cex+q0jYun+iSk6Y1vlX4vgrxQ0Lji5DpRIGOBs9sUM9GZLZ4114r1x8
	yI4kgFZTwtDFFlDoToL1+RufG3O73a1WzGJqnE5fWMaLwUW57Xr/dZ3xv+xBZjAQajUovp
	TLB3BHPYkuCbz+OyzjPxt1tn/IlGv9QV35DAPcUZmWOuD2OdHqhC5uCxUPFYuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796823843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/DAWyoFIx7wj6jSr2KJecjOwHz9UVyUYA51JUcsot+M=;
	b=XY3ELTza45TAQfKu8mEPIzbKhyjGpaXw7OMwYHvvYOWk5CuEM53DUN+j30i0AM4vkz+ATO
	FqlJ6oHdTmcP/tc7hJU/Y2P8hweK/MTETx2Q5RWdZPRYlTx9fTO2BD4gLsrHHzLvjqUKa3
	diT6wRfgTaUeXcgDep6NmLovzH98pZh7slCm0DHkyzypFR7A4m4BYEpSM0A+l8MOVMnYyG
	yb4GAHmMYez5u4DVgBgNnOrkphs1XQeULPhjY4Upb8zJ/OzG2IfmofdHOVGniNpah8l+1X
	HWliIVXUcopp658t9Ifk+rTOplQh0iQuyPnsYXFSv57Z0UeLRQLAioIIhmFjMw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796823843; a=rsa-sha256;
	cv=none;
	b=Upao9QePtroIVBQZQAaA2pC1jCTK/tA0ZLwTN4d8SLqAZ7q8qFIS208kW7zUeUCcregHOj
	g5ZKOyVr21ludD9KDa2dbUdKTHEuPiCN9ZvNACJrA5Y2sSbnwonxCWjhEELf+9uZQbgKQ2
	KeTKC2vfYf2fcp2AIcJ71ZFm6bAeqWFXy3xpBbT9dxgHfSMIlDaX3T8/1TzXbKPQ0aZua2
	K7cs1IrZOeWZyMMKOE1LEiBnQMJmR8bF/T1Ru9BxslzpxLIBND+kpSGPs0h70bCN4HxIBq
	IHteK8CJw8PMUsSYTAgy5JptbauljSVLwVGAZYz2aFo42GIWMWuw/OCUuFTl5w==
From: Sascha Hauer <s.hauer@pengutronix.de>
To: Barebox List <barebox@lists.infradead.org>
Subject: [PATCH] ARM: rockchip_v8_defconfig: enable Rockchip SPI controller
Date: Wed,  9 Dec 2026 14:43:58 +0100
Message-ID: <20261209134358.2754558-1-s.hauer@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054407_002511_D39BE25A 
X-CRM114-Status: UNSURE (   6.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Rspamd-Queue-Id: EB5E5200207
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



