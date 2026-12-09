Delivery-date: Wed, 09 Dec 2026 15:40:36 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbIqR-000C7t-3D
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 15:40:36 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 79402201892
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 15:40:35 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vzWs5kZ6;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a8HlzR8e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796827235;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=AMOPd5Xj+sOvhzTYNBnlKiRLGD9VGHDzDQkTxfm9x0k=;
	b=IBqT8GmBDJ1x+ngJ2oRurXSIhjKQj1MEoAz5+ZX/fS7CB62mIKYeG62qFBPQvpt1IXmW8m
	RQrCfdl18M8ZzPaU2SgVvsE4UnbZJVrYesJo1sZdwIdOID9hz6ufRlhqFxi9EwiCl4f7EJ
	u8jeVXa5Vl21kveNp18AkNZ795LmZVoZwMKi4AiQizxDinjxZZJunB3CJlI+S2mJEb6FbA
	b+hYZVF1WdXWJwOB1jekI+IB0rrNZvsaVsF5vcy2NZdWEIKiCQhKOGc0aa8j2pPO62xeTS
	jU9xfXMdHE4QWhFxjGjwOjC28zvGSQ3u0pxjgf5Z1f3Y0m+T7m+X2O/07m1BSw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vzWs5kZ6;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a8HlzR8e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796827235; a=rsa-sha256;
	cv=none;
	b=TckA7wToUERyLvO2P2of5VcmS0z88NcqdSX4EwaR7ZGbWXnwoHUdEjN5tz/wg4aQfcb4Is
	GCYXv/MboVnOlosV9EaJtCGV0XdZHmJF/59RQVKdR1S+8GMlX0Z+eo5HpNvT/dAp9RhZHX
	pNMVKom0eLTajgduBVg/FNEGvj9+/4EPInD4RzFkmq7ju4Omp4dsgDFg1pgnYEM40WVjj7
	rU5PrvwpexdR0c2ve7ygv5Gx2oA14XjBNt1FF7TlW275IDln0lEKunhXvZYcgEy0bsydMe
	Z5X7WO1kROQMc7G3toxlGcw9ylZxndknxzOKM2Os8Q1iGcN/sxlg16YKyiud3w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AMOPd5Xj+sOvhzTYNBnlKiRLGD9VGHDzDQkTxfm9x0k=; b=vzWs5kZ6Qg//WT
	wlocPocPyvfgOLIBZowvh9HT4gkMbBG1Dx4MW3/p+/8t4txG+XXOb5TerBakBsLmlefgcBT7sp63Q
	/N0EJfeWkJlB5+1YQtaTFwaFq1DAWv/W76LaZLG0TiIYyc8/JCiGxCsZsDsb0oGlnINqbz2g8IfbH
	SCXPbCOSF0uz1FcHEwRV+W2WZ0E9v3pb/Fg3OIhsHMh6aHw+rSlcl7RvGcCtOvDPeOLxjW44fV0hV
	4l5feiOp3ZVMApeKXIwvokinl1jpS0F2xn3cZa+AbfpXv50gT7vtXwMy4yZ0bdjoFuFhMzmsezH5A
	dg4QY0+/qzJ89/z0FGug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIpP-0000000CJHT-2ni4;
	Wed, 09 Dec 2026 14:39:31 +0000
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIpN-0000000CJF3-0o8f
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 14:39:30 +0000
Received: by mail-lj1-x231.google.com with SMTP id 38308e7fff4ca-3b00804c30aso18359591fa.1
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 06:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827167; x=1797431967; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMOPd5Xj+sOvhzTYNBnlKiRLGD9VGHDzDQkTxfm9x0k=;
        b=a8HlzR8eD7lTqe0OUrgylq7MNIVmtfjNXk2rLUH/2Gdyoqu+GVfrOdlSFJWrj5+4Kd
         q2uAJWy+s1ortn4ymOoxviCPdE7pzD8+xNBGMUwusGqLV30EN78HQ1LNX8cVoNr2bFtn
         Y+lBbo3ELleliSuiEm1gPEP/NPPT87IMnwZcrFY64d5PX8d0m85OE3KLWeD/w7g7PrQ8
         7I4J9YDZhjxAWFMclfwhcLwjgpS/Csx1jwpILjyVd5n9HYcLibonDsVQI9YjQQTgb1F+
         wOKebR8X6coUpk8FXbqdJ7+VIMW73cCFgdkh/E5S+p5xAfHKLPBjBfKHHPcpTay07ytU
         VmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827167; x=1797431967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AMOPd5Xj+sOvhzTYNBnlKiRLGD9VGHDzDQkTxfm9x0k=;
        b=0iS2bpv231I1HTGyrk0KKUsQYbxMbhiLU4FQIalNvC5DZHvqZQpnd02cO4ODIAzKzz
         QavAIPUtnYBArhhiJJ7swdBRtll8HQgjzsIxC0UkArfp/VSF6TIQTcbm8LCRCyd0bnls
         3IRKaY0OrRMX7frgp8TjvUzzRPoXDMfuhIjhQtQwvcgSXdXTTCNE3WLih7ldllAfaJcA
         nzP6VsUIbgWJRmTk8uATqRjJ9gkcs2tipFe5ZFHJ0wuFy6AEnVMBS+E86GgRKMEh+wgb
         vIQ6uJTKDTqvDKvTZvo4QwSoSNp1yFLel8GZUdlBKLVBUSEs+E855fGK2R0OY+MyyHip
         EYuA==
X-Gm-Message-State: AB4q+uHxJ73EUtwHFRAG7vJX3tWGVyShhpCmSRh/g1SjubTKUfxVcJYJ
	1yyBxK23bzXJNpOjM/5JJCB/5xyLgQbSpSidjw24lZS0exa68YxTaY4T5BYXfBYz
X-Gm-Gg: AZFdTZfcdre0QqFZfpjT72JacWUCcHJXwYyo2CQvwdZbP5yMEJKbFv03hx2dtU8ReV+
	dy8rEF80rW3g3xuzlVltZCv4Enu7mDXRVKz7vzXseeO0bGtAIVaqKGtoKCjftRrERPxLZ8L/wcz
	iDS1xLWAusOM9q5mi+/nfRW7ByFVPwlmvl6Vt2UpoUbxqyUQvfz3DotQD7QnK/eduR9e/QhAvTI
	ajfqt1ewKjp62eqVdTXyfk6wIBAFIGw2fKzPLQFQq8KrUmR/tcLXA3BUawxP4LJy+OV6cRHnpfJ
	8S88QteEZudwsmEPVPam2fTuliMhFdn/tuBcgVTsA99MYyw9P5xmQ6koFZynCAj2vyo/q+Du7e1
	HOqf4+TL32B9oCFybWcQhL51XOX/GLtc8QFCTGLzDhQ1LExOXRmuHe82itv1U8XP1SW1mi9G9NH
	GSPOmmGyTTzDULdcI4g/cgoahDDsjsS6z5uAAhq3ol5toqvmaM2kk9T5P+hbXn4blTuumtx3eiP
	RE3ijMHH9QcIFoEYboShNaGfJmcz2mMCLupsl8jeybI+8bzubTP84ONXAHaG0ziHyiEJCDxDp0F
	TSdb2DZbeHjBGVZMMpGA6YEz3C9hg6PbxQ==
X-Received: by 2002:a2e:bd87:0:b0:3ae:2975:a195 with SMTP id 38308e7fff4ca-3b0387e6a29mr14831591fa.23.1796827166840;
        Wed, 09 Dec 2026 06:39:26 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm4773431fa.13.2026.12.09.06.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:39:26 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/3] mux: gpio: fix the set callback and release the GPIO array
Date: Wed,  9 Dec 2026 17:39:08 +0300
Message-ID: <20261209143908.2627395-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209143908.2627395-1-eagle.alexander923@gmail.com>
References: <20261209143908.2627395-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063929_250883_026CA2C5 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  mux_gpio_set() ignored the result of gpiod_set_array_value()
    and reported success unconditionally, so a failed mux switch was cached as
    successful by the mux core. gpiod_get_array() has no devm counterpart in
   barebox, so the array acquired in probe was never released either. Register
    it through devm_add_action_or_reset() right after it is acquired; the action
    al [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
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
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:231 listed in]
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
X-Rspamd-Queue-Id: 79402201892
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::231:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: faaik4pc1x4k3aied95b5hff8kairr7w

mux_gpio_set() ignored the result of gpiod_set_array_value() and
reported success unconditionally, so a failed mux switch was cached as
successful by the mux core.

gpiod_get_array() has no devm counterpart in barebox, so the array
acquired in probe was never released either. Register it through
devm_add_action_or_reset() right after it is acquired; the action also
covers the error paths that follow.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mux/gpio.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/mux/gpio.c b/drivers/mux/gpio.c
index 4b8a744c25..fa891f1a60 100644
--- a/drivers/mux/gpio.c
+++ b/drivers/mux/gpio.c
@@ -10,6 +10,7 @@
 #include <linux/bitmap.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
+#include <linux/device.h>
 #include <linux/mod_devicetable.h>
 #include <module.h>
 #include <linux/mux/driver.h>
@@ -28,17 +29,20 @@ static int mux_gpio_set(struct mux_control *mux, int state)
 
 	bitmap_from_arr32(values, &value, BITS_PER_TYPE(value));
 
-	gpiod_set_array_value(mux_gpio->gpios->ndescs,
-			      mux_gpio->gpios->desc,
-			      mux_gpio->gpios->info, values);
-
-	return 0;
+	return gpiod_set_array_value(mux_gpio->gpios->ndescs,
+				     mux_gpio->gpios->desc,
+				     mux_gpio->gpios->info, values);
 }
 
 static const struct mux_control_ops mux_gpio_ops = {
 	.set = mux_gpio_set,
 };
 
+static void mux_gpio_array_release(void *data)
+{
+	gpiod_put_array(data);
+}
+
 static const struct of_device_id mux_gpio_dt_ids[] = {
 	{ .compatible = "gpio-mux", },
 	{ /* sentinel */ }
@@ -71,6 +75,11 @@ static int mux_gpio_probe(struct device *dev)
 	WARN_ON(pins != mux_gpio->gpios->ndescs);
 	mux_chip->mux->states = BIT(pins);
 
+	ret = devm_add_action_or_reset(dev, mux_gpio_array_release,
+				       mux_gpio->gpios);
+	if (ret)
+		return ret;
+
 	ret = of_property_read_u32(dev->of_node, "idle-state", (u32 *)&idle_state);
 	if (ret >= 0 && idle_state != MUX_IDLE_AS_IS) {
 		if (idle_state < 0 || idle_state >= mux_chip->mux->states) {
-- 
2.54.0



