Delivery-date: Mon, 30 Nov 2026 14:26:39 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xY1Ox-004slf-1v
	for lore@lore.pengutronix.de;
	Mon, 30 Nov 2026 14:26:39 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0AF75201010
	for <lore@pengutronix.de>; Mon, 30 Nov 2026 14:26:39 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="xn/A21gx";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=EG7IAEOE;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796045199;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=QiSlfe864TY9yUkSEaAWw3lP3i4PLjM6bYwlFIv5fas=;
	b=OndLim17qTfpC2eQjffpBqtDWsoDeTtN+mIL6xUXiKRrKaibWOlpFotUTcLZJX+uB1wcMm
	UUb50NAXCraW8BypSKp3WI421akOwWSIEU6OI+wa1T6sOi4CArFvDNSUlCYHcUXZW9oTlm
	raBM2pJEuqGC3NgXOEoERmMbAtGF3ZN8eHlMqkUIxMo3Y0M9u730Q6FLkv40Pe3GIpDc87
	gsxzVNO6BpAO0+9lAd8shAcYCF0ZUhS8VCuUOszL6CKZnyxOMSlY2geJgENtDbNZdzNfbu
	sC4Dp96+mAqgFrdIDm99I1hF+pexyZd97DgbMcarjXnTNx0+hWCReiAr13p9Xw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="xn/A21gx";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=EG7IAEOE;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796045199; a=rsa-sha256;
	cv=pass;
	b=WaLmaO7u8kEb2F07EpTL89VcQF2mM4YwL2kahf+yG6i3xXdZw1ASScxp43Larumu92qOmn
	OpN2MBerLMqI7d9htCGKhPqeu6XQitT/Lq23lyxJDdR5JOlq+VnngvsflqjBdkCfzSZ1Rk
	KZUB7lLigb/62412VCHfI80mpxLsp841SVwwbyxBH6oqMEecTr2gysO71ZwhFJ4yOawXtn
	iX+L/JRgH7dpJf6E2c927oNpsEAoEnf1Ljdfptx/GNIen6je8v/YXS0rVFulMguypplIBp
	EAQLgL69iCOrxTlSQpF+9FfX6SdrFNDd3HdgjPXHktjLcLSNJn5rgtkt3RgPzQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QiSlfe864TY9yUkSEaAWw3lP3i4PLjM6bYwlFIv5fas=; b=xn/A21gx6u9t1bqrMHAQES1v1K
	NHBAVa7ikBCvcZ0S8ZFAycBR5vRJSCymVcAzy0XK5JCWne3LSr+siByVeRNIUnR6An4fytaKHHG6R
	ysp3KdIHPGu6fQhtpW3G8q1ZSUcYLUxyVxYzgedXRJdxsQNgjYpKo0IkucYlgTTr04Rxk5orWUj6r
	BRLiXmm/9gLIpKP6LTIh7L/fKjiOweAAA9SeIgW7X3aaeIM00sAOgjqUYCC0yVuoHCzAPGD5zYBwL
	6296LAn7SuCz29Yle6/4VIFuKwAyhoIIYmapzkefJPT7QvIOfl6q97qmWjtvJRP4nNRfDQNlPqXG5
	T3ch2o/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Ng-00000004hPj-1Um6;
	Mon, 30 Nov 2026 13:25:20 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Nc-00000004hKk-3qRb
	for barebox@lists.infradead.org;
	Mon, 30 Nov 2026 13:25:18 +0000
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 625FC202607;
	Mon, 30 Nov 2026 14:25:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796045112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=QiSlfe864TY9yUkSEaAWw3lP3i4PLjM6bYwlFIv5fas=;
	b=EG7IAEOEmxkUVhSWk5YOjkKE50KvFV31/mXbzdtDfhs+GE7fjT6RmCGsPMVqW4ypUaYRR7
	tiEyB0niifcDiNoUetZcK7vphawePivyWjsJc9Ev2aZG/mJ9vsi2q2U997O/jlz8wYOHDV
	V9Duz28fSHnveTLH47S7ASQCl4iQAf/Qkie/Bd8EEOM60bQeUMyquVs2bPxf6SAhjoG2Uw
	a7ZX39Grma29TDi/zdCha3GHq2oys3qaSKoz/atQTyUArwL0PM7y07xZcgQSB7wP1OqrIx
	i050Qv+xuAbWqJzEo9vwiUYBs0j61fj4DfPK4q1SshO1PgRljX5w2aSVV1fN+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796045112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=QiSlfe864TY9yUkSEaAWw3lP3i4PLjM6bYwlFIv5fas=;
	b=HgYrvf+PMsO8efXlzoU41RKUeXqDujqT7RzwLRFOB40f+jLNTMKh+NtuNvGZghOP1xDiCW
	V3csbBzkiQtevUoH8Jw1ke/4IJKAK8f+IcQ7KPAacSJ12ygTH+9zGwyI2zN79nkvYBKDjv
	qThhnxyJs14YH42RlmHKZmGr1HcFHDqQgnGPkuNEWVAMvkzO0+TXbPSuZP5rlIHK8yvnb+
	M6x6jPu5s3Q1NoCI6rHQAJR6Xlg8UNUh00wwrFdYMiSP8R5nNh8uKfvnlPIBtVvAynOc6r
	6DSj/KhIL1qt8TwlqW9I6WftW/IS8MuHU0KxhbmxVYShM29p5WT79kCwRZq/JA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796045112; a=rsa-sha256;
	cv=none;
	b=aFNpufQVzomXi4CgcqTVEMIX9vWimaqeiLpKgY4PloJvONDA4U0rk5JtmLuVy1we7O4Zej
	2ut+/kAx+AEHfR1JRv1+Q/X1CK6NKJkVLklMzhMskKzJX5pr99MOOp4gg9FHYs+uP+EHoi
	AY5/UjOTLhKypCZfffYukcutGMdA+PYSwtEx+/1Ze6Eq1aIz+qSbwOqVMfKT4x6xkC/jtt
	j3LSaXD8cT/A77RCuNCjFXIwu58nbhvn5tZBmn5M9nmNY+gcUL45dkB+z68OJ/u/Sjv+gx
	hKWw4rM3wY6NYBpFm3AjKVz4J26Aww/K2tUuP98gpM33Fim7FTsPa9PVqW8FTA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id 4D15F3807E5; Mon, 30 Nov 2026 14:25:12 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Roland Hieber <rhi@pengutronix.de>
Subject: [PATCH] ARM: i.MX6: support HABv4 Fast Authentication
Date: Mon, 30 Nov 2026 14:25:01 +0100
Message-ID: <20261130132508.455855-1-rhi@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_052517_228029_30AD988E 
X-CRM114-Status: UNSURE (   8.11  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Recent i.MX6 silicon revisions contain HAB ≥ v4.1.2 and
   therefore support Fast Authentication (refer to NXP AN4581 Appendix A for
   a mapping of ROM revisions to HAB versions), but the i.MX6 flash hea [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Stat-Signature: e9sxy663bqwdc4acso3dhs3ape8oonfq
X-Spamd-Result: default: False [-59.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	MID_CONTAINS_FROM(1.00)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	DMARC_NA(0.00)[pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[rhi@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 0AF75201010

Recent i.MX6 silicon revisions contain HAB ≥ v4.1.2 and therefore
support Fast Authentication (refer to NXP AN4581 Appendix A for a
mapping of ROM revisions to HAB versions), but the i.MX6 flash header
template didn't set up Fast Auth yet. Do the same for i.MX6 as commit
086d01264d9a (2026-05-18, "ARM: i.MX: add support for fast
authentication") did for i.MX8.

Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
 include/mach/imx/habv4-imx6-gencsf-template.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/include/mach/imx/habv4-imx6-gencsf-template.h b/include/mach/imx/habv4-imx6-gencsf-template.h
index c24bf84b851d..a48c4686b79e 100644
--- a/include/mach/imx/habv4-imx6-gencsf-template.h
+++ b/include/mach/imx/habv4-imx6-gencsf-template.h
@@ -27,9 +27,14 @@ hab File = CONFIG_HABV4_TABLE_BIN
 hab # SRK index within SRK-Table 0..3
 hab Source index = CONFIG_HABV4_SRK_INDEX
 
+#if defined(CONFIG_HABV4_FAST_AUTH)
+hab [Install NOCAK]
+hab File = CONFIG_HABV4_SRK_CRT_PEM
+#else
 hab [Install CSFK]
 /* target key index in keystore 1 */
 hab File = CONFIG_HABV4_CSF_CRT_PEM
+#endif
 
 hab [Authenticate CSF]
 
@@ -46,12 +51,14 @@ hab Features = FIELD RETURN
 hab UID = HABV4_CSF_UNLOCK_UID
 #endif
 
+#if !defined(CONFIG_HABV4_FAST_AUTH)
 hab [Install Key]
 /* verification key index in key store (0, 2...4) */
 hab Verification index = 0
 /* target key index in key store (2...4) */
 hab Target index = 2
 hab File = CONFIG_HABV4_IMG_CRT_PEM
+#endif
 
 hab [Authenticate Data]
 /* verification key index in key store (2...4) */
-- 
2.47.3



