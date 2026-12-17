Delivery-date: Thu, 17 Dec 2026 13:15:45 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeAOe-002tWk-39
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 13:15:45 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 639CC200100
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 13:15:44 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=SEDBCAu+;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HfB8b9PP;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797509744; a=rsa-sha256;
	cv=none;
	b=g5XS9wNgPiV7gGv+dY2waHTxOxKONvtgXVaUAVPij4xEXKPqS2mWZfe04aIV8xOcEvGwK9
	JS08O/L2bDYqK9fpCZmcUl9hvA497zQAb5BYBkIbg7/k74FVafZe/s/9wSBR1u7Pqz0k6S
	ME6E7aB6h4fujuy8+hOND7AZd15910NPXVM3iWs6Esn+cLgTc8jXkIgELr3QKb90dKFHAF
	UoyFr8zCWmwaY7n3CZPx/UPfqd9dGyOUqssrdU8cmn3EgOJFZ1DwJGUxWYVAUq45ew3CX9
	j+J+992TAC2y2l6v7AWYydV0hUt3G1o7xHSiHdf48ScMMvK2OAbeyWzXULCmXg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=SEDBCAu+;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HfB8b9PP;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797509744;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=rGzy4wNm3dZO0q6rClbztQ8ld1pcggFIzlYfcEfhftM=;
	b=NWinmIwcl4x2Fm5VQsen1qZrtFP3gqsqhTkWfPeOy1HWiDveRaygp1wpQGbfkT4aSNjX0w
	Ihm33Eo9mLf8Yiabm20/1Qz1GM3xUPQJQ6oJ3uV52gS9ciuDzcPE2ZPPcke1mJVP45LkcA
	9CeKC/qnOk7if6EQDNdbqT0VxASzUBIJM40VoSdHuMDm3XGSPUpzCtciV/GSATvu8n6x0W
	/LTBcWmkIqoiCdxpYIYLhkvNl5lWKgFfzsQAAI/b+NdJA3f4SUR9xWtYrR0iQhWpXNOVKi
	6iv61eDixUvg7VqKAx7OPSc3jD2V13QNv3ENqncqotZowwBJUHwo4UGlaxFubQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rGzy4wNm3dZO0q6rClbztQ8ld1pcggFIzlYfcEfhftM=; b=SEDBCAu+J0Ice503Eu/oSB4ppV
	3nWYI25G9mDnItbCnC4rEZpZBJm0Bf5Yl376YRA050jLh/HVxNPJxhnUZF6AbhojVIDQydGXmwKxB
	5XbFO4qUJGUMCxj5niBxkYzQuJxWu02McjJXn/Lx0pBNQMp1qh4ajxohozKMPTsorvJUoA0kZ421q
	5/1VuhdDgbkms9wv1X12cw16VrSf87Ff50mfB/Pe374VusuGwIBoFzpRSLBR8siEuOAoUdmJpOBgC
	h334YI8qlEq28GO21/vezXyuBMGxbJYUHIcoqet04d9Q7S8BbPjzEASn5DPdHdSrz6PbnJqZY+hBw
	TK6SGbKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeANM-0000000GgyV-1WRH;
	Thu, 17 Dec 2026 12:14:24 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeANJ-0000000GgxE-2GJn
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 12:14:23 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso651527a12.2
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 04:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509659; x=1798114459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGzy4wNm3dZO0q6rClbztQ8ld1pcggFIzlYfcEfhftM=;
        b=HfB8b9PPnE+Qk20GkL6j8QEzQycY2eGVrlJQRUQMry4pdPjcJMU7odB4YIUkc37vVR
         imuq3Fr3fKeJr9k9FHzIxw5che6aeYbiVKdrZTvlB2TxNeMeAyGsXDgBagLDpTnYUEmS
         03n2Lxgz/I5Bznzv4p8lUldokAy7lmvxBwGEkXn20pnvhVDmIuAmpLYCgp80DAJ5qDuQ
         p2zvL7vJ/WCLhAm4xO4k4F61k+Wq8z9+ao66jlHkPw1nRqu/HvCb/R5utuVkoTtsJiWb
         5QLM93Mg/vUpivB1f4xszzrog6mORqYRQ8TWRathD0OyrgK+DnzSEa0GPOz5QedxMdlc
         1DSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509659; x=1798114459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGzy4wNm3dZO0q6rClbztQ8ld1pcggFIzlYfcEfhftM=;
        b=SblIrVAjPfp0egDXbRwECEjR8CVfJn3QvMupkLfDWV38crK2Fg1u/G4l3VryBqPj/s
         YsNUcWMJtxqgtNvqER+zX410adnfGnmk3Mty8VxMnQAz62czo+HaxAfYLG9gg3dez8MW
         OHGsGbe8ee2h0DmtpFCfaL8c1Tm3itb5bIEfTQVR5l9MqExjzMHCHaWc+R8wedaavucW
         WWr8nGhjCPMRjV6u7GxKqrvDS91tMEWGI1ea6ARTHf9edBTPwEUQgWtKkiau99MszQMD
         K0GjKAl/hbP5TupsmubP5nCOgO6tRqxqZHLj4LbvIk6jafpwBZdhDf/oy4DmzD7oT4dS
         S/bw==
X-Gm-Message-State: AB4q+uESTcDD+GVmrQuBpK7y7K2zVIYaO4uynWDZ0mLI8ZYF6fIu6IEP
	ZI9y/8BLgdp9QxmpPfYUTXiIBp3zBaWm0JuVSQhKk4Fb6rep5O9c9NrkQJC6NsqDH9M=
X-Gm-Gg: AZFdTZeTrPeJKVjKOkxqjUXWvwk/a5j9lOESzJsCsvJhYRVUBC6vw5DmzqGOEBFJjcX
	xGA3uarUz0+0DT23CVurN1fl3kKYn4QhHQM7xdYVEhhUVGt0oi/O64i4Ry3FfFRT/OVP/BAWQ3R
	UpZLyssAdxPgbZlSniCKyD67QyWgOEaj4OgR7BuC1YL9TgFIQKwBp4oIvL/aBELOqlhZZP2flww
	nTWDeRODon8hjkPJ/23TRFpNc+DiX0QC4dKiEJ/YutuwTXqg7Q24/vLmWJxN3u6cWzStEjWF5lV
	eqX0j7m0Z8GSz1Jn8CpH7Q+yo6XFvvSMdyeSmykTcci7msxr/DKrHzAQqNcA63abX5kjebgX7Fj
	ia3GxraincgKu7JpuZnzrDbN9b+WtkQU0jGFUjhmJPrp6KzzmDdpwrE7FtnRCKaxXaQhZ9BO3KK
	NU3TPS3QvOiph1uL3uCdIvcS81pp36PIEjG0Wfw924Ncz59u58jNslsWgsSDX+vPdXrcbGRISvL
	2iYrBTTDC8ZLntCWGZiTGdayRxjmOZOtl/iAtWHnPakP0SUTXd6QeVPcf4beVfbeHl5jzr7EGbY
	sHLtodi6rrbs9JrbE2kSG1OpcuutEQNt+vbgfVsht2C6Y8T/DV0oEkFm+6bgX4BeXnTYUJcEc+Z
	SUnvfd95iHgRwPYo=
X-Received: by 2002:a05:6402:5106:b0:6ba:b1ea:398f with SMTP id 4fb4d7f45d1cf-6cb348be200mr976027a12.10.1797509658988;
        Thu, 17 Dec 2026 04:14:18 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28464sm2800601a12.14.2026.12.17.04.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:14:17 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] clk: clkdev: report a deferred clock lookup at debug level
Date: Thu, 17 Dec 2026 15:14:12 +0300
Message-ID: <20261217121412.2310476-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041421_589610_0A123C01 
X-CRM114-Status: GOOD (  13.47  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  of_clk_get_by_name() prints an error when the clock is described
    in the device tree but its provider has not registered yet. That is a normal,
    transient state while a driver waits for its provider, an [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:532 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 639CC200100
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::532:received];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: kucqzm4u7grigahcznq4zf13u38kayh9

of_clk_get_by_name() prints an error when the clock is described in the
device tree but its provider has not registered yet. That is a normal,
transient state while a driver waits for its provider, and callers that
use clk_get_optional() ask for such a clock on purpose, so the message
reported a condition that is not an error.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clk/clkdev.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 1ce2eb95b8..5794b6ed10 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -70,8 +70,15 @@ struct clk *of_clk_get_by_name(struct device_node *np, const char *name)
 		if (!IS_ERR(clk))
 			break;
 		else if (name && index >= 0) {
-			pr_err("ERROR: could not get clock %pOF:%s(%i)\n",
-				np, name ? name : "", index);
+			/*
+			 * The clock is described but its provider is not there
+			 * yet. Say so quietly: this is the normal state while
+			 * a driver waits for its provider to probe, and
+			 * callers using clk_get_optional() ask for it on
+			 * purpose.
+			 */
+			pr_debug("could not get clock %pOF:%s(%i)\n",
+				 np, name, index);
 			return clk;
 		}
 
-- 
2.56.1



