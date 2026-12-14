Delivery-date: Mon, 14 Dec 2026 15:21:02 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6vG-001uim-0a
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:21:02 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AC6FE20216D
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:21:01 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=FKobcQri;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XAxkvDCY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797258062;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=xO118jBEHalYnRUMVKjuHSB7M+VFTnZF+2nxCFVrDZE=;
	b=EMoMK1MYx3bH2n26x7AR6ZNlCLOiehWIrxAbr8AeWDUu9+jotvpFWrlI5+ZItjMm2kcTqX
	t6OPRttw5DytZmUeN5i+wEzvyoQJ79Uo3BrxaJHTeOPDM9irW91vnP7XcHtMJuHym3UNNk
	wDsAkG/2O+F0363VBOC81Y3LRzOFlyyuzomBgsuAhv+bFAHJCT3DUzGu6kHdBKX3zwNZNj
	tJhbsrwYEJI+iDdin47OzW3mCe97wT+/jqL10g9IbhInq+Vu37RX8jbv9DPa/aCq53nWnV
	FYsVTXbsV/N24Jgqo8GlbNdF3AfvXaeIA3NdwV5ikzqJYlEt7yn/9hdVNs0SGA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=FKobcQri;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XAxkvDCY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797258062; a=rsa-sha256;
	cv=none;
	b=FLhLTI5mCj0hMs+1mDljq7ndena/8d4RUjWoOeq0zwwFzhlE3b01vrP+vD4Z3qmUruxAaq
	5Tw16x2J9YSHKaPNtvgnDWOf/m2vmLsnFgv9BCMEr3S9vQtkAeVnVzoWrAoiXdkmGYmAN4
	cUo9oiSGoYd3lun0Kct+DqXvMo0PyQ/7thhrHNd9nhUHA00gCdBOCG0H5lMurQlPcWN3hF
	NkZoj0PGrjKUKR/Cx1Edm4Nni5WDrDQW9L8tYua/aYse3zt2UavDRWu2zzZ3D7Hud5m46I
	MnRQxa+rKTxl34boMOKlP6KThYmpxzbBvt0h+9k/juE2nj+bAWYFD57Pixk4YQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xO118jBEHalYnRUMVKjuHSB7M+VFTnZF+2nxCFVrDZE=; b=FKobcQriRssfF2
	QRLRULnPA8zrLuOnEaFHw3qq1QkBdAHj7T6moQTJG4zfeUp2PQlnpgTzjq7ksZvd+nqaAGUuYXx45
	rK+VnbgeqdMVP6DfaL1cufMHVQOwPs3y5AmIT1YdWpAxAM52kOUN2k/Mykig7aqZyhbn4OgeXTtHq
	9EcAqAZjCtfBAi+p2cjIFY0lNqMDdyTCuBqM420VwnM4PC2P2PaZ9J4CCSQiww7wy9Tfr1bxO0GNC
	MbVGeVJA8jaaFhh5kLUoLZ5z7GiY4dqkqi60PQLjD1dvfrTNf+LieCBOWOEK/jfBR+24X0OYB4REq
	O8MmZe7MwAokTl9RnxMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qf-00000007nXd-0CLt;
	Mon, 14 Dec 2026 14:16:17 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qc-00000007nTJ-2F4Q
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:15 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so20669495e9.1
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257773; x=1797862573; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xO118jBEHalYnRUMVKjuHSB7M+VFTnZF+2nxCFVrDZE=;
        b=XAxkvDCY2awzVc3SYd5yB0HYjkIN4jxax/SeFv1y9uGUuC/DTInyae0UySBRTSRJnu
         1DKM+twsUEcrhESMmmpEandVCmoNNFsad75FeXLy2uOLzVHJp6VA3EMjvcJamtucfTPE
         1+15bfMvGMb5Ii9xSSypFZt1/2xoRywvFkO29p1ItbLGzyUpCJQl91CsrWFxEdQ4WSh1
         gF6fS4x8u09zdN585d1ssOONZYVq+6KMn3Z5FRIZ/rgfg5oex9EJymFsdkOF4Obt7l2z
         lTGgtqkZg28L2upPZJMPBj3eG4jZ8CFABC1XNkJqfU1V3/6/dJ7YSkKDpRke6r0LBE9N
         Yxow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257773; x=1797862573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xO118jBEHalYnRUMVKjuHSB7M+VFTnZF+2nxCFVrDZE=;
        b=UqYY6gZEGEGGHOLnN9ttDExTnzQKeIKuSq/NW0CTQjqPeIyuzeua0DJeU42unH3OEX
         tZBGDQxjwi+NVXTQeyFr1aDBH8Nvsn2mbhNQBHdHlzp9ORMoMwyuQRQpRkJSAnkps9kg
         lAdWbnoK72gablgWJrA1JfN9S1HAzy7+wrfT1u2LpGV6agsv9kuNU9lXAk3TE9xyTCmB
         LLNlvOxU5MTmZvxyIqGgeAILg3VzJWooX8y8YfK0jqxlwOqvjDvr7abSHDZN6IPTuMnP
         01h/iZFa+SKy5QDbL9+1RbAzDwWvsAcG6OjMWZ+Yeov8fHNf5zHriK0VXgDcR+5i/e7S
         E05A==
X-Gm-Message-State: APuU4Z/ptYRLc+pR873qqm5Bx/o7xCIPS6Ga1T00yursIJTwAFNtDkjx
	7jUYEO09SHLbFxOsGPJ8wqcWc9IwHmJvYerv1nfX8dXzstv+F4TH0h+CpiGZ5SK0R2I=
X-Gm-Gg: AZFdTZfucG+J1DoJd5YNfV7NKNw5ndc3SWbwSsCRuEqsfDOIKYxgjhIZKcD7EKmoUAI
	Z6PMsqSrynIZ4FFiKdobRnQBSkraZoHMnlCXonNQyR+gZ6darFveVJL2lAjM9bl46iHQ6IO1aey
	91hVB6VSbzn8rw4rVbl+4TU+2+cuuC9eVE2BGmU0qRlhsP5wXtleLwKitSE1G3grozxgC8IE/iZ
	wbpp9a7ytt3PObjJkY3G1ttyU8z7m0nnU3jJglJrTJGkK92mHVhryFV4txS1oIcFKWz/WgcTe2M
	WCDnIt1Xsm3xzhG0a7WK97XEGeVQjXAwti+AZCooqK/nNsZBEc/RWBf8TrO4a+rIgGgH2EuUkrH
	TwaLauOBWo4CK2UYw9dpQ1OrP/mHKVQMjsDeLUX/6rW68NzUxsvRM5H98+FX2tcbMAsGm6hD7rD
	GiIyI9yOmNJFADd9FlKFvEZqhoFo162evMuku4A056SE0d3+5uSfoKwQP5XwaVA21DsbcSy024g
	+3DsY1XjDMErZBIbsVYuNCbgRLZzu62blvI7Mv5lvlD/6E4VgcTdEL1Mm4sUDc0xH1c1PmUC9xY
	actZuhqKu9VPG6/Dqnf3ZNDw29uSRqqCt8v/BJ4G+vriETX99WVCtMRqqa0rYWGCPTGWwg==
X-Received: by 2002:a05:600c:310f:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bc34cb7b7cmr130756085e9.1.1797257772551;
        Mon, 14 Dec 2026 06:16:12 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:11 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 8/8] soc: document why the soc_device is freed in soc_device_unregister()
Date: Mon, 14 Dec 2026 17:15:58 +0300
Message-ID: <20261214141558.395767-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061614_579210_D6CD9722 
X-CRM114-Status: GOOD (  10.74  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  soc_device_unregister() frees the soc_device, which looks
   like a double free next to Linux. It is not: barebox struct device has no
   release callback, put_device() is a no-op and unregister_device() ex [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:335 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: AC6FE20216D
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::335:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: f9yfhoy3s79snpc3skj5xqij3gp547nu

soc_device_unregister() frees the soc_device, which looks like a double
free next to Linux. It is not: barebox struct device has no release
callback, put_device() is a no-op and unregister_device() explicitly
releases the device members only, not the device itself. Nothing else
frees the allocation, so keep the kfree() and document why it is
required here, in contrast to Linux.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/base/soc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/base/soc.c b/drivers/base/soc.c
index b4a38b7b28..ada5b4e178 100644
--- a/drivers/base/soc.c
+++ b/drivers/base/soc.c
@@ -103,7 +103,14 @@ struct device *soc_device_to_device(struct soc_device *soc_dev)
 	return &soc_dev->dev;
 }
 
-/* Ensure soc_dev->attr is freed after calling soc_device_unregister. */
+/*
+ * In contrast to Linux, struct device has no release callback and
+ * put_device() is a no-op, so nothing ever frees the soc_device. The
+ * allocation done in soc_device_register() is therefore owned by the
+ * caller and has to be released here, after the device has been torn
+ * down. The soc_device_attribute itself belongs to the caller and is
+ * not freed here.
+ */
 void soc_device_unregister(struct soc_device *soc_dev)
 {
 	device_unregister(&soc_dev->dev);
-- 
2.56.1



