Delivery-date: Mon, 07 Dec 2026 11:40:26 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaW8w-007GZU-1Q
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 11:40:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D1A4A201898
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 11:40:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=aCbQ3atN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vUFAM4xk;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796640026;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=jGmBATWC63RWYVjzw7DO02uLrKDtEGdJSKFokgcO82U=;
	b=SRR0CwndR45YpBcm8eM1KYtWTr83c5rZG0VmvlOLeeOrkYZrGPE6jJ22GaFtVOERTp3h9O
	I/gFdWWQaQEAO0PS+AaCiBhg0oP0Ak+lyNIw0WpH3K3fg7XhqFvTl76kqgb+/xpwkbTryk
	XCAi+zkBviPEcckIAO5B/Qhzquzcv4BoRynBJi9xp65CSdZc+8j82p0wgkJboFpawPq9DR
	d+oRCJZcB6/H0lVPfwAcLUBf+93BzmQsy3ft8dZ7AtS+4zXbPrFwNXDwnSgjALHl9Yj4HH
	UmJ+3FSw7+I1c43+149s9h70aQWr2xK90NLZs/MttdVPUVtqwKVPgL3tGfbGGA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796640026; a=rsa-sha256;
	cv=none;
	b=Lu0YJ/d6mYXzkwh4cqM48OYHSGtrdct9i3bNcymNKYVowSmfGJOIOr5w9/TshUDjFAtmYl
	fVLBmgs/Uz6HCwFZ6frOg8Y3f0hdHI1TP8c80yc8L+lsTiJItOms+E90etfVZFfv8KRwmh
	XaOCEOKiQvwWROikUBHaVbidxVJrPp60j6Q3MS9+PnPQGrcHxnxYzoM+i6TRd5QETySAvG
	gq8cthooy/uSJDaRYVZCNmvE7s8jTtXIrnkBcZkb7pBobLMtvDXW86QniRsynLlAeLnSjO
	aAh/YxFtQCq5eqY5dQSt1jIu8oFu+maLZIUOwqS5jmSGNDOi/GklHu754vy5LA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=aCbQ3atN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vUFAM4xk;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jGmBATWC63RWYVjzw7DO02uLrKDtEGdJSKFokgcO82U=; b=aCbQ3atNhcHUnc
	8zBsm0MGK0l1QYo8NCLfNgQGhOsTdtDIvqKtEwTAoNjNVHCmVyginqvnPpaxQ2oirhl5Dvr6QbRFh
	xVDk6JRQ90tJKLCFI/udxO4f/CNatW7PlL4NJdInorjCBozBAXxGCUQllsZrDFEWLIpzPon8FH+U4
	me2Zn41VeWExjJ9XjGbCz61vmXxTfcXw8acGbTr3ph48zdDEGICbFsEzgF4U5H2ujcwvuBg78UPT6
	aPcEaKOhKvjVum/28wTWDMOS9VBm+kzHJFSMwVRqcSPHERNhyg/+IpD/oJiX1DhSby8Tr+n1xXdj3
	6lGDhBHP4j2IxgfSSQDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUTD-00000004zRy-0Ozf;
	Mon, 07 Dec 2026 08:53:15 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUT7-00000004zOe-0Wea
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:53:11 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so25903865e9.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633587; x=1797238387; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGmBATWC63RWYVjzw7DO02uLrKDtEGdJSKFokgcO82U=;
        b=vUFAM4xkzgQ2AvddQOdAJwKWRYnf2igsKYJ1smQR+ChkbZyvqC49+EMrRxEZE/UC2e
         bPMYNBZNy5VZUGi/nO4V+xjem+iYa7fcl+7jNBICAnPeZJvMBBgfIxjJgLxWUD05APRk
         vJ5zy+g5EDARJ7B7hahhEBi1iMr3w1KGsIj1tzmdrJOXr+thAg7SRVYHfyvqnJ7kyDSZ
         XtkwmpwiLXoCq4035v5UHw8FC5mvJZiT2k5+Rrf9ezhR8vWCE/dZnjxaHYbJFbvG1Snx
         HSO7bTnlWgQBk15pNhjgwRoKH6mzSR6BlPQACIAzJB08SLGWU2J1il1wNXuqGc6fXECQ
         A6ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633587; x=1797238387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGmBATWC63RWYVjzw7DO02uLrKDtEGdJSKFokgcO82U=;
        b=ZltKv1rIzyU/nE4YOdIxp2NHh6DIx8/HWazsI90bRMYAZymClZGL6tjbovMFnXBF75
         kjY0Ufksp/eVJbUuEiuIC2Cjv29LG6Ya9ykTnRH6hH1heVV6aSusknEvnTHO3j8X2tkO
         g8Zippi9PDKtCHIZk/WbI7TwKZjQwCbJSj2lWHInYHi+FaUwYHBnxotYzdNeciK3B+Dy
         TwyHCbq+QqVZCrIf+flvCbFEwaiea/Z2JtE+cl89Q2+UTsiZ69Z5oVxIe48FgOjziz1P
         QYqN+o4qqnTYv59+EbHPlCqNYeJ3p4MBm0tY7U+oXyLwAIreJsFsiWedGvhFUU+Ctv72
         SSaw==
X-Gm-Message-State: APuU4Z/Rv1IzoIaTi/MNw1k/m6+uLKMFTVJjUBxeeLKlCx383Hhu8rPU
	0vxtn+7cZUuvTTd8hD56YG5+eIy3ezTTqhSXuo6VOAtaYoyx4RChuX04PnbDdVuThRo=
X-Gm-Gg: AZFdTZdhJ2XDfzWzS8N4q+THB/twV4VMrcb7sDAL+p50wDUycHL58+iwubhj74l9S+Y
	mO+aYdoImrNW3xhW/k3PfZD35zcqGdM/b/pncsEZvvSU87xQTJnNomuAsehEzYMoafhNetWKo3A
	ra43LwtqGWOSeZwuPAQJRv5Crlpx1UErZKB/um8GNXpX8xloVCyzPbi8Z2f6yU5VEZycSvLLKVl
	u6xPrdIEiBKSp5FLYqj6RT0shYfeIO/n5jG+PrmIgxYHqhKAKtbzMQ1lFuXcAZeRg4eFLQc+BUv
	XqpCthugyEpo1aLa4JdfXgDw2e8ftvPv19QBUcWkmGuC1YaF0fv/FyJnir7juPe4wETWAun0H1S
	13z4QAPYIicHF1GHucbs59QSSHE2sznAY/U31WS4xq61PokNoWSQ+gsmBBCgBBRnBUuarwm13eD
	lUazBmjqUqmo6BNM2NT/PXDPwta0g7DQgbjYE/2sYMeChrtkQSWeGVE/fCb7CgbPSfZITDIJzZE
	pO/N3X3UVB3gOpAn4M5j1sd21SdcB2tz+WMJ0w1VWZ4KeXisps75T7Oj+Wsp9uO4qUEqP+CBb13
	tFCSrmGnyVjtsXdYyuGWkPaWWGGRkD5UPIwEDiA=
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bbeb8b91d1mr189295465e9.24.1796633587249;
        Mon, 07 Dec 2026 00:53:07 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm23291931f8f.3.2026.12.07.00.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:53:06 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/4] usb: ohci-at91: make the num-ports DT property optional
Date: Mon,  7 Dec 2026 11:52:56 +0300
Message-ID: <20261207085256.653218-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207085256.653218-1-eagle.alexander923@gmail.com>
References: <20261207085256.653218-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005309_257025_A534E37F 
X-CRM114-Status: GOOD (  13.71  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  at91_ohci_probe_dt() bails out with -EINVAL when the node
   has no num-ports property, so the whole OHCI host stays disabled. The property
    is optional though: it only overrides the port count that the r [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:336 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::336:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: D1A4A201898
X-Rspamd-Server: mx1
X-Stat-Signature: zessaiqtrq9doispj719grjgfrtdwziw

at91_ohci_probe_dt() bails out with -EINVAL when the node has no
num-ports property, so the whole OHCI host stays disabled. The property
is optional though: it only overrides the port count that the root hub
reports from hardware, and the generic-ohci binding does not list it as
required.

Real device trees rely on that. In the Linux tree at91-kizbox3-hs.dts
only enables the controller:

	&usb1 {
		status = "okay";
	};

and a few more boards do the same (at91-kizbox2-2, at91-gatwick,
at91-dvk_som60, at91-wb50n). With the current code the driver refuses to
probe on all of them.

Follow Linux and simply keep pdata->ports zero when the property is
missing. The port count then comes from the controller itself, and no
VBUS GPIO is configured, which is also what Linux does.

Fixes: da655ff16966 ("usb: ohci-at91: Add DT support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/host/ohci-at91.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/host/ohci-at91.c b/drivers/usb/host/ohci-at91.c
index 21530b5ecf..95b8e2ad6a 100644
--- a/drivers/usb/host/ohci-at91.c
+++ b/drivers/usb/host/ohci-at91.c
@@ -65,12 +65,13 @@ static int at91_ohci_probe_dt(struct device *dev)
 	pdata = xzalloc(sizeof(*pdata));
 	dev->platform_data = pdata;
 
-	if (!of_property_read_u32(np, "num-ports", &ports)) {
+	/*
+	 * num-ports is optional: without it the root hub reports the real
+	 * port count from hardware and no VBUS GPIO is set up, which is how
+	 * Linux treats it as well.
+	 */
+	if (!of_property_read_u32(np, "num-ports", &ports))
 		pdata->ports = ports;
-	} else {
-		dev_err(dev, "Failed to read 'num-ports' property\n");
-		return -EINVAL;
-	}
 
 	at91_for_each_port(i) {
 		/*
-- 
2.56.1



