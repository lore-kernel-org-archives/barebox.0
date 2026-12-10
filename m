Delivery-date: Thu, 10 Dec 2026 12:27:16 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcIu-000Ujj-0C
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:27:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7F989205C64
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:27:15 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=s9q2aAOL;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=UhZoD9Hl;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902035;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=PfI2+x6i3PHaY19GP6QU+XOgrVAexdZjifCJD9ZbnM8=;
	b=cwaaaWGeVoDuMaDLyLt7GTJtsRx2WyC93kd/+vGN2hZNlZlmVpWRaojWOa2up3UtOA9ER1
	vsuBtsp4y+Qp3p758mw1qPdnN4CikhBMg7MBJcoWXbiKxhQaVrZs00/e44kl8qRdETRkwk
	qH4dratuvvRz+vdfyE6MbVeqKVv+KYHk1303Lu61ciTVCH9oYwc1/3SI+WK9HX5y1yreAU
	bBVDw+djH3551SPtbQqk4/NjDcGxOVgxZ362Ntn/m+L7vJQ1glYsZdQgHWYe/A4b4oyJtg
	iDD1Di2gmC2l283sB+0p8HAxjHdEtOK9DILQp3fYfStpyqux59tTYIFS/s+nqQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=s9q2aAOL;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=UhZoD9Hl;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902035; a=rsa-sha256;
	cv=pass;
	b=ek2gJnzmmoD61e17Bz46gND0jnp2C4R4+ELOl2iDbfMQE26KlyJXsFwn1fBc/aoz7tOOCW
	iRe782LFGipFhlFvH4p1yxezYt+tLjL1Cn3SKEg1gXZL9fW0UR1Oz6TH9xDOmgIte0QQy3
	L15FDl5sTrmUv8FqqHM31i3i29kcXUGV30M11Oo3/di/PTqhNL3vzL9rlqAyJqo31Cd5Jo
	R13PQQBjl3lUhZZ5XF8n3y6pVAo7/+UhErM+/WvvcZFN4uHL5LQ26UiPenaSSm9tuSTMZj
	y0ilILrTRmCJ04M0v8onTVGAF2veZCMmpFk9OQBUFLHX67m9bvUoFTb/MXnmqg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PfI2+x6i3PHaY19GP6QU+XOgrVAexdZjifCJD9ZbnM8=; b=s9q2aAOLLyL+Vo
	GFcjBCW94rII/tlZL2RcQ7gFukD/q6u6vMN8omIYNiUAuBmB4mh5Sd1geMNzwKrZM0xy6Hw4pBAMy
	BkjUddZRNnr9BDKw3TgfuXncrj1it6+ct/mEDO8ZYMPUwxmMkA0kW+DRBqGw2gVZvi5E1m4p8dDwb
	OztCaXUWSLo6uD9B0EsQWzyKJr7sdbD18P2YPjJMKK0KgoQz9hlTCgxBS4vsb09dHf22rpLgfeReP
	UrGHel871RtGQpnI5Cl2cau3a7qTiMXJlARO5tefzFP0xDFb11KAML3oA8eleJVKyXbDvhQuXjd4h
	m9lZV5nDuWsk/NBE/9uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHq-0000000EjaN-0WQG;
	Thu, 10 Dec 2026 11:26:10 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHk-0000000EjT7-2dWZ
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:07 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BAD59205C6E;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PfI2+x6i3PHaY19GP6QU+XOgrVAexdZjifCJD9ZbnM8=;
	b=UhZoD9HlkCp/7QDW4jwj3l9yRvmw4oeejvbIEmH7tOHYOl2aIqQVbaflBCb+Mc6TlcUm1F
	jwlL2n6DehGxaNwR94k7dZ0VgPSgvRifOBb5MziUMBleTXPDvXHVkgVfIIipjuNdd2FkOy
	b6Jqg1nyb++aF+px69qBq1wwX3sWYF0+SVl1TUUlbN0A00SQ1hql2xAL0lUaerfavMQC7J
	zq0yr9paVAeUsmFq8oRjGI16FjQBXhE+VeOa6CgKWihI1l7VmOSLeqHEqXyJB2FHb1Lru4
	LVAK6L/+Ldoq+NzZnMG165Hju2TEPzTi9DvZzSMVg3vczKj3qw5wZ+63976y1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PfI2+x6i3PHaY19GP6QU+XOgrVAexdZjifCJD9ZbnM8=;
	b=Vg9fY0Bd65Lgji+uZi2YdC128Vyx4QqI9L5dYGj124t56O6zae6wFgIiqkG88qqRL8i388
	ahfun8fOKlNjUdHTpB0p1r3rfrg9w2KpZbGNNUzVSk6bS7RHaI6XzFTR6vlTRI7y9z8qx9
	YrUBsR5zIGdw3mE+D7MIVgsLxYm/OFbp+y/eGdaDVf6Bs73uts/dTifcx4GTG3Tt8CpwQj
	XmfrQk9PXSxZegYtOCOzc4fwSEF/vKmzjbXbN0WolKfoFQxVGet/A8C7fo+Kkw2pS/7/sC
	XaKWPlE6zOI5/EdAvBuGcDudzEAAsTbuHaD1F9Oa1fJRMxc+XfW5UhZIOzT4TA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=Pi2dtmlxINV2lNHNn22xiVbgSn7Ablj9s70ASSuZz/65pXrDj4wR7sUz/IMytXWSd9ml/y
	5hqXnKAbpxEfV3/njAOOan9fGo/kDDM67RyVpzEdTqRjL82cp46CFmJblQGXZh1vu8OQKF
	bWxtg2O2u6qOVo6vqs+mK7CZsLdiGZ97rYD60JtQuH7/RPJqE156Lyy6KEjtRweC+HgZtB
	1ArMqbzLnl1LuTS1XaHJO7bmYEQPb6Be77RFX/tBzAyc5+4hP51opc0tJ0ghg+U054CC5Q
	SzBo95yfXGdzHX00geUr7uqu7EipFMFiOa2QS9jC8WEMMJOB2n+NW3fGLUHs7w==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:25 +0100
Subject: [PATCH 05/12] clocksource: arm_smp_twd: allow use in the PBL
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-5-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3561;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=jqk+G3MzP8NMPjhbda9Rww6piCVoESGDbTdNJnJks1g=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj0vCv0N1PyNfHdX3S+uYI9lf9fT6s1sz4hT9dV3Ob
 nSO2l7RUcrCIMbFICumyKKysIJP1OODZ+Q0ES6YOaxMIEMYuDgFYCIOjxkZdsy3fFnz0GdFO+tS
 eRurI3OSsteXrTPav7Tt+dxth54/2w9UEXRV7taqaaqMYXb9jSuuVWyYxOUmsef1mRjljBNqr/v
 YAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032604_840960_0440D045 
X-CRM114-Status: GOOD (  14.73  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  A PBL that waits for hardware with is_timeout(), like the
   SPI-NOR and Cadence QSPI PBL drivers do, needs a clocksource. Split the setup
    out of the probe function into smp_twd_init(), which takes the b [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: 7F989205C64
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: w4kdbm3nppt69miegehsmizkr1jcauna

A PBL that waits for hardware with is_timeout(), like the SPI-NOR and
Cadence QSPI PBL drivers do, needs a clocksource. Split the setup out
of the probe function into smp_twd_init(), which takes the base address
and the clock rate directly, and build the driver for the PBL as well,
as timer-ti-dm does for AM335x.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 drivers/clocksource/Makefile      |  2 +-
 drivers/clocksource/arm_smp_twd.c | 54 ++++++++++++++++++++++-----------------
 include/clock.h                   |  1 +
 3 files changed, 32 insertions(+), 25 deletions(-)

diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index ec12e7babb..f5bddeabda 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_AMBA_SP804) += amba-sp804.o
-obj-$(CONFIG_ARM_SMP_TWD) += arm_smp_twd.o
+obj-pbl-$(CONFIG_ARM_SMP_TWD) += arm_smp_twd.o
 obj-$(CONFIG_CLOCKSOURCE_BCM283X) += bcm2835.o
 obj-$(CONFIG_CLOCKSOURCE_CLPS711X) += clps711x.o
 obj-$(CONFIG_CLOCKSOURCE_DIGIC)   += digic.o
diff --git a/drivers/clocksource/arm_smp_twd.c b/drivers/clocksource/arm_smp_twd.c
index e677acf136..86fc25feb0 100644
--- a/drivers/clocksource/arm_smp_twd.c
+++ b/drivers/clocksource/arm_smp_twd.c
@@ -40,34 +40,14 @@ static struct clocksource smp_twd_clksrc = {
 
 #define SMP_TWD_MAX_FREQ (25 *1000 * 1000)
 
-static int smp_twd_probe(struct device *dev)
+/* also for the PBL, which has no clock or device to probe with */
+int smp_twd_init(void __iomem *base, u32 tick_rate)
 {
-	struct resource *iores;
-	u32 tick_rate;
-	u32 val;
-	int ret;
 	u32 presc = 0;
+	u32 val;
 
-	twd_clk = clk_get(dev, NULL);
-	if (IS_ERR(twd_clk)) {
-		ret = PTR_ERR(twd_clk);
-		dev_err(dev, "clock not found: %d\n", ret);
-		return ret;
-	}
-
-	ret = clk_enable(twd_clk);
-	if (ret < 0) {
-		dev_err(dev, "clock failed to enable: %d\n", ret);
-		clk_put(twd_clk);
-		return ret;
-	}
-
-	iores = dev_request_mem_resource(dev, 0);
-	if (IS_ERR(iores))
-		return PTR_ERR(iores);
-	twd_base = IOMEM(iores->start);
+	twd_base = base;
 
-	tick_rate = clk_get_rate(twd_clk);
 	if (tick_rate > SMP_TWD_MAX_FREQ) {
 		presc = tick_rate / SMP_TWD_MAX_FREQ;
 		if (presc)
@@ -91,6 +71,32 @@ static int smp_twd_probe(struct device *dev)
 	return init_clock(&smp_twd_clksrc);
 }
 
+static int smp_twd_probe(struct device *dev)
+{
+	struct resource *iores;
+	int ret;
+
+	twd_clk = clk_get(dev, NULL);
+	if (IS_ERR(twd_clk)) {
+		ret = PTR_ERR(twd_clk);
+		dev_err(dev, "clock not found: %d\n", ret);
+		return ret;
+	}
+
+	ret = clk_enable(twd_clk);
+	if (ret < 0) {
+		dev_err(dev, "clock failed to enable: %d\n", ret);
+		clk_put(twd_clk);
+		return ret;
+	}
+
+	iores = dev_request_mem_resource(dev, 0);
+	if (IS_ERR(iores))
+		return PTR_ERR(iores);
+
+	return smp_twd_init(IOMEM(iores->start), clk_get_rate(twd_clk));
+}
+
 static __maybe_unused struct of_device_id smp_twd_compatible[] = {
 	{
 		.compatible = "arm,cortex-a9-twd-timer",
diff --git a/include/clock.h b/include/clock.h
index 88de5deb47..622a44c978 100644
--- a/include/clock.h
+++ b/include/clock.h
@@ -52,6 +52,7 @@ static inline int is_timeout_interruptible(uint64_t start_ns,
 }
 
 void arm_architected_timer_udelay(unsigned long us);
+int smp_twd_init(void __iomem *base, u32 tick_rate);
 
 extern struct clocksource *current_clock;
 

-- 
2.56.0



