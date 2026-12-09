Delivery-date: Wed, 09 Dec 2026 15:40:34 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbIqQ-000C7Y-2N
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 15:40:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 322FF205BF7
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 15:40:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=JBWn6quD;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dUqRaMvG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796827234;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=sEynCJ/8QU+JPmsuL6ymS8IFNMEtfyD7dBKiBerLYAU=;
	b=Gzalx9h3jwWsU4MeFOBl7YgoNibbVkAgE7zZdHzn64hBEMfPzgzru8Ac+6whfNY9u5vxp5
	GBvlVBEt8LJxi4XKs5zrU11CBGxSWXRJP3Bndio9qTWkXH65I94wy9jrdEsxqtUfd54hGx
	E2flGK0nNdBzxnHKoFM2Z/rIgameCv7rGQDbFoSDBjbxmr26Q4LzrczMl7zrIwZWeNKGZw
	+OzwZ1kxvGl6IpTbReTOudV2gQjlj8o+rNbu8lktnASFuvBZ7b9ErpZWWJtpvZpUYPw6Kh
	lHHcIUWXTULYlWggII2AeJNsN3TFA0cOQQYUjbU35DkNlTF4enYOOmkdXab+pw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=JBWn6quD;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dUqRaMvG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796827234; a=rsa-sha256;
	cv=none;
	b=SRPlryC6gsxSIjRy9GUYSoZZnW5/dk4TYed8r8RX+sXcXHF3ShtbxAJmkUJfhqcduqFIpG
	zL5s3aTQfgtGkCqIAALOTK3nDORgnf9F2lCb4Ocusk2Ou4og9RMsW8XLL3AGh3Xn1hIeRo
	ASQtRv0I1L7QYjEJisa5at4vvrf0wR1l6gfL5BXVBQOQKBRu1xq37viccHTsOHvW0XEQFR
	lUr0CUbKSv6TnWAjssaLH9tInHHrvWrss3r39r+NV8uDBqEwMTrGFfxq+xrBUkZ6Mp7RlP
	YpnerCW5g+2lsZkUGLXWpoR+7j5zN+rTyl2mO858Uzl6SxHf69GBDH6Tb0kjQw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sEynCJ/8QU+JPmsuL6ymS8IFNMEtfyD7dBKiBerLYAU=; b=JBWn6quD/2qhqUXQbFKFGQ3yda
	QuhJSlCp66YG3TKuQuWvqZ1SCCSfSypNl/FopZbUGpwsTdWqAuo60vg/zwF4C0yOr7usNFclqTYnb
	gi56/fUbi8poENQT2jvNFQVRnReJMIzvZ2ZdkCIagB4YvAW/oCzDHU2kgn4NeH5IGblUYZYGEfZQS
	DPFOxAhOEeXyYEBfaKhiGTEaoc5/JUOdZx5CcwqWvKmfSyQCFcBtKYSiaryqQ0jv27e7k2JYNPANx
	P9XViKzxiq+bduR8U1TE2cbNw/P8ekXwkKfVYnD1kkJFlMWp70BMNZ3T+n5nFbaQHpuWG5Vh3ZZ+X
	n5Thz20Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIpH-0000000CJDb-1rga;
	Wed, 09 Dec 2026 14:39:23 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIpF-0000000CJD6-1SO9
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 14:39:22 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so9502381fa.3
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 06:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827158; x=1797431958; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEynCJ/8QU+JPmsuL6ymS8IFNMEtfyD7dBKiBerLYAU=;
        b=dUqRaMvGSJ+9PB0RK3ghs/M+5FsZaT7Xq26iD8ucTT3M5KFZXVAi4sSx8VpfEBAJ6p
         NCiQZj6KTWv7nk6fvFHUyovi5RWQZhU942P5Qq4fgpsvlMKkAGaVhRDXbIIT0O+WatfJ
         8pMh4WOOPo+SPbOUEzmrcnNlntLb3WmyoVg4eLSg2T6/DumFQvLSC2dY18MPwNi2+xr2
         VsrMvZJLaKHogGdNwBf/XvqV2MiH0noX12bX2z0MYmlw0I6n7ZTBVRQFGxTuHfMh/8lW
         rJYcBl21+Qcx+PVBU0+k7uhZoE3AMJRcC3Y1SuT9IkTGi33gdbvguMo9VGDj/+ScACZK
         1fzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827158; x=1797431958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEynCJ/8QU+JPmsuL6ymS8IFNMEtfyD7dBKiBerLYAU=;
        b=XDpRxo+8vuf8NH8OXRi7eS9rxGlAeS4iRRWWeugKgAp1VuY9ZUduMYL2tM3WQ5mOG7
         3ZSIRoIQawcoECiQ1Rx8h9MKTLh9jGYye/UUZgr44li+rWV0JFWbRSOi1L96EMNmmOHn
         jonCmfYqIPIcyRUmg27k0zp1AAgsG2aomFnABXHbOQQsc/OT46utaLBUGwDXBU4On3ZM
         kwATlt5Xc3tpFqnrViIegQbQoRYBtqkSnBd26An1f1oqMWCX5RcZZAZLWliUHdw4028V
         dt3/u7vcjZNRM6alilO7jKpDbgfNoTneV+mfgzNHQWtCaG+TAaJ6m0eLeGs+Q3xAZPW6
         fcNg==
X-Gm-Message-State: AB4q+uE8eC9imIo3fBV3ewpZXXkLzmUKWBDdavbMSNzNibpbga3WvXHW
	mWhfOByrlh2KzvlpSF4PwD2/6LB6JKV0d7L4mg9lLeTs+nQ2JFkmo5LWO2asQRPL
X-Gm-Gg: AZFdTZcFphYc3ru/fbwQPujmV0S7/iot8CC3M9Yv1JFZmGBiwOFWwqzyXMaafT8Chf2
	5swIlbGY7Rj4OtyvphDEqoiUWrg/+VCM3njOWaNHNXm1PdMwXBTcnDbTvVcXxgKGJoXsm6vl8lf
	Os9e4+SjnRkf9cdXGrOrXuznyGoPRseHI/JzzzRrXBW9lPQT/46aatTDTwEWEEU7faLVE8dgavc
	wzfx8/7evdraYNl6YyHWPTUsVNP69nufexKld1VBrwaXyuzFCRHqeVxztK98eYkt1e8/6AuFbb+
	H3EW+5Cu+PmveRoo3Yc8SSD/TlyikUcotE7AXMR3pRpogVWHI7BJG9JVCjRRo058luS/Eur33zx
	h2uQOaPXVoNNpD8eeZG7Fc2ZcOB2V2x3Havolyi2slm7JAJMf/iDAK2WBXddI03eQjmhTV/VOFn
	qzQ8yziyr+uTa9aBb3Nn81TdAN1ouT/k7SbxcSX4NfaCAZbFPqJSIRjaR/f3S/jQenoUqIPD9x5
	PQAwV1YKp1e3kwRhXR5jZ0FrsHBVI1zoUl+Vq5zSAAHt8wGO+O/G3TXAINdDmCihATw/Vmn199N
	ctmj54siANzURF5HYtE+1fJykg2fBNT14w==
X-Received: by 2002:a05:651c:a142:b0:3b0:1847:4c7b with SMTP id 38308e7fff4ca-3b0447bd3cfmr7675801fa.9.1796827157459;
        Wed, 09 Dec 2026 06:39:17 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm4773431fa.13.2026.12.09.06.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:39:16 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/3] mux: make the multiplexer framework user-visible
Date: Wed,  9 Dec 2026 17:39:06 +0300
Message-ID: <20261209143908.2627395-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063921_394762_C3D4C723 
X-CRM114-Status: UNSURE (   9.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The multiplexer framework is a hidden symbol: it has no prompt
    unless COMPILE_TEST is enabled, so the framework and the drivers that depend
    on it cannot be selected in a normal configuration. Give it a real prompt
    and a help text. The help text also mentions that the mux core is reachable
    from the shell through the .state and .idle parameters of the registered
   controllers, which is the onl [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:229 listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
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
X-Rspamd-Queue-Id: 322FF205BF7
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::229:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: oqwkqx38grz8fdn5fget9o43ufk553y4

The multiplexer framework is a hidden symbol: it has no prompt unless
COMPILE_TEST is enabled, so the framework and the drivers that depend
on it cannot be selected in a normal configuration.

Give it a real prompt and a help text. The help text also mentions that
the mux core is reachable from the shell through the .state and .idle
parameters of the registered controllers, which is the only interface
barebox currently offers for it.

This makes the framework selectable, it does not enable it anywhere.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mux/Kconfig | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mux/Kconfig b/drivers/mux/Kconfig
index c68f1d4130..5a23806d0b 100644
--- a/drivers/mux/Kconfig
+++ b/drivers/mux/Kconfig
@@ -4,8 +4,15 @@
 #
 
 config MULTIPLEXER
-	tristate
-	prompt "Multiplexer driver support" if COMPILE_TEST
+	tristate "Multiplexer driver support"
+	help
+	  This framework is designed to abstract multiplexer handling for
+	  devices via various GPIO- or specific multiplexer controller chips.
+
+	  The mux core is also reachable from the shell through the .state
+	  and .idle parameters of the registered mux controllers.
+
+	  If unsure, say no.
 
 menu "Multiplexer drivers"
 	depends on MULTIPLEXER
-- 
2.54.0



